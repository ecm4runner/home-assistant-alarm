# House Alarm — Notification Chart

This document defines the planned audible, visual, and remote notifications for alarm-related events.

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
- Phone and Alexa notifications are included where specified in the matrix.
- This chart describes the intended notification behavior; implementation status may vary.