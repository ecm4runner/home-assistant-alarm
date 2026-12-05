![Home Assistant Alarm - HA + Node-RED + Zooz](images/home_assistant_alarm_logo.png)

# Home Assistant Alarm System

A custom home security alarm system built using **Home Assistant** and **Node-RED**, replacing a traditional ADT alarm panel.

**Current Release:** v1.0.3  
**Release Date:** November 11, 2026  
**Status:** Operational — Active Development

## Overview

The system uses Zooz Z-Wave sensors, Home Assistant entities and helpers, and Node-RED automation to provide a configurable, self-managed home alarm system.

Home Assistant maintains the alarm state and provides the dashboard interface, while Node-RED handles sensor monitoring, arming logic, entry delays, bypasses, and alarm responses.

The system is designed around a custom dashboard suitable for a wall-mounted tablet.

### Features

- Six alarm states: `disarmed`, `arming`, `armed_home`, `armed_away`, `pending`, and `triggered`
- PIN-based arming and disarming through the custom dashboard
- Home and Away arming modes
- Configurable entry and exit delays
- Zone-based immediate and delayed-entry alarm triggering
- Individual sensor bypass controls
- Dynamic **Active Bypasses** display and count
- Pre-arm zone validation for Home and Away modes
- Bypass-aware pre-arm validation and alarm monitoring
- Flashing dashboard warning displaying faulted zone names when arming is rejected
- Automatic keypad timeout and cleanup
- Discreet distress status indicator
- Zooz Z-Wave sirens and chimes
- Mobile and Alexa alarm notifications
- Custom Home Assistant dashboard

## What's New in v1.0.3

### Pre-Arm Zone Validation

Before arming, Node-RED evaluates the applicable security zones based on the requested Home or Away mode.

- Secure zones allow the arming process to continue.
- Faulted, unbypassed zones prevent arming.
- Bypassed zones are excluded from pre-arm fault detection.
- Multiple faulted zones are identified and displayed on the dashboard.

### Dashboard Fault Warning

When an arming request is rejected, the dashboard displays a flashing warning identifying the faulted zones.

This allows the user to identify and correct open or faulted sensors before attempting to arm again.

### Distress Status Indicator

The Arm Home icon also serves as a discreet distress-status indicator.

- **Blue icon:** Normal operation
- **Green icon:** Distress status active (`input_boolean.alarm_distress` is on)

The indicator provides visual confirmation without displaying an obvious distress warning.

### Additional Improvements

- Corrected keypad timeout cancellation when the keypad closes.
- Refined entry-delay and immediate-trigger zone handling.
- Verified bypass handling during pre-arm checks and active alarm monitoring.
- Removed obsolete test helpers and temporary development nodes.
- Reconnected mobile and Alexa alarm notifications.
- Completed functional Tests 1–18, covering arming, disarming, entry delays, immediate violations, bypasses, and multiple faulted zones.

See the [Change Log](docs/house_alarm_change_log.md) for complete release details.

## Documentation

- [Software Design Document](docs/House_Alarm_System_Design_v1_0_3.md)
- [Hardware List](docs/hardware_list.md)
- [New Sensor Setup](docs/house_alarm_new_device_setup.md)
- [Notification Chart](docs/house_alarm_notification_chart.md)
- [Change Log](docs/house_alarm_change_log.md)

## Alarm Dashboard

The Home Assistant dashboard provides controls for arming, disarming, managing bypasses, and monitoring alarm status.

### Dashboard Configuration

The complete dashboard YAML is available in [house-alarm-dashboard.yaml](home-assistant/dashboards/house-alarm-dashboard.yaml).

The dashboard uses custom Home Assistant frontend cards and styling, including:

- Mushroom Cards (including Legacy Template Cards)
- Auto-Entities
- Stack-In-Card
- Card-Mod

These components must be installed where referenced by the dashboard YAML. Theme-specific appearances and backgrounds are optional.

### Main Dashboard

![Main Alarm Dashboard](screenshots/alarm-panel.PNG)

### Arming and Armed States

| Armed Home | Armed Away |
|:---:|:---:|
| ![Armed Home](screenshots/alarm-armed-home.PNG) | ![Armed Away](screenshots/alarm-armed-away.PNG) |

| Arming Away | Entry Delay |
|:---:|:---:|
| ![Arming Away](screenshots/alarm-arming-away.PNG) | ![Entry Delay](screenshots/alarm-entry-delay.PNG) |

### Pre-Arm Validation

When one or more required zones are faulted, the dashboard displays a flashing warning identifying the affected zones.

![Pre-Arm Faulted Zones](screenshots/alarm-prearm-faulted-zones.PNG)

### Distress Indicator

The Arm Home icon changes from blue to green when the distress status helper is enabled.

![Distress Indicator Active](screenshots/alarm-distress-green.PNG)

### Alarm Triggered

![Alarm Triggered](screenshots/alarm-triggered.PNG)

### Security and Management

| PIN Keypad | Manage Bypasses |
|:---:|:---:|
| ![PIN Keypad](screenshots/alarm-keypad.PNG) | ![Manage Bypasses](screenshots/alarm-manage-bypass.PNG) |

### Dashboard Themes

The alarm dashboard uses the currently selected Home Assistant theme. The primary screenshots in this README show the dashboard with a custom Matrix theme applied.

The Matrix background and its visual effects are supplied by the Home Assistant theme, not by the alarm dashboard YAML.

**No specific theme is required.** The dashboard can be used with Home Assistant's default theme or other compatible custom themes, although backgrounds, colors, button styling, and text contrast may vary.

Changing the theme does not change the underlying alarm logic or Node-RED flows.

### Alternate Theme Examples

The following screenshots demonstrate how the same alarm dashboard appears with different Home Assistant themes.

**Earthbound Theme**

![Alarm Dashboard - Earthbound Theme](images/house-alarm-earthbound.png)

**Milcom Army Theme**

![Alarm Dashboard - Milcom Army Theme](images/house-alarm-milcom-army.png)

## Repository Structure

- `docs/` — Software design, hardware list, change log, sensor setup, and notification documentation
- `node-red/` — Node-RED alarm flows, exported as formatted JSON
- `home-assistant/` — Home Assistant configuration, helpers, scripts, timers, and sensor groups
- `home-assistant/dashboards/` — Custom alarm dashboard YAML configuration
- `screenshots/` — Dashboard screenshots showing alarm states and features
- `images/` — Project logo and alternate theme screenshots
- `sync-flows.sh` — Git Bash script to import, rename, validate, and format Node-RED flow exports

## Project Status

**v1.0.3 — Released November 11, 2026**

Core alarm functionality is operational and has completed the v1.0.3 functional test sequence.

The project remains under active development, with additional audible notifications, dashboard improvements, and hardware integrations planned.

### Planned Enhancements

**v1.0.4**
- Siren and spoken-chime improvements
- Additional keypad audio feedback

**v1.0.5**
- Zone revalidation at the end of the Away exit delay

**Future Releases**
- Admin status and configuration page
- Dedicated distress-clear dashboard control
- Alarm event history
- Additional safety and hardware integrations

## Important Notes

This is a custom DIY residential alarm system, not a certified or professionally monitored security installation.

Configuration files and Node-RED flows are specific to the original installation and require adaptation, testing, and validation before use elsewhere.

PINs, credentials, and other sensitive information are intentionally excluded from the repository.

## License

Released under the [MIT License](LICENSE). Provided as-is, without warranty; this is not a certified security product.
