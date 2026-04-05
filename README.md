# ESPHome JK-BMS Monitoring

ESPHome configuration for monitoring 3x JK-BMS battery management systems via BLE using an ESP32 board.

## Features

- BLE connection to 3 JK-BMS units (JK02_32S protocol)
- Per-cell voltage and resistance monitoring (8 cells per BMS)
- Battery state tracking: SOC, current, temperature, charging cycles
- MOSFET and balancing status sensors
- Telemetry export to QuestDB via HTTP (ILP format, 5s interval)
- OTA updates with automatic BLE disconnect
- Static IP and fallback AP support

## Requirements

- ESP32 board (`esp32dev`)
- ESPHome 2024.6.0+
- [esphome-jk-bms](https://github.com/syssi/esphome-jk-bms) external component

## Setup

1. Copy `secrets.yaml.example` to `secrets.yaml` and fill in your values
2. Install ESPHome: `make install`
3. Compile and upload: `make run`

## Commands

| Command | Description |
|---------|-------------|
| `make install` | Install ESPHome |
| `make validate` | Validate YAML configuration |
| `make compile` | Compile firmware |
| `make upload` | Compile and upload to device |
| `make run` | Compile and upload (shortcut) |
| `make logs` | View device logs |
| `make dashboard` | Start ESPHome dashboard |
| `make clean` | Remove build artifacts |

## Project Structure

| File | Description |
|------|-------------|
| `battery_management_system.yaml` | Main ESPHome configuration |
| `battery_management_system_payload_*.yaml` | QuestDB ILP payload templates per BMS |
| `secrets.yaml.example` | Template for secrets |
| `Makefile` | Build and management commands |
