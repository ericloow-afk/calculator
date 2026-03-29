# x86-32 Assembly Calculator

A simple command-line calculator written in x86-32 assembly (NASM syntax) for Linux systems.

## Features

- **Basic Arithmetic Operations**: Addition (+), Subtraction (-), Multiplication (*), Division (/)
- **Interactive CLI**: User-friendly prompts for input
- **Division by Zero Protection**: Detects and handles division by zero errors
- **Well-Commented Code**: Clear, documented assembly code
- **Simple Build System**: Makefile for easy compilation

## Requirements

To build and run this calculator, you need:

- **Linux OS** (or WSL with 32-bit support)
- **NASM** (Netwide Assembler) - for compilation
- **ld** (GNU Linker) - for linking
- **32-bit support** (glibc32, gcc-multilib for newer systems)

### Installation

On Ubuntu/Debian:
```bash
sudo apt-get install nasm binutils gcc-multilib
```

On Fedora/RHEL:
```bash
sudo dnf install nasm gcc gcc-c++ glibc-devel.i686
```

## Building

### Using Make

```bash
make              # Build the calculator
make clean        # Remove build artifacts
make run          # Build and run the calculator
```

### Manual Build

```bash
nasm -f elf32 calculator.asm -o calculator.o
ld -m elf_i386 -o calculator calculator.o
```

## Usage

Run the calculator:

```bash
./calculator
```

The program will:
1. Prompt you to enter the first number
2. Prompt you to enter an operation (+, -, *, /)
3. Prompt you to enter the second number
4. Display the result

### Example

```
Enter first number: 10
Enter operation (+, -, *, /): +
Enter second number: 5
Result: 15
```

## Handling Errors

### Division by Zero

If you attempt to divide by zero, the program will display:

```
Enter first number: 10
Enter operation (+, -, *, /): /
Enter second number: 0
Error: Division by zero!
```

## Assembly Overview

### Key Functions

- **_start**: Main entry point and program flow
- **read_number**: Reads and parses an integer from stdin
- **read_operation**: Reads an operation character from stdin
- **print_number**: Prints a signed 32-bit integer to stdout

### Data Sections

- **Prompts**: User interface messages
- **Input Buffer**: Stores raw user input
- **Registers**: num1, num2, operation, result for storing values

### Operations Implementation

- **Addition**: Direct `add` instruction
- **Subtraction**: Direct `sub` instruction
- **Multiplication**: `imul` instruction for signed multiplication
- **Division**: `idiv` instruction with sign-extension (`cdq`)

## Code Structure

```
calculator.asm
├── Data Section (.data)
│   ├── Prompt messages
│   └── String lengths
├── BSS Section (.bss)
│   ├── Input buffer
│   ├── Number storage
│   └── Result storage
└── Text Section (.text)
    ├── _start (main logic)
    ├── read_number (parsing)
    ├── read_operation (input)
    └── print_number (output)
```

## System Calls Used

The calculator uses x86-32 Linux syscalls:

- **syscall 1** (exit): Exit the program
- **syscall 3** (read): Read from stdin
- **syscall 4** (write): Write to stdout

## Limitations

- **Positive and Negative Numbers**: Supports signed integers
- **No Floating Point**: Only integer arithmetic
- **Limited Precision**: 32-bit signed integers (-2,147,483,648 to 2,147,483,647)
- **Simple Error Handling**: Division by zero is the only explicit error case
- **No History**: Each run is independent

## Future Enhancements

Possible improvements:

- Support for more operations (modulo, exponentiation)
- Floating-point arithmetic
- Expression evaluation (e.g., "5 + 3 * 2")
- Input validation and error messages
- 64-bit version

## Author

Created as an educational x86-32 assembly example for Linux.

## License

Free to use and modify for educational purposes.
