.syntax unified
.cpu cortex-a8
.thumb
.section .text.boot,"ax",%progbits
.global _start
.type _start, %function
.thumb_func
_start:
    cpsid if
    cps #0x13
    ldr sp, =__svc_stack_top
    cps #0x12
    ldr sp, =__irq_stack_top
    cps #0x17
    ldr sp, =__abt_stack_top
    cps #0x1b
    ldr sp, =__und_stack_top
    cps #0x1f
    ldr sp, =__sys_stack_top
    mrc p15, 0, r0, c1, c0, 0
    bic r0, r0, #(1 << 13)
    orr r0, r0, #(1 << 30)
    mcr p15, 0, r0, c1, c0, 0
    ldr r0, =minimal_vectors
    mcr p15, 0, r0, c12, c0, 0
    dsb
    isb
    mrc p15, 0, r0, c1, c0, 0
    ldr r1, =boot_sctlr_before
    str r0, [r1]
    dsb sy
    mrc p15, 2, r12, c0, c0, 0
    mrc p15, 1, r0, c0, c0, 1
    ubfx r1, r0, #24, #3
    mov r2, #0
cache_level:
    cmp r2, r1
    bhs caches_clean
    add r3, r2, r2, lsl #1
    mov r3, r0, lsr r3
    and r3, r3, #7
    cmp r3, #2
    blo next_cache_level
    cmp r3, #4
    bhi next_cache_level
    mov r3, r2, lsl #1
    mcr p15, 2, r3, c0, c0, 0
    isb
    mrc p15, 1, r3, c0, c0, 0
    and r4, r3, #7
    add r4, r4, #4
    ubfx r5, r3, #3, #10
    clz r6, r5
    ubfx r7, r3, #13, #15
cache_set:
    mov r8, r5
cache_way:
    mov r10, r2, lsl #1
    lsl.w r9, r8, r6
    orr.w r10, r10, r9
    lsl.w r9, r7, r4
    orr.w r10, r10, r9
    mcr p15, 0, r10, c7, c14, 2
    subs r8, r8, #1
    bpl cache_way
    subs r7, r7, #1
    bpl cache_set
    dsb sy
next_cache_level:
    add r2, r2, #1
    b cache_level
caches_clean:
    mcr p15, 2, r12, c0, c0, 0
    dsb sy
    isb
    mrc p15, 0, r0, c1, c0, 0
    bic r0, r0, #(1 << 0)
    bic r0, r0, #(1 << 2)
    bic r0, r0, #(1 << 11)
    bic r0, r0, #(1 << 12)
    mcr p15, 0, r0, c1, c0, 0
    isb
    mov r0, #0
    mcr p15, 0, r0, c8, c7, 0
    mcr p15, 0, r0, c7, c5, 0
    mcr p15, 0, r0, c7, c5, 6
    dsb sy
    isb
    ldr r0, =__bss_start__
    ldr r1, =__bss_end__
    mov r2, #0
1:
    cmp r0, r1
    it lo
    strlo r2, [r0], #4
    blo 1b
    bl main
2: b 2b
.ltorg
.section .vectors,"ax",%progbits
.balign 32
minimal_vectors:
    b.w unexpected_exception
    b.w undefined_exception
    b.w unexpected_exception
    b.w prefetch_abort
    b.w data_abort
    b.w unexpected_exception
    b.w unexpected_exception
    b.w unexpected_exception
.type data_abort, %function
.thumb_func
data_abort:
    cpsid if
    sub r1, lr, #8
    mrc p15, 0, r2, c5, c0, 0
    mrc p15, 0, r3, c6, c0, 0
    mov r0, #1
    b fault_report
.type prefetch_abort, %function
.thumb_func
prefetch_abort:
    cpsid if
    sub r1, lr, #4
    mrc p15, 0, r2, c5, c0, 1
    mov r3, #0
    mov r0, #2
    b fault_report
.type undefined_exception, %function
.thumb_func
undefined_exception:
    cpsid if
    sub r1, lr, #2
    mov r0, #3
    mov r2, #0
    mov r3, #0
    b fault_report
.type unexpected_exception, %function
.thumb_func
unexpected_exception:
    cpsid if
    mov r1, lr
    mov r0, #4
    mov r2, #0
    mov r3, #0
    b fault_report
.section .data.boot,"aw",%progbits
.balign 4
.global boot_sctlr_before
boot_sctlr_before:
    .word 0
.section .note.GNU-stack,"",%progbits
