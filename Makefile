# Compilador e flags
CC = gcc
CFLAGS = -Wall -Wextra -std=c11 -I./include
LDFLAGS = -lSDL2 -lm

# Diretórios
SRC_DIR = src
OBJ_DIR = build
BIN_DIR = bin
INC_DIR = include

# Arquivos
SOURCES = $(wildcard $(SRC_DIR)/*.c)
OBJECTS = $(SOURCES:$(SRC_DIR)/%.c=$(OBJ_DIR)/%.o)
TARGET = $(BIN_DIR)/chip8

# Regra principal
all: directories $(TARGET)

# Criar diretórios
directories:
	@mkdir -p $(OBJ_DIR)
	@mkdir -p $(BIN_DIR)

# Linkar
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $@ $(LDFLAGS)
	@echo "Build completo: $(TARGET)"

# Compilar objetos
$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	$(CC) $(CFLAGS) -c $< -o $@

# Limpar
clean:
	rm -rf $(OBJ_DIR) $(BIN_DIR)
	@echo "Limpeza completa"

# Rebuild
rebuild: clean all

# Rodar
run: all
	./$(TARGET) roms/test/ibm_logo.ch8

# Debug
debug: CFLAGS += -g -DDEBUG
debug: rebuild

# Mostrar ajuda
help:
	@echo "Comandos disponíveis:"
	@echo "  make          - Compila o projeto"
	@echo "  make clean    - Remove arquivos compilados"
	@echo "  make rebuild  - Limpa e recompila"
	@echo "  make run      - Compila e executa"
	@echo "  make debug    - Compila com símbolos de debug"

.PHONY: all clean rebuild run debug help directories
