# House Alarm

**System Design & Implementation Guide**  
**Platform:** Home Assistant + Node-RED  
**Current released version:** v1.0.2  
**Active development:** v1.0.3 (changes deployed live)  
**Project started:** April 2025  
**Status:** Operational; development and validation ongoing  
**License:** Personal use; redistribution terms not yet established

> **Project status:** This is a working, evolving personal installation, not yet a turnkey package. Features marked *In progress* or *Planned* should not be assumed ready for use. Review and test all alarm behavior before relying on it for security.

## Features and capabilities

| Capability | Status | Description |
|---|---|---|
| Home and Away arming | Operational | Two modes with different sensor behavior |
| PIN-controlled dashboard | Operational | PIN entry for arming/disarming through the custom interface |
| Pre-arm zone validation | Operational | Checks relevant sensors and prevents arming when unbypassed zones are faulted |
| Per-zone bypasses | Operational / testing ongoing | Helpers control zone bypasses; pre-arm bypass behavior tested; full alarm-engine validation ongoing |
| Active bypass dashboard | Operational | Shows bypassed zones and a count |
| Exit delay | Operational | Away mode uses a 60-second arming delay; Home arms immediately |
| Entry delay | In progress | 30-second timer exists; entry door rules and motion suppression being refined |
| Zone-based alarm triggering | Operational / testing ongoing | Immediate-trigger and delayed-entry paths handled in Node-RED |
| PIN keypad timeout | Operational | Keypad automatically closes after timeout |
| Bypass management timeout | Operational | Bypass management view automatically closes after timeout |
| Wrong-PIN handling | Implemented / refinement planned | Attempt handling exists; user feedback and end-to-end validation remain |
| Distress PIN | Partially implemented | Input exists; response actions are not yet assigned |
| Event chimes / spoken labels | Partially implemented / planned | Zooz chimes and voice announcements are part of the design; per-event implementation varies |
| Light responses and phone/Alexa alerts | Partially implemented / planned | Event notification matrix defines intended behavior |
| Leak, smoke/CO, water shutoff | Planned / hardware-dependent | Safety integrations to be completed in later releases |
| Alarm history and About page | Planned | Future diagnostics and system documentation |

## 1. Purpose and scope

House Alarm is a custom residential security system designed to replace a legacy ADT installation using Home Assistant for entities and UI, Node-RED for orchestration, Zooz Z-Wave devices for sensors and audible alerts, and optional Alexa voice interaction.

The project prioritizes transparent logic, room-based sensor names, explicit bypass controls, and a wall-mounted tablet interface. It is tailored to one home; adopters will need to map their own doors, windows, motion sensors, alarm hardware, and entry routes.

This guide describes the intended system architecture and the known state of development. It is not a certification of security, life-safety performance, or commercial alarm monitoring.

## 2. Architecture

```text
Door / window / motion / leak sensors (Z-Wave)
                    |
                    v
          Home Assistant entities
                    |
                    v
       Node-RED Alarm Sensors flow
       - zone identification
       - zone type and bypass mapping
                    |
                    v
        Node-RED Alarm Engine
       - armed-state checks
       - bypass handling
       - immediate alarm / entry delay
                    |
          +---------+----------+
          |                    |
          v                    v
 Home Assistant          Notifications / chimes /
 Manual Alarm entity     lights / Alexa (as configured)
          ^
          |
  Dashboard PIN + helpers
          |
  Node-RED pre-arm validation
```

### Component responsibilities

- **Home Assistant Manual Alarm:** Maintains the alarm entity and its states.
- **Node-RED:** Evaluates zones, handles pre-arm checks, routes arming actions, and manages the entry timer.
- **Home Assistant dashboard and helpers:** Present controls, keypad, bypass management, and status.
- **Zooz Z-Wave devices:** Supply security inputs and chime/siren outputs as installed.
- **Alexa and lighting integrations:** Provide optional announcements and visual cues.

The system currently uses `alarm_control_panel.house_alarm`. Node-RED uses `timer.alarm_entry_delay` for a 30-second entry timer rather than relying on the Manual Alarm's built-in entry delay.

## 3. Alarm states and operating modes

The intended state model is:

- `disarmed` — no intrusion-trigger response.
- `arming` — exit countdown while preparing to arm Away.
- `armed_home` — perimeter monitoring; interior motion ignored.
- `armed_away` — perimeter and interior monitoring, subject to designated entry-delay rules.
- `pending` — entry-delay concept; exact state representation in the current implementation requires verification.
- `triggered` — alarm active.

### Timing

| Operation | Current setting / design |
|---|---|
| Arm Home | Immediate |
| Arm Away | 60-second exit delay |
| Delayed entry | 30 seconds through `timer.alarm_entry_delay` |
| Alarm trigger duration | 300 seconds in Manual Alarm configuration |

