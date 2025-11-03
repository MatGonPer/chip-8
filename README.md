# CHIP-8 Emulator

Um emulador de CHIP-8 escrito em C puro usando SDL2.

## 🎮 Sobre o Projeto

Este é um projeto de aprendizado para entender emulação e programação de baixo nível.

## 🛠️ Dependências

- GCC ou Clang
- SDL2
- Make

## 📦 Instalação

### Ubuntu/Debian
```bash
sudo apt-get install build-essential libsdl2-dev
```

### Compilar
```bash
make
```

## 🚀 Como Usar
```bash
./bin/chip8 roms/games/pong.ch8
```

## ⌨️ Controles
```
CHIP-8     Teclado
1 2 3 C    1 2 3 4
4 5 6 D    Q W E R
7 8 9 E    A S D F
A 0 B F    Z X C V
```

## 📚 Recursos

- [Cowgod's CHIP-8 Reference](http://devernay.free.fr/hacks/chip8/C8TECH10.HTM)
- [CHIP-8 Wikipedia](https://en.wikipedia.org/wiki/CHIP-8)

## 📝 TODO

- [x] Estrutura básica
- [ ] Implementar opcodes
- [ ] Sistema gráfico
- [ ] Input
- [ ] Som
- [ ] Debugging tools

## 📄 Licença

MIT License
