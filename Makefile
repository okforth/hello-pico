.PHONY: default build clean flash monitor help

default: rebuild flash-monitor

build:
	@mkdir -p build
	@cd build && cmake .. && make

clean:
	@rm -rf build/*

rebuild: clean build

monitor:
	@echo "Opening serial monitor on /dev/ttyUSB0 at 115200 baud..."
	@echo "Press Ctrl+A then Ctrl+X to exit picocom"
	@sudo picocom /dev/ttyUSB0 -b 115200

run: build monitor

flash: build
	@echo "Checking for Pico in BOOTSEL mode..."
	@if [ -d "/media/$(USER)/RP2350" ]; then \
		echo "Copying hello.uf2 to Pico..."; \
		cp build/hello.uf2 /media/$(USER)/RP2350/; \
		echo "Flashed! Waiting for device to reboot..."; \
		sleep 2; \
	else \
		echo "ERROR: Pico not found in BOOTSEL mode!"; \
		echo "Hold BOOTSEL button while plugging in USB"; \
		exit 1; \
	fi

flash-monitor: flash monitor

help:
	@echo "Pico Project Makefile"
	@echo ""
	@echo "Usage:"
	@echo "  make build		- Build the project"
	@echo "  make clean		- Clean build directory"
	@echo "  make rebuild		- Clean and rebuild"
	@echo "  make monitor		- Open serial monitor (picocom)"
	@echo "  make run		- Build and open monitor"
	@echo "  make flash		- Flash .uf2 to Pico (BOOTSEL mode)"
	@echo "  make flash-monitor	- Flash and open monitor"
	@echo "  make help		- Show this help"