### Intended zone behavior

| Zone | Armed Home | Armed Away | During valid Away entry delay |
|---|---|---|---|
| Front door | Immediate alarm | Start entry timer | Do not restart countdown |
| Garage-to-house door | Immediate alarm | Start entry timer | Do not restart countdown |
| Back door | Immediate alarm | Immediate alarm | Immediate alarm |
| Windows | Immediate alarm | Immediate alarm | Immediate alarm |
| Living room motion | Ignored | Immediate alarm | Ignored while timer active |
| Other interior motion | Ignored | Immediate alarm | Immediate alarm |

**Implementation note:** The front/garage entry-door classifications and living room motion exception are **not yet finalized**. The table is the agreed target behavior for v1.0.3. Motion suppression must not extend to unrelated sensors, and near-simultaneous door/motion events need testing.

## 4. Dashboard and PIN workflow

The dashboard is optimized for an older iPad Mini. It uses Mushroom Legacy Template Cards for numeric keypad buttons, Auto-Entities for the Active Bypasses list, and Stack-In-Card to group related elements.

Typical flow:

1. Select Arm Home or Arm Away.
2. Enter the normal PIN in the dashboard keypad.
3. A Home Assistant helper communicates the authorized arm request to Node-RED.
4. Node-RED checks relevant pre-arm zones, excluding bypassed sensors.
5. If clear, Node-RED calls the appropriate Manual Alarm arming action; if faulted, arming is blocked.
6. The request helper is reset to `none` so subsequent requests can be detected.

Disarming also uses the keypad. A successful disarm resets `input_select.alarm_keypad_mode` to `none`.

**Security boundary:** The PIN requirement currently applies to the custom dashboard workflow. Home Assistant service calls and automations can arm without a dashboard PIN by design. Anyone adapting this project must understand Home Assistant permissions and access controls.

## 5. Sensor and bypass model

Each sensor is assigned a human-readable `zone_name`, a `zone_type`, and the appropriate bypass helper. Current types are:

- `entry`: delayed entry when Armed Away (front door and garage-to-house door in the target design).
- `perimeter`: immediate-trigger doors/windows.
- `interior`: motion detectors, ignored when Armed Home.

Use consistent room-based naming, such as `living_room_motion`, and verify that the Node-RED `zone_name` actually corresponds to the sensor entity. A previously discovered copy/paste error mislabeled Living Room Motion as a bedroom window.

Bypass helpers follow a pattern such as `input_boolean.bypass_living_room_motion`. The actual helper must match the sensor's mapping; don't assume the name is automatically inferred in every flow.

Pre-arm groups are defined in `/homeassistant/house_alarm_includes/groups.yaml`. Bypass helpers are maintained in `/homeassistant/packages/house_alarm.yaml`.

## 6. Notifications and responses — design matrix

The following is the **target event-response matrix**, not a claim that every action has been installed and tested.

| Event | Chime | Voice | Lights | Phone | Alexa |
|---|---|---|---|---|---|
| Front Door | Yes | “Front Door” | — | — | — |
| Back Door | Yes | “Back Door” | — | — | — |
| Garage Door | Yes | “Garage Door” | — | — | — |
| Alarm Armed | Yes | “Alarm Armed” | White flash | — | Optional |
| Entry Delay | Yes | “Entry Delay Started” | Yellow flash | — | Optional |
| Alarm Triggered | Siren | “Alarm Triggered” | Red flash | Yes | Yes |
| Water Leak | Yes | “Laundry Room Water Leak” | Blue flash | Yes | Yes |
| Smoke/CO | Siren | “Evacuate Immediately” | Red flash | Yes | Yes |

## 7. Adding a sensor

1. Pair the new device in Home Assistant.
2. Rename the device and all entities to the project naming convention; confirm bypass naming compatibility.
3. Assign the device to the correct Home Assistant area.
4. Add the bypass helper in `/homeassistant/packages/house_alarm.yaml`.
5. Add the sensor to the Node-RED **Alarm Sensors** tab. Set `zone_name`, `zone_type`, bypass mapping, and (once implemented) entry-route designation.
6. Add the sensor to the Node-RED alarm notification/chime flow, if applicable.
7. Add the sensor to the appropriate pre-arm group(s) in `/homeassistant/house_alarm_includes/groups.yaml`.
8. Verify the helper appears in Manage Bypasses and the Active Bypasses list/count updates.
9. Test sensor detection, pre-arm blocking, bypass behavior, Home/Away triggering, and entry delay where applicable.
10. Update the sensor inventory and project documentation.

## 8. Configuration inventory

The main Home Assistant package is `/homeassistant/packages/house_alarm.yaml` (the corresponding Home Assistant configuration path is `/config/packages/house_alarm.yaml`). It references the alarm helper and automation-support files through the following `!include` declarations:

