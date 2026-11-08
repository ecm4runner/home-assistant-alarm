# Home Assistant Alarm System

A custom home security alarm system built using **Home Assistant** and **Node-RED**, replacing a traditional ADT alarm panel.

## Overview

The system uses Z-Wave sensors, Home Assistant entities and helpers, and Node-RED automation to provide a configurable alarm system.

### Features

- Six alarm states: `disarmed`, `arming`, `armed_home`, `armed_away`, `pending`, and `triggered`
- PIN-based arming and disarming
- Home and Away arming modes
- Entry and exit delays
- Sensor bypass controls
- Faulted-zone checks before arming
- Custom Home Assistant dashboard
- Audible chimes and alarm sirens

## Documentation

- [Software Design Document](docs/SDD.md)
- [New Sensor Setup](docs/house_alarm_new_device_setup.md)
- [Notification Chart](docs/house_alarm_notification_chart.md)
- [Change Log](docs/house_alarm_change_log.md)

## Alarm Dashboard

The Home Assistant dashboard provides controls for arming, disarming, managing bypasses, and monitoring alarm status.

### Main Dashboard

![Main Alarm Dashboard](screenshots/alarm-panel.PNG)

### Arming and Armed States

| Armed Home | Armed Away |
|:---:|:---:|
| ![Armed Home](screenshots/alarm-armed-home.PNG) | ![Armed Away](screenshots/alarm-armed-away.PNG) |

| Arming Away | Entry Delay |
|:---:|:---:|
| ![Arming Away](screenshots/alarm-arming-away.PNG) | ![Entry Delay](screenshots/alarm-entry-delay.PNG) |

### Alarm Triggered

![Alarm Triggered](screenshots/alarm-triggered.PNG)

### Security and Management

| PIN Keypad | Manage Bypasses |
|:---:|:---:|
| ![PIN Keypad](screenshots/alarm-keypad.PNG) | ![Manage Bypasses](screenshots/alarm-manage-bypass.PNG) |

## Repository Structure

- `docs/` — Design documentation
- `node-red/` — Node-RED alarm flows
- `home-assistant/` — Home Assistant configuration and helpers
- `screenshots/` — Dashboard and flow screenshots

## Project Status

Active development and testing.
