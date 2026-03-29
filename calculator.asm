; ============================================================================
; x86-32 Assembly Calculator for Linux (NASM Syntax)
; ============================================================================
; A simple command-line calculator that performs basic arithmetic operations
; Supports: addition, subtraction, multiplication, division
; Includes division by zero protection
; ============================================================================

section .data
    ; Prompts and messages
    prompt1:        db "Enter first number: ", 0
    prompt2:        db "Enter operation (+, -, *, /): ", 0
    prompt3:        db "Enter second number: ", 0
    result_msg:     db "Result: ", 0
    error_div_zero: db "Error: Division by zero!", 0x0A, 0
    newline:        db 0x0A, 0
    
    ; Prompt lengths (for write syscall)
    prompt1_len:    equ $ - prompt1
    prompt2_len:    equ $ - prompt2
    prompt3_len:    equ $ - prompt3
    result_msg_len: equ $ - result_msg
    error_len:      equ $ - error_div_zero
    newline_len:    equ $ - newline

section .bss
    input_buffer:   resb 16     ; Buffer for user input (numbers and operation)
    num1:           resd 1      ; First number
    num2:           resd 1      ; Second number
    operation:      resb 1      ; Operation character
    result:         resd 1      ; Result of calculation
    digit_buffer:   resb 16     ; Buffer for printing numbers

section .text
    global _start

_start:
    ; ========================================
    ; Get first number from user
    ; ========================================
    
    ; Print "Enter first number: "
    mov eax, 4                  ; syscall: write
    mov ebx, 1                  ; file descriptor: stdout
    mov ecx, prompt1            ; message address
    mov edx, prompt1_len        ; message length
    int 0x80
    
    ; Read first number
    call read_number
    mov dword [num1], eax       ; Store first number
    
    ; ========================================
    ; Get operation from user
    ; ========================================
    
    ; Print "Enter operation (+, -, *, /): "
    mov eax, 4                  ; syscall: write
    mov ebx, 1                  ; file descriptor: stdout
    mov ecx, prompt2            ; message address
    mov edx, prompt2_len        ; message length
    int 0x80
    
    ; Read operation
    call read_operation
    mov byte [operation], al    ; Store operation character
    
    ; ========================================
    ; Get second number from user
    ; ========================================
    
    ; Print "Enter second number: "
    mov eax, 4                  ; syscall: write
    mov ebx, 1                  ; file descriptor: stdout
    mov ecx, prompt3            ; message address
    mov edx, prompt3_len        ; message length
    int 0x80
    
    ; Read second number
    call read_number
    mov dword [num2], eax       ; Store second number
    
    ; ========================================
    ; Perform calculation based on operation
    ; ========================================
    
    mov al, byte [operation]    ; Load operation into al
    mov ebx, dword [num1]       ; Load first number into ebx
    mov ecx, dword [num2]       ; Load second number into ecx
    
    ; Check which operation
    cmp al, '+'
    je .do_add
    cmp al, '-'
    je .do_subtract
    cmp al, '*'
    je .do_multiply
    cmp al, '/'
    je .do_divide
    
    ; If invalid operation, just exit
    jmp .exit
    
.do_add:
    ; result = num1 + num2
    mov eax, ebx
    add eax, ecx
    mov dword [result], eax
    jmp .print_result
    
.do_subtract:
    ; result = num1 - num2
    mov eax, ebx
    sub eax, ecx
    mov dword [result], eax
    jmp .print_result
    
.do_multiply:
    ; result = num1 * num2
    mov eax, ebx                ; eax = num1
    imul eax, ecx               ; eax = eax * num2
    mov dword [result], eax
    jmp .print_result
    
.do_divide:
    ; Check for division by zero
    cmp ecx, 0
    je .division_by_zero
    
    ; result = num1 / num2
    mov eax, ebx                ; eax = num1
    cdq                         ; Sign extend eax into edx:eax
    idiv ecx                    ; eax = edx:eax / ecx
    mov dword [result], eax
    jmp .print_result
    
.division_by_zero:
    ; Print error message
    mov eax, 4                  ; syscall: write
    mov ebx, 1                  ; file descriptor: stdout
    mov ecx, error_div_zero     ; message address
    mov edx, error_len          ; message length
    int 0x80
    jmp .exit
    
.print_result:
    ; Print "Result: "
    mov eax, 4                  ; syscall: write
    mov ebx, 1                  ; file descriptor: stdout
    mov ecx, result_msg         ; message address
    mov edx, result_msg_len     ; message length
    int 0x80
    
    ; Print the result (integer)
    mov eax, dword [result]     ; Load result into eax
    call print_number           ; Print the number
    
    ; Print newline
    mov eax, 4                  ; syscall: write
    mov ebx, 1                  ; file descriptor: stdout
    mov ecx, newline            ; message address
    mov edx, newline_len        ; message length
    int 0x80
    
