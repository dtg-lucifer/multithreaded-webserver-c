.PHONY: setup
setup:
	@echo ">>> Setting up the project..."
	mkdir -p build
	mkdir -p bin
	cmake \
		-B build \
		-G Ninja \
		-DCMAKE_EXPORT_COMPILE_COMMANDS=ON \
		. .
	@echo ">>> Setup complete."

.PHONY: build
build:
	@echo ">>> Building the project..."
	cmake \
		--build ./build \
		--target all \
		-j $(nproc)