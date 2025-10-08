# Compiler and flags
CXX := g++
CXXFLAGS := -std=c++17 -Wall -Wextra -O2

# Directories
SRC_DIR := src
BUILD_DIR := build
BIN := tuido

# Source and object files
SRC := $(wildcard $(SRC_DIR)/*.cpp)
OBJ := $(patsubst $(SRC_DIR)/%.cpp,$(BUILD_DIR)/%.o,$(SRC))

# Default target
all: $(BIN)

# Link step
$(BIN): $(OBJ)
	@echo "Linking $@..."
	$(CXX) $(OBJ) -o $@

# Compile step
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.cpp | $(BUILD_DIR)
	@echo "Compiling $<..."
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Create build directory if missing
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

# Clean compiled files
clean:
	rm -rf $(BUILD_DIR) $(BIN)

# Install to /usr/local/bin (requires sudo)
install: $(BIN)
	sudo cp $(BIN) /usr/local/bin/
	@echo "Installed 'tuido' to /usr/local/bin/"

# Uninstall
uninstall:
	sudo rm -f /usr/local/bin/tuido
	@echo "Removed 'tuido' from /usr/local/bin/"

# Phony targets (not actual files)
.PHONY: all clean install uninstall
