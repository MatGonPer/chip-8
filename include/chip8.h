#ifndef CHIP8_H
#define CHIP8_H

#include <stdint.h>
#include <stdbool.h>

// Tamanhos
#define MEMORY_SIZE 4096
#define REGISTER_COUNT 16
#define STACK_SIZE 16
#define KEYPAD_SIZE 16

// Display
#define DISPLAY_WIDTH 64
#define DISPLAY_HEIGHT 32
#define DISPLAY_SIZE (DISPLAY_WIDTH * DISPLAY_HEIGHT)

// Endereços
#define ROM_START_ADDRESS 0x200
#define FONTSET_START_ADDRESS 0x50

// Fontset
#define FONTSET_SIZE 80

typedef struct {
  // Memória de 4KB
  uint8_t memory[MEMORY_SIZE];
  // Registradores V0-VF - VF é um Registrador Especial contém flags
  uint8_t v[REGISTER_COUNT];
  // Registrador Index Register - Guarda endereços de memória
  uint16_t i;
  // Registrador Program Counter - Aponta para a instrução atual na memória
  uint16_t pc;
  // Stack pilha
  uint16_t stack[STACK_SIZE];
  // Registrador Stack Pointer - Aponta para o topo da pilha
  uint8_t sp;
  // Display 64x32 pixels = 2048 pixels
  uint8_t display[DISPLAY_SIZE];
  // Keypad de 16 teclas
  uint8_t keypad[KEYPAD_SIZE];
  uint8_t delay_timer;
  uint8_t sound_timer;
  bool draw_flag;
} Chip8;

// Inicializa o emulador CHIP-8
void chip8_init(Chip8* chip8);

// Carrega uma ROM do arquivo para a Memória
// Retorna true se sucesso, false se erro
bool chip8_load_rom(Chip8* chip8, const char* filename);

#endif
