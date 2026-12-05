# House Alarm — Change Log

**Author:** ecm4runner  
**Platform:** Home Assistant + Node-RED  
**Configuration File:** `/config/packages/house_alarm.yaml`  
**License:** MIT (see [LICENSE](../LICENSE))  
**Project Started:** April 2025

**Current Released Version:** v1.0.3  
**System Status:** Operational  
**Last Updated:** 2026-11-11

## Design Goal

Replace the legacy ADT alarm system with a fully integrated Home Assistant and Node-RED solution using Zooz Z-Wave hardware and Alexa voice interaction.

## System Architecture

- Home Assistant Manual Alarm provides the alarm entity and state.
- Node-RED controls all alarm logic.
- Home Assistant provides the UI, dashboard, and helper entities.
- Alexa provides voice announcements.
- Zooz Z-Wave sensors provide security inputs.
- Zooz Siren/Chime devices provide audible notifications.
- iPad Mini provides the wall-mounted alarm kiosk.

---

# Current Release — v1.0.3

**Status:** Released  
**Release Date:** 2026-11-11  
**Testing:** Tests 1–18 completed and verified

Development and testing were performed directly on the production system.

## Added

### Arming and Pre-Arm Validation

- Added PIN-authorized Arm Home and Arm Away dashboard workflows.
- Added `input_select.house_alarm_arm_request` to communicate arming requests to Node-RED.
- Added Node-RED pre-arm zone validation for Home and Away modes.
- Added separate Clear and Faulted outputs for pre-arm validation.
- Added bypass-aware zone validation using Home Assistant sensor states.
- Added automatic reset of the arm request helper after pre-arm evaluation.
- Connected Home and Away arming actions to the Home Assistant Manual Alarm.
- Added keypad cleanup after successful arming authorization.

### Dashboard Enhancements

- Added flashing pre-arm fault warning when an arming request is rejected.
- Added display of faulted zone names for failed pre-arm validation.
- Added support for displaying multiple faulted zones.
- Added discreet distress status indication using the Arm Home icon:
  - **Blue:** Normal operation.
  - **Green:** `input_boolean.alarm_distress` is enabled.

## Changed

- Updated dashboard actions for Arm Home, Arm Away, Disarm, Entry Delay, and Triggered states.
- Updated disarm script to reset `input_select.alarm_keypad_mode` to `none`.
- Refined Home/Away arming routing in Node-RED.
- Refined entry-delay and immediate-trigger zone handling.
- Continued production sensor naming and zone mapping.
- Reconnected mobile alarm notifications.
- Reconnected Alexa alarm notifications.

## Fixed

- Corrected Arm Away dashboard button calling the Home keypad script.
- Corrected Arm Home Action node incorrectly calling `alarm_arm_away`.
- Corrected disarm keypad actions during entry delay and triggered states.
- Corrected keypad mode remaining set to `disarm` after successful disarming.
- Corrected keypad timeout cancellation when the keypad closes.
- Corrected Living Room Motion sensor incorrectly labeled as Master Bedroom Right Window.
- Verified reset wiring for `input_select.house_alarm_arm_request` on both Clear and Faulted paths.
- Corrected entry-delay behavior to distinguish delayed-entry zones from immediate-trigger zones.
- Corrected bypass handling in the alarm monitoring and validation logic.
- Added visible feedback for faulted zones when arming is rejected.

## Tested

Completed and verified Tests 1–18, covering the following functionality:

### Arming and Disarming

- Verified Arm Home with correct PIN transitions immediately to `armed_home`.
- Verified Arm Away with correct PIN transitions through `arming` to `armed_away`.
- Verified approximately 60-second Away exit delay.
- Verified disarming from armed states using the custom dashboard.
- Verified canceling arming with the correct PIN.
- Verified correct Home/Away routing through Node-RED.
- Verified keypad closes after successful PIN authorization.
- Verified keypad timeout cancellation when the keypad closes.

### Pre-Arm Validation

- Verified pre-arm validation with all required zones secure.
- Verified pre-arm validation with one faulted zone.
- Verified pre-arm validation with multiple faulted zones.
- Verified bypassed zones are excluded from pre-arm fault detection.
- Verified flashing dashboard warning for failed pre-arm checks.
- Verified faulted zone names are displayed correctly.

### Alarm Monitoring

- Verified Armed Home and Armed Away sensor behavior.
- Verified entry-delay operation.
- Verified immediate-trigger zone violations.
- Verified bypassed sensors do not trigger the alarm.
- Verified alarm response to multiple faulted zones.
- Verified applicable entry-path motion handling during an active entry delay.

### Distress Indication

- Verified Arm Home icon displays blue during normal operation.
- Verified Arm Home icon displays green when `input_boolean.alarm_distress` is enabled.

## Development Cleanup

