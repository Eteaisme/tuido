CXX := g++
CXXFLAGS := -std=c++17 -Wall -Wextra -O2

SRC_DIR := src
BUILD_DIR := build
BIN_DIR := bin
APP_NAME := tuido
CMD_NAME := td
BIN := $(BIN_DIR)/$(APP_NAME)

SRC := $(wildcard $(SRC_DIR)/*.cpp)
OBJ := $(patsubst $(SRC_DIR)/%.cpp,$(BUILD_DIR)/%.o,$(SRC))

all: $(BIN)

$(BIN): $(OBJ) | $(BIN_DIR)
	@echo "Linking $(APP_NAME)..."
	$(CXX) $(OBJ) -o $@

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.cpp | $(BUILD_DIR)
	@echo "Compiling $<..."
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

$(BIN_DIR):
	mkdir -p $(BIN_DIR)

clean:
	rm -rf $(BUILD_DIR) $(BIN_DIR)

install: $(BIN)
	@echo "Installing $(CMD_NAME) to /usr/local/bin..."
	sudo cp $(BIN) /usr/local/bin/$(CMD_NAME)
	sudo chmod +x /usr/local/bin/$(CMD_NAME)
	@echo "Installed successfully. You can now run '$(CMD_NAME) -l'"

uninstall:
	@echo "Removing /usr/local/bin/$(CMD_NAME)..."
	sudo rm -f /usr/local/bin/$(CMD_NAME)
	@echo "Uninstalled successfully."

.PHONY: all clean install uninstall
