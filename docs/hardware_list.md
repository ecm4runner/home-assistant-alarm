# House Alarm — Hardware List

The hardware used in the current installation. Quantities reflect one home; scale them to your own doors, windows, and rooms.

All Zooz devices are **800 Series Long Range (800LR)** Z-Wave models.

## Security Sensors and Outputs (Installed)

| Manufacturer | Model | Description | Qty | Role in the System |
|---|---|---|---:|---|
| Zooz | ZSE41 800LR | Door/Window Contact Sensor | 15 | Perimeter zones (doors and windows) |
| Zooz | ZSE18 800LR | Indoor Motion Sensor | 6 | Interior zones (ignored when Armed Home) |
| Zooz | ZSE70 800LR | Outdoor Motion Sensor | 3 | Exterior motion detection |
| Zooz | ZSE42 800LR | Water Leak Sensor | 3 | Leak detection and notifications |
| Zooz | ZSE50 800LR | Siren/Chime | 2 | Audible chimes, entry/exit tones, and alarm siren |
| Zooz | ZEN17 800LR | Universal Relay | 1 | Smoke and CO alarm inputs from the Kidde relay modules (see Planned section) |

## Controller and Interface

| Manufacturer | Model | Description | Role in the System |
|---|---|---|---|
| Raspberry Pi | Raspberry Pi 4 | Single-board computer | Home Assistant server (with Node-RED) |
| Aeotec | Z-Stick 7 (ZWA010-A) | Z-Wave USB controller | Z-Wave network controller |
| Apple | iPad Mini 2 | Tablet | Wall-mounted alarm control panel |
| VidaBox | iPad Mini wall mount | Tablet wall mount | Mounts the iPad Mini as the wall panel |

## Planned: Smoke and CO Integration

The Kidde relay modules provide dry-contact outputs that connect to the Zooz ZEN17 inputs, bringing smoke and CO alarms into Home Assistant.

| Manufacturer | Model | Description | Qty |
|---|---|---|---:|
| Kidde | 20SAR | Hardwired Smoke Alarm | 3 |
| Kidde | 30CUAR | Hardwired Combination Smoke/CO Alarm | 2 |
| Kidde | SM120X | Smoke Alarm Relay Module | 1 |
| Kidde | CO120X | Carbon Monoxide Alarm Relay Module | 1 |

See the [Software Design Document](House_Alarm_System_Design_v1_0_3.md) and [New Sensor Setup](house_alarm_new_device_setup.md) for how devices are mapped to zones and bypass helpers.

> Product names and model numbers are listed for reference only. This project is not affiliated with or endorsed by any manufacturer.
