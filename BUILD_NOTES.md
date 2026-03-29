# Build Notes - x86-32 Assembly Calculator

## Project Summary

Successfully created a complete x86-32 assembly calculator for Linux with the following components:

### 1. **calculator.asm** (Main Assembly Source)
- **Language**: x86-32 assembly (NASM syntax)
- **Target**: Linux (32-bit ELF format)
- **Lines of Code**: ~320 with comprehensive comments
- **Features**:
  - Four basic arithmetic operations: +, -, *, /
  - Interactive CLI with user prompts
  - Input parsing for numbers and operations
  - Output formatting for results
  - Division by zero error handling
  - Support for negative numbers

### 2. **Makefile**
- Automated build process using NASM and ld
- Targets:
  - `make` - Build the executable
  - `make clean` - Remove build artifacts
  - `make run` - Build and run the calculator
  - `make help` - Display help
- Supports both NASM compilation and linking with proper 32-bit flags

### 3. **README.md**
- Comprehensive documentation
- Installation requirements for Ubuntu/Debian and Fedora/RHEL
- Usage examples with sample input/output
- Assembly code overview
- System calls explanation
- Known limitations and future enhancement ideas

### 4. **Version Control**
- Git repository initialized with initial commit
- .gitignore configured for build artifacts
- Successfully pushed to: **https://github.com/ericloow-afk/calculator**

## Technical Implementation

### Syscalls Used
- **syscall 1**: exit - Terminate program
- **syscall 3**: read - Read from stdin
- **syscall 4**: write - Write to stdout

### Key Functions
1. **read_number**: Parses ASCII input into signed 32-bit integers
2. **read_operation**: Extracts operation character from input
3. **print_number**: Converts integers back to ASCII and outputs them
4. **Arithmetic handlers**: Separate code paths for add, subtract, multiply, divide

### Error Handling
- Division by zero detection and error message
- Input validation during number parsing
- Graceful program termination

## Platform Requirements
- Linux OS with 32-bit support (or WSL)
- NASM assembler
- GNU linker (ld)
- 32-bit C library (libc32)

## Testing
The calculator accepts:
- Signed integers (positive and negative)
- Operations: +, -, *, /
- Handles division by zero with error message

Example:
```
$ ./calculator
Enter first number: 15
Enter operation (+, -, *, /): *
Enter second number: 3
Result: 45
```

## GitHub Repository
- **Repository**: ericloow-afk/calculator
- **URL**: https://github.com/ericloow-afk/calculator
- **Initial Commit**: e76ddca - "Initial commit: x86-32 assembly calculator with CLI"
- **Files**: calculator.asm, Makefile, README.md, .gitignore

## Future Enhancements
- Support for additional operations (modulo, bitwise)
- Floating-point arithmetic
- Expression evaluation
- 64-bit version
- More robust input validation

---
**Status**: ✅ Complete and pushed to GitHub