.exit:
    ; Exit program
    mov eax, 1                  ; syscall: exit
    mov ebx, 0                  ; exit code: success
    int 0x80

; ============================================================================
; read_number: Read an integer from stdin and parse it
; Input:  none
; Output: eax = the parsed integer
; ============================================================================
read_number:
    push ebp
    mov ebp, esp
    
    ; Read input from stdin
    mov eax, 3                  ; syscall: read
    mov ebx, 0                  ; file descriptor: stdin
    mov ecx, input_buffer       ; buffer address
    mov edx, 16                 ; max bytes to read
    int 0x80
    
    ; Parse the number from ASCII
    xor eax, eax                ; eax = 0 (accumulator for number)
    mov ecx, 0                  ; ecx = index into buffer
    xor edx, edx                ; edx = 0 (negative flag)
    
.parse_loop:
    movzx ebx, byte [input_buffer + ecx]  ; Load character
    
    ; Check for newline (0x0A) or null terminator
    cmp bl, 0x0A
    je .parse_done
    cmp bl, 0
    je .parse_done
    
    ; Check for minus sign (negative number)
    cmp bl, '-'
    jne .check_digit
    
    mov edx, 1                  ; Set negative flag
    inc ecx
    jmp .parse_loop
    
.check_digit:
    ; Check if character is a digit (0x30-0x39)
    cmp bl, '0'
    jl .parse_done
    cmp bl, '9'
    jg .parse_done
    
    ; Convert ASCII digit to number and accumulate
    sub bl, '0'                 ; Convert ASCII to numeric value
    imul eax, eax, 10           ; eax = eax * 10
    movzx ebx, bl
    add eax, ebx                ; eax = eax + digit
    
    inc ecx                     ; Next character
    jmp .parse_loop
    
.parse_done:
    ; If negative flag is set, negate the result
    cmp edx, 0
    je .parse_exit
    neg eax
    
.parse_exit:
    mov esp, ebp
    pop ebp
    ret

; ============================================================================
; read_operation: Read an operation character from stdin
; Input:  none
; Output: al = the operation character
; ============================================================================
read_operation:
    push ebp
    mov ebp, esp
    
    ; Read input from stdin
    mov eax, 3                  ; syscall: read
    mov ebx, 0                  ; file descriptor: stdin
    mov ecx, input_buffer       ; buffer address
    mov edx, 16                 ; max bytes to read
    int 0x80
    
    ; Get the first non-whitespace character
    mov ecx, 0                  ; index
.find_op:
    movzx eax, byte [input_buffer + ecx]
    
    ; Skip whitespace
    cmp al, ' '
    je .skip_space
    cmp al, 0x09                ; Tab
    je .skip_space
    
    ; Found the operation character
    jmp .op_done
    
.skip_space:
    inc ecx
    jmp .find_op
    
.op_done:
    mov esp, ebp
    pop ebp
    ret

; ============================================================================
; print_number: Print a signed 32-bit integer to stdout
; Input:  eax = the number to print
; Output: none (uses digit_buffer)
; ============================================================================
print_number:
    push ebp
    mov ebp, esp
    sub esp, 4
    
    mov ecx, eax                ; Save number in ecx
    mov edx, 0                  ; edx = digit count
    mov ebx, 10                 ; divisor
    
    ; Check for negative
    cmp ecx, 0
    jge .num_positive
    
    ; Print minus sign
    mov eax, 4                  ; syscall: write
    mov ebx, 1                  ; stdout
    mov ecx, minus_sign
    mov edx, 1
    int 0x80
    
    ; Negate the number
    mov ecx, dword [ebp - 4]
    neg ecx
    mov dword [ebp - 4], ecx
    
.num_positive:
    mov eax, ecx                ; eax = number to convert
    mov ecx, 0                  ; ecx = digit counter
    mov ebx, 10                 ; divisor = 10
    
    ; Convert number to ASCII digits (in reverse)
.convert_digits:
    xor edx, edx                ; Clear edx for division
    div ebx                     ; eax = eax / 10, edx = remainder
    add dl, '0'                 ; Convert to ASCII
    mov byte [digit_buffer + ecx], dl
    inc ecx
    cmp eax, 0
    jne .convert_digits
    
    ; ecx now contains the number of digits
    ; Print digits in reverse order
    mov edx, ecx                ; edx = digit count
.print_loop:
    cmp edx, 0
    je .num_done
    
    dec edx                     ; Start from last digit
    mov eax, 4                  ; syscall: write
    mov ebx, 1                  ; stdout
    lea ecx, [digit_buffer + edx]
    mov edx, 1
    int 0x80
    
    jmp .print_loop
    
.num_done:
    mov esp, ebp
    pop ebp
    ret

section .data
    minus_sign: db "-", 0
