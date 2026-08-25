.global _start
.align 4

_start:
	ADRP x0, string@PAGE
	ADD x0, x0, string@PAGEOFF

    ADRP x1, pi@PAGE
    ADD x1, x1, pi@PAGEOFF
    ldr d1, [x1]

    STR d1, [sp, #-16]!

    BL _printf
    
    mov x16, #1
    svc #0x80

.data
pi: .float 3.141592
string: .ascii "Pi is %f.\n"