- Removed obsolete simulated motion helpers.
- Removed temporary test nodes no longer required.
- Retained disconnected full-message Debug nodes for future troubleshooting.
- Retained siren test Inject node.
- Retained manual distress-clear Inject node.
- Reconnected mobile and Alexa alarm notifications.

## Deferred Enhancements

The following items were intentionally deferred and are not part of v1.0.3:

- **v1.0.4:** Siren and spoken-chime enhancements.
- **v1.0.5:** Recheck zone status at the end of the exit delay.
- **Future:** Admin status page.
- **Future:** Dedicated distress-clear dashboard control.

## Items for Continued Observation
- Incorrect PIN feedback may be improved in a future release.

## System Architecture:
Replace “iPad Mini provides the wall-mounted alarm kiosk” with “Wall-mounted tablet provides the alarm dashboard interface; replacement hardware pending.”
##  Future Hardware: 
Add “Evaluate Samsung Galaxy Tab A11 as replacement wall-mounted alarm panel — TBD.”

# Previous Release — v1.0.2

**Status:** Released  
**Release Date:** 2026-08-02

## Added

- Added dynamic **Active Bypasses** panel using Auto-Entities.
- Added **Active Bypasses** dashboard title.
- Added **Stack-In-Card** to group the title and bypass list into a single panel.
- Added placeholder title card above the PIN keypad for consistent dashboard layout.
- Added **Armed Home → Ready to Disarm** transition card.

## Changed

- Refined alarm dashboard layout for iPad Mini wall panel.
- Converted keypad buttons to **Mushroom Legacy Template Cards** for improved compatibility with older iPad Safari.
- Simplified keypad button appearance by using icon-only numeric buttons.
- Improved dashboard consistency between normal, keypad, and bypass-management views.

## Tested

- Verified Auto-Entities updates dynamically as bypasses are enabled and disabled.
- Verified Stack-In-Card layout on the iPad Mini.
- Verified new disarm workflow and dashboard state transitions.
- Verified automatic timeout of the PIN keypad.
- Verified automatic timeout of the Manage Bypasses panel.

## Known Issues at Release

- iPad Mini occasionally returns to the Home Assistant login page after extended idle.

---

# Future Enhancements

## v1.0.4 — Planned

### Siren and Chime Enhancements

- Add local keypad audio feedback for numeric buttons, Enter, and Cancel.
- Investigate Zooz ZSE50 chimes for arming, entry-delay, and alarm notifications.
- Add correct/incorrect PIN audible feedback.
- Improve siren and spoken-chime behavior.

### Additional Planned Features

- Continue existing production hardware installation tasks.
- Consider automatic Arm Home as part of a future nighttime routine.

## v1.0.5 — Planned

### Exit Delay Validation

- Recheck applicable zone states at the end of the exit delay.
- Determine the appropriate response if a zone becomes faulted during the exit delay.
- Preserve bypass-aware validation behavior.

## Future — Version Not Assigned

- Add Admin status page.
- Add dedicated dashboard control to clear distress status.

## v1.1.0 — Planned

- Alarm history/log.
- Configurable chime volumes.
- Alarm Testing mode enhancements.
- Dashboard refinements.
- Add Alarm System About / Configuration page showing:
  - Software version
  - Home Assistant and Node-RED versions
  - Hardware models
  - Firmware versions
  - Test status

## v2.0.0 — Planned

- Smoke / CO relay integration.
- Automatic water shutoff.
- Additional leak detectors.
- Enhanced notification logic.

---

# Release History

## v1.0.1 — 2026-08-01

### Added

- Added complete zone bypass helper structure.
- Added leak detector bypass helpers.
- Added keypad cancel cleanup.
- Added automatic timeout for the PIN keypad.
- Added automatic timeout for the Manage Bypasses panel.
- Added incorrect PIN attempt handling with alarm triggering after excessive attempts.
- Added distress PIN feature with no associated response action.

### Changed

- Standardized bypass helper naming convention.
- Organized helpers into Doors, Windows, Motion, and Leak sections.
- Updated comments to document Node-RED entry-delay handling.

### Fixed

- Corrected helper name typos.
- Reset keypad mode to `none` when cancelling.

## v1.0.0 — July 2026

### Initial Release

- Initial Home Assistant house alarm implementation.
- Home Assistant Manual Alarm configured.
- Node-RED integrated as the primary alarm controller.
- Basic alarm dashboard created.
- Arm Home, Arm Away, and Disarm implemented.
- Entry and exit delay logic implemented.
- Zone monitoring integrated with Home Assistant entities.
- Alexa voice announcements implemented.
- Basic alarm notifications implemented.
- Initial iPad Mini wall kiosk configured.

### Notes

- Initial release established the core alarm architecture.
- Subsequent releases focus on production hardware, usability, and feature enhancements.