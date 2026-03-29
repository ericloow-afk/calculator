# ============================================================================
# Makefile for x86-32 Assembly Calculator
# ============================================================================
# This Makefile builds the calculator executable from NASM assembly source
#
# Targets:
#   make          - Build the calculator
#   make clean    - Remove build artifacts
#   make run      - Build and run the calculator
# ============================================================================

# Compiler and tools
NASM = nasm
LD = ld
RM = rm -f

# Flags
NASM_FLAGS = -f elf32
LD_FLAGS = -m elf_i386

# Source files
SRC = calculator.asm
OBJ = calculator.o
OUT = calculator

# Default target
.PHONY: all
all: $(OUT)

# Link the object file into an executable
$(OUT): $(OBJ)
	$(LD) $(LD_FLAGS) -o $(OUT) $(OBJ)

# Assemble the source file into an object file
$(OBJ): $(SRC)
	$(NASM) $(NASM_FLAGS) -o $(OBJ) $(SRC)

# Clean up build artifacts
.PHONY: clean
clean:
	$(RM) $(OBJ) $(OUT)

# Build and run the calculator
.PHONY: run
run: $(OUT)
	./$(OUT)

# Help target
.PHONY: help
help:
	@echo "x86-32 Assembly Calculator Makefile"
	@echo ""
	@echo "Available targets:"
	@echo "  make          - Build the calculator executable"
	@echo "  make clean    - Remove build artifacts"
	@echo "  make run      - Build and run the calculator"
	@echo "  make help     - Display this help message"

.PHONY: info
info:
	@echo "Building 32-bit x86 Assembly Calculator"
	@echo "Architecture: i386"
	@echo "Format: ELF"
	@echo "Assembler: NASM"
	@echo "Linker: ld"
