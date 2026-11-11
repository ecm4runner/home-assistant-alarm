# House Alarm — Adding a New Sensor

## 1. Pair and Configure the Device

1. Pair the new device in Home Assistant.
2. Rename the device and all entities according to the project naming convention.
   - Ensure entity names match the intended bypass helper naming.
3. Assign the device to the correct Home Assistant area.

## 2. Configure Home Assistant

1. Add the bypass helper in `/homeassistant/packages/house_alarm.yaml`.
2. Add the sensor to the appropriate pre-arm group(s) in `/homeassistant/house_alarm_includes/groups.yaml`.

## 3. Configure Node-RED

### Alarm Sensors Tab

Add the sensor to the **Alarm Sensors** tab.

- Configure `zone_name`.
- Configure `zone_type` (`entry`, `perimeter`, or `interior`).
- Configure the correct bypass helper mapping.
- Identify whether the sensor is part of the normal entry route.

### Alarm Notification Flow

Add the sensor to the **Alarm Notification** flow for chime announcements, if applicable.

## 4. Verify Dashboard Integration

Verify the following in the Home Assistant dashboard:

- [ ] Bypass helper appears in **Manage Bypasses**.
- [ ] Bypassed sensor appears in **Active Bypasses**.
- [ ] Active bypass count updates correctly.

## 5. Test the Sensor

Test the sensor in all applicable alarm modes.

- [ ] Correct `zone_name` appears in Node-RED debug.
- [ ] Armed Home behavior is correct.
- [ ] Armed Away behavior is correct.
- [ ] Pre-arm fault detection identifies the active sensor.
- [ ] Faulted, unbypassed sensor prevents arming and appears by name in the flashing dashboard warning.
- [ ] Multiple faulted zones display correctly when tested together.
- [ ] Bypassed sensor is excluded from pre-arm validation.
- [ ] Bypassed sensor does not trigger the alarm.
- [ ] Entry-delay behavior is correct, where applicable.

## 6. Update Documentation

Update the project documentation to reflect the newly added sensor, including:

- Sensor inventory
- Zone mapping
- Any special behavior or configuration requirements