.global _start
.align 4

.macro print, _memSpot
    adrp x0, \_memSpot@page
    add x0, x0, \_memSpot@pageoff
    bl _printf
.endm

.macro saveInput, _reg
    bl input
    ldr \_reg, [x19]
.endm

_start:
  
    // Print the first querry
    print firstNumQuerry
    
    // Get the first number
    saveInput x20

    // Print the second querry
    print secondNumQuerry

    // Get the second number
    saveInput x21

    // Add the two
    add x0, x20, x21

end:
    mov x16, #1
    svc 0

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
    str x1, [sp, #-16]! ; Save 16 bytes (register) in the stack for the pointer
    bl _scanf
    ldr x1, [sp], #16 ; Re-aligh the stack

    // Re-pop the link register so we can ret to the right function
    ldp x29, x30, [SP], #16

    // Return out
    ret

.data
firstNumQuerry: .asciz "First Number: \n"
secondNumQuerry: .asciz "Second Number: \n"
num: .word 32
numFormat: .asciz "%d"
