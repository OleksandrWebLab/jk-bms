.PHONY: help validate compile upload run logs clean install dashboard \
        s3-validate s3-run s3-usb s3-logs

# Bare `esphome` has a broken shebang after the project folder moved; call the
# venv interpreter module directly so every target actually runs.
ESPHOME = .venv/bin/python -m esphome

CONFIG = battery_management_system.yaml
S3_CONFIG = battery_management_system_s3.yaml
S3_PORT = /dev/ttyUSB0

help:
	@echo "BMS Management commands:"
	@echo ""
	@echo "  Stable device (esp32dev, BMS2+3):"
	@echo "    make validate  - Validate YAML"
	@echo "    make compile   - Compile firmware"
	@echo "    make upload    - Upload firmware"
	@echo "    make run       - Compile and upload"
	@echo "    make logs      - View logs"
	@echo ""
	@echo "  S3 device (esp32-s3, BMS1):"
	@echo "    make s3-validate - Validate S3 YAML"
	@echo "    make s3-run      - Flash S3 (prompts OTA/serial target)"
	@echo "    make s3-usb      - Flash S3 over USB ($(S3_PORT))"
	@echo "    make s3-logs     - View S3 logs"
	@echo ""
	@echo "  make dashboard - Start dashboard"

install:
	pip install esphome

validate:
	$(ESPHOME) config $(CONFIG)

compile: validate
	$(ESPHOME) compile $(CONFIG)

upload: compile
	$(ESPHOME) upload $(CONFIG)

run:
	$(ESPHOME) run $(CONFIG)

logs:
	$(ESPHOME) logs $(CONFIG)

s3-validate:
	$(ESPHOME) config $(S3_CONFIG)

s3-run:
	$(ESPHOME) run $(S3_CONFIG)

s3-usb:
	$(ESPHOME) run $(S3_CONFIG) --device $(S3_PORT)

s3-logs:
	$(ESPHOME) logs $(S3_CONFIG)

dashboard:
	$(ESPHOME) dashboard .

clean:
	rm -rf .esphome
	rm -rf battery_management_system
