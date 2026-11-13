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

See the [Change Log](docs/house_alarm_change_log