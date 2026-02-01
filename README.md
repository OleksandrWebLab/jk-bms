# ESPHome Simple Project

Basic ESPHome configuration for ESP8266 device.

## Configuration

The project includes:
- WiFi connectivity with fallback AP mode
- DHT temperature and humidity sensor on pin D4
- GPIO switch for controlling a light on pin D1
- OTA updates support
- API access

## Usage

1. Update WiFi credentials in `example_device.yaml`
2. Compile and upload: `esphome run example_device.yaml`
3. Monitor logs: `esphome logs example_device.yaml`

## Requirements

- ESPHome installed
- ESP8266 board (NodeMCU v2)
- DHT sensor (optional)
