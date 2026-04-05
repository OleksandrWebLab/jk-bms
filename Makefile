.PHONY: help validate compile upload run logs clean install dashboard

CONFIG = battery_management_system.yaml

help:
	@echo "BMS Management commands:"
	@echo ""
	@echo "  make validate - Validate YAML"
	@echo "  make compile  - Compile firmware"
	@echo "  make upload   - Upload firmware"
	@echo "  make run      - Compile and upload"
	@echo "  make logs     - View logs"
	@echo "  make dashboard - Start dashboard"

install:
	pip install esphome

validate:
	esphome config $(CONFIG)

compile: validate
	esphome compile $(CONFIG)

upload: compile
	esphome upload $(CONFIG)

run:
	esphome run $(CONFIG)

logs:
	esphome logs $(CONFIG)

dashboard:
	esphome dashboard .

clean:
	rm -rf .esphome
	rm -rf battery_management_system
