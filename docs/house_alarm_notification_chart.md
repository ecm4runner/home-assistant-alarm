# House Alarm — Notification Chart
This document defines the intended audible, visual, and remote notifications for alarm-related events.

Current Release: v1.0.3
Last Updated: 2026-11-11

The notification matrix includes both implemented and planned functionality. Individual notification actions may vary by event.

## Notification Matrix

| Event | Chime | Voice | Lights | Phone | Alexa |
|---|:---:|---|:---:|:---:|:---:|
| Front Door | ✓ | "Front Door" | — | — | — |
| Back Door | ✓ | "Back Door" | — | — | — |
| Garage Door | ✓ | "Garage Door" | — | — | — |
| Alarm Armed | ✓ | "Alarm Armed" | White flash | — | Optional |
| Entry Delay | ✓ | "Entry Delay Started" | Yellow flash | — | Optional |
| Alarm Triggered | Siren | "Alarm Triggered" | Red flash | ✓ | ✓ |
| Water Leak | ✓ | "Laundry Room Water Leak" | Blue flash | ✓ | ✓ |
| Smoke/CO | Siren | "Evacuate Immediately" | Red flash | ✓ | ✓ |

## Legend

- **✓** — Notification enabled or planned.
- **—** — No notification.
- **Optional** — Notification may be enabled based on configuration.
- **Siren** — Alarm siren instead of a standard chime.

## Notes

- Voice messages are the defined announcements for each event.
- Lighting effects indicate the type of event using different colors.
- Mobile and Alexa alarm notifications were reconnected and restored for v1.0.3.
- Siren and spoken-chime enhancements are planned for v1.0.4.
- This chart describes the intended notification behavior; implementation and testing status may vary by event.
- Smoke/CO integration and related responses remain planned for a future release.