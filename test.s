.global _start
.align 4

// Macro for printing strings so I don't have to do the ardp stuff manually
.macro print, _memSpot
    adrp x0, \_memSpot@page         ; Put the momory spot's page into x0
    add x0, x0, \_memSpot@pageoff   ; Put memSpots page offset into x0
    bl _printf                      ; Call printf
.endm

// Runs the input code and then loads it into a register of choice
.macro saveInput, _reg
    bl input            ; Call input
    ldr \_reg, [x19]    ; Load into the register of choice
.endm

// Gets the input of a number and loads it into x19
input:

    // Store the number pointer in x19
    adrp x19, num@page
    add x19, x19, num@pageoff

    // Copy the pointer from x19 into x1
    mov x1, x19

    // Backup the link-register so we can get back to the right spot
    stp x29, x30, [SP, #-16]!

    // Set the num format in x0
    adrp x0, numFormat@page
    add x0, x0, numFormat@pageoff

    // Execute scanf
    str x1, [sp, #-16]!     ; Save 16 bytes (register) in the stack for the pointer
    bl _scanf
    ldr x1, [sp], #16       ; Re-aligh the stack

    // Re-pop the link register so we can ret to the right function
    ldp x29, x30, [SP], #16

    // Return out
    ret


// Main func
_start:
 
    // Print the first querry
    print firstNumQuerry
    
    // Get the first number
    saveInput x20

    // Print the second querry
    print secondNumQuerry

    // Get the second number
    saveInput x21

    // Ask what opperation should be done
    print opperationQuerry

    // Get the choice of what to do
    saveInput w23

    // Settup params
    mov x0, x20         ; Mov x20 into x0 for param 1
    mov x1, x21         ; Mov x21 into x1 for param 2

    // Compare scanned value in x23 with imediate 2
    cmp w23, #2
    b.gt multValues     ; Multiply the values if w23 > 2
    b.eq subValues      ; Subtract values if w23 == 2
    b.lt addValues      ; Add the values if w23 < 2

    bl end // Safety end

// Add two values in x0 and x1 and stores it in x0
addValues:
    add x0, x0, x1
    bl end

// Subtract two values in x0 and x1 and store it in x0
subValues:
    sub x0, x0, x1
    bl end

// Multiply two values in x0 and x1 and stores it in x0
multValues: 
    mul x0, x0, x1
    bl end


end:
    mov x16, #1
    svc 0

.data
firstNumQuerry: .asciz "First Number: \n"
secondNumQuerry: .asciz "Second Number: \n"

opperationQuerry: .asciz "What opperation should be done?\nAdd: 1\nSubtract: 2\nMultiply: 3\n\nYour input:\n"

num: .word 32
numFormat: .asciz "%d"

middleNum: .word 16

numDebug: .asciz "Formated num: %d\n\n"
