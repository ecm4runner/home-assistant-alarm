Author       : ecm4runner
Platform     : Home Assistant + Node-RED
Configuration File : /config/packages/house_alarm.yaml
License      : Personal Use

Design Goal: Replace the legacy ADT alarm system with a fully integrated Home Assistant 
and Node-RED solution using Zooz Z-Wave hardware and Alexa voice interaction.

## ============================================================
# House Alarm
# Project started: April 2025
# # Current Released Version: v1.0.2
# Active Development Version: v1.0.3
# System Status: Operational
# ============================================================

Architecture:
- Home Assistant Manual Alarm provides alarm entity/state.
- Node-RED controls all alarm logic.
- Home Assistant provides UI, dashboard, and helper entities.
- Alexa provides voice announcements.
- Zooz Z-Wave sensors provide all security inputs.
- Zooz Siren/Chime devices provide audible notifications.
- iPad Mini provides the wall-mounted alarm kiosk.

# ============================================================
# Current Release - v1.0.2 (Released)
# ============================================================

Status: Released (2026-08-02)

### Added
- Added dynamic **Active Bypasses** panel using Auto-Entities.
- Added **Active Bypasses** dashboard title.
- Added **Stack-In-Card** to group the title and bypass list into a single panel.
- Added placeholder title card above the PIN keypad for consistent dashboard layout.
- Added **Armed Home → Ready to Disarm** transition card.

### Changed
- Refined alarm dashboard layout for iPad Mini wall panel.
- Converted keypad buttons to **Mushroom Legacy Template Cards** for improved compatibility with older iPad Safari.
- Simplified keypad button appearance by using icon-only numeric buttons.
- Improved dashboard consistency between normal, keypad, and bypass-management views.

### Tested
- Verified Auto-Entities updates dynamically as bypasses are enabled and disabled.
- Verified Stack-In-Card layout on the iPad Mini.
- Verified new disarm workflow and dashboard state transitions.
- Verified automatic timeout of the PIN keypad.
- Verified automatic timeout of the Manage Bypasses panel.


### Known Issues
- iPad Mini occasionally returns to the Home Assistant login page after extended idle. Investigation continues.

## ============================================================
# Next Release
# ============================================================

# v1.0.3 - In Development
# Status: Live / Operational
# Last Updated: 2026-11-08
#
# Development is performed directly on the production system.
# Completed changes are immediately operational.
# Version remains in development until planned work is finished.

### Added
- Added PIN-authorized Arm Home and Arm Away dashboard workflows.
- Added `input_select.house_alarm_arm_request` to communicate arming requests to Node-RED.
- Added Node-RED pre-arm zone validation for Home and Away.
- Added separate Clear and Faulted outputs for pre-arm checks.
- Added bypass-aware pre-arm validation using Home Assistant sensor states.
- Added automatic reset of the arm request helper after pre-arm evaluation.
- Connected Home and Away arming actions to the Home Assistant Manual Alarm.
- Added keypad cleanup after successful arming authorization.

### Changed
- Updated dashboard actions for Arm Home, Arm Away, Disarm, Entry Delay, and Triggered states.
- Updated disarm script to reset `input_select.alarm_keypad_mode` to `none`.
- Refined Home/Away arming routing in Node-RED.
- Continued production sensor naming and zone mapping.

### Fixed
- Corrected Arm Away dashboard button calling the Home keypad script.
- Corrected Arm Home Action node incorrectly calling `alarm_arm_away`.
- Corrected disarm keypad actions during entry delay and triggered states.
- Corrected keypad mode remaining set to `disarm` after successful disarming.
- Corrected Living Room Motion sensor incorrectly labeled as Master Bedroom Right Window.
- Verified reset wiring for `input_select.house_alarm_arm_request` on both Clear and Faulted paths.

### Tested
- Verified Arm Home with correct PIN transitions immediately to `armed_home`.
- Verified Arm Away with correct PIN transitions through `arming` to `armed_away`.
- Verified approximately 60-second Away exit delay.
- Verified disarming from armed states using the custom dashboard.
- Verified canceling arming with the correct PIN.
- Verified pre-arm validation with all zones secure.
- Verified pre-arm validation with one and multiple faulted zones.
- Verified bypassed zones are excluded from pre-arm fault detection.
- Verified correct Home/Away routing through Node-RED.
- Verified the keypad closes after successful PIN authorization.

### In Progress
- Complete production sensor naming and zone mapping.
- Finalize production Node-RED Alarm Sensors flow.
- Refine 30-second Armed Away entry delay handling.
- Verify bypass behavior in the Alarm Engine, independently of pre-arm validation.

### Known Issues
- Entry-delay handling needs refinement to prevent entry-path motion from causing an immediate alarm.
- Dashboard does not yet display faulted zones when an arming request is rejected.
- Away arming countdown display may stop updating before arming completes.
- Incorrect PIN feedback needs improvement.

### Next Development Tasks
- Configure Front Door and Garage Entry Door as the only delayed-entry doors.
- Configure Back Door as an immediate-trigger perimeter zone.
- Suppress Living Room Motion only during an active, valid Away entry delay.
- Keep all windows and other interior motion sensors active during entry delay.
- Verify entry timer cancellation after successful disarming.
- Test full entry-delay expiration and alarm-trigger behavior.
- Add dashboard indication of faulted zones and failed arming requests.
- Add Alexa announcements for faulted zones.
- Allow bypassing faulted zones during arming.
- Display faulted zones during entry delay.

# ============================================================
# Future Enhancements
# ============================================================

# v1.0.4 - Planned
# Existing production hardware installation tasks retained.

### Additional Planned Features
- Add local keypad audio feedback for numeric buttons, Enter, and Cancel.
- Investigate Zooz ZSE50 chimes for arming, entry-delay, and alarm notifications.
- Add correct/incorrect PIN audible feedback.
- Consider automatic Arm Home as part of a future nighttime routine.

## v1.1.0
- Alarm history/log.
- Configurable chime volumes.
- Alarm Testing mode enhancements.
- Dashboard refinements.
- Add Alarm System About / Configuration page showing software version, platform versions, hardware models, firmware, and test status.

## v2.0.0
- Smoke / CO relay integration.
- Automatic water shutoff.
- Additional leak detectors.
- Enhanced notification logic.

# ============================================================
# Release History
# ============================================================

# --------------------------------------------------------------
#  v1.0.1 - 2026-08-01
# --------------------------------------------------------------

### Added
- Added complete zone bypass helper structure.
- Added leak detector bypass helpers.
- Added keypad cancel cleanup.
- Added automatic timeout for the PIN keypad.
- Added automatic timeout for the Manage Bypasses panel.
- Added wrong pin attempts -- trigger alram too many
- Added distrss pin feature -- no action assoiated

### Changed
- Standardized bypass helper naming convention.
- Organized helpers into Doors, Windows, Motion, and Leak sections.
- Updated comments to document Node-RED entry delay handling.


### Fixed
- Corrected helper name typos.
- Reset keypad mode to `none` when cancelling.

# --------------------------------------------------------------
## v1.0.0 - 2026-07-XX
# --------------------------------------------------------------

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

