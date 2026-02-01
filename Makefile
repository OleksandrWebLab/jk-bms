.PHONY: help validate compile upload run logs clean install dashboard monitor

DEVICE_CONFIG = example_device.yaml
DEVICE_IP = 192.168.0.70

help:
	@echo "ESPHome Project Commands:"
	@echo "  make install     - Install ESPHome"
	@echo "  make validate    - Validate configuration file"
	@echo "  make compile     - Compile firmware"
	@echo "  make upload      - Upload firmware to device"
	@echo "  make run         - Compile and upload firmware"
	@echo "  make logs        - Monitor device logs"
	@echo "  make monitor     - Monitor device logs (alias for logs)"
	@echo "  make dashboard   - Start ESPHome dashboard"
	@echo "  make clean       - Clean build files"

install:
	pip install esphome

validate:
	esphome config $(DEVICE_CONFIG)

compile:
	esphome compile $(DEVICE_CONFIG)

upload:
	esphome upload $(DEVICE_CONFIG) --device $(DEVICE_IP)

run:
	esphome run $(DEVICE_CONFIG) --device $(DEVICE_IP)

logs:
	esphome logs $(DEVICE_CONFIG) --device $(DEVICE_IP)

monitor: logs

dashboard:
	esphome dashboard .

clean:
	rm -rf .esphome
	rm -rf $(DEVICE_CONFIG:.yaml=)