```yaml
# ============================================================
# Alarm Helpers
# ============================================================

input_boolean: !include /config/house_alarm_includes/input_booleans.yaml

input_text: !include /config/house_alarm_includes/input_texts.yaml

input_number: !include /config/house_alarm_includes/input_numbers.yaml

input_select: !include /config/house_alarm_includes/input_selects.yaml

script: !include /config/house_alarm_includes/scripts.yaml

timer: !include /config/house_alarm_includes/timers.yaml

group: !include /config/house_alarm_includes/groups.yaml
```

### Included configuration files

| Include file | Purpose |
|---|---|
| `input_booleans.yaml` | Alarm toggles, bypass helpers, and dashboard visibility flags |
| `input_texts.yaml` | Text helpers, including keypad input and alarm status information |
| `input_numbers.yaml` | Numeric helpers used by the alarm system |
| `input_selects.yaml` | Keypad mode, arm-request handoff, and other selection helpers |
| `scripts.yaml` | Alarm keypad and dashboard action scripts |
| `timers.yaml` | Timers, including the entry-delay timer |
| `groups.yaml` | Sensor groups used for pre-arm validation |

All seven files reside under `/config/house_alarm_includes/` in Home Assistant. The table describes their roles; individual helper definitions should be verified against the current files when preparing a public release.

### Key entities

| Entity | Purpose |
|---|---|
| `alarm_control_panel.house_alarm` | Main alarm entity |
| `timer.alarm_entry_delay` | Entry-delay countdown |
| `input_select.house_alarm_arm_request` | Authorized arming request handoff |
| `input_select.alarm_keypad_mode` | Keypad operation mode |
| `input_boolean.show_keypad` | Keypad visibility |
| `input_boolean.show_bypass_panel` | Bypass panel visibility |
| `input_text.alarm_code_entry` | Keypad entry helper |

The full Node-RED export, dashboard configuration, complete entity inventory, Z-Wave device setup, secrets example, and reproducible installation instructions have **not yet been assembled** into this guide.

## 9. Verification and acceptance testing

Before treating a deployment as reliable, verify at minimum:

- Correct PIN arms Home and Away; wrong PIN does not authorize arming.
- Home arms immediately; Away follows the exit delay.
- Faulted, unbypassed pre-arm zones prevent arming.
- Bypassed zones are ignored in both pre-arm checks and live alarm evaluation.
- Each sensor has the correct name, type, and bypass mapping.
- Front and garage entry doors start a single 30-second delay when Away.
- Back door and windows trigger immediately when Away.
- Living room motion is ignored only during a valid entry delay.
- Other interior motion remains active during that delay.
- Correct disarm cancels the entry timer; expiration triggers the alarm.
- Triggered-state disarm works through the dashboard.
- Power loss, HA restart, Node-RED restart, and unavailable sensors are handled safely.
- Audible, visual, and remote notifications behave as documented.

Some tests are completed; others remain open in v1.0.3. This list is an acceptance plan, not a record that all checks have passed.

## 10. Roadmap

### v1.0.2 — Released (August 2, 2026)

Dashboard refinements, Active Bypasses panel, legacy-iPad-compatible keypad cards, state transition views, and automatic keypad/bypass-panel timeouts.

### v1.0.3 — Live development

PIN workflow corrections, pre-arm validation, arm-request reset, sensor mapping fixes, and ongoing work on entry-door classification, entry-path motion suppression, entry timer behavior, fault feedback, and production sensor mapping.

### v1.0.4 — Planned

Remaining production Zooz hardware installation and validation, including leak detectors and siren/chime devices.

### v1.1.0 — Planned

Alarm history, chime volume settings, testing-mode improvements, dashboard refinements, and system About/Configuration page.

### v2.0.0 — Planned

Smoke/CO relay integration, automatic water shutoff, additional leak detectors, and enhanced notification logic.

## 11. Adapting this project

This project is **not plug-and-play**. A future public repository should include:

- A sanitized `house_alarm.yaml` example with secrets removed.
- Node-RED flow exports, organized by subsystem.
- A dashboard YAML export and list of required custom cards.
- Sensor inventory and example zone/bypass mappings.
- Installation prerequisites and supported versions.
- A configuration checklist, troubleshooting notes, and tested acceptance cases.
- Backup/restore guidance and explicit limitations of self-monitoring.

Never commit PINs, Home Assistant tokens, personal addresses, internal URLs, or other secrets. Users should make and verify backups before adapting the flows.

## 12. Disclaimer

This is a personal DIY security project. It is not represented as a certified alarm or fire-safety system, does not imply professional monitoring, and should not be used as the sole means of detecting fire, carbon monoxide, or other life-threatening hazards. Follow applicable codes and retain independently certified life-safety devices.
