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

## Repository Structure

- `docs/` — Design documentation
- `node-red/` — Node-RED alarm flows
- `home-assistant/` — Home Assistant configuration and helpers
- `screenshots/` — Dashboard and flow screenshots

## Project Status

Active development and testing.
