	.cpu cortex-a8
	.arch armv7-a
	.fpu softvfp
	.arch_extension sec
	.eabi_attribute 20, 1	@ Tag_ABI_FP_denormal
	.eabi_attribute 21, 1	@ Tag_ABI_FP_exceptions
	.eabi_attribute 23, 3	@ Tag_ABI_FP_number_model
	.eabi_attribute 24, 1	@ Tag_ABI_align8_needed
	.eabi_attribute 25, 1	@ Tag_ABI_align8_preserved
	.eabi_attribute 26, 1	@ Tag_ABI_enum_size
	.eabi_attribute 30, 2	@ Tag_ABI_optimization_goals
	.eabi_attribute 34, 0	@ Tag_CPU_unaligned_access
	.eabi_attribute 18, 4	@ Tag_ABI_PCS_wchar_t
	.file	"runtime.c"
@ GNU C11 (15:13.2.rel1-2) version 13.2.1 20231009 (arm-none-eabi)
@	compiled by GNU C version 13.2.0, GMP version 6.3.0, MPFR version 4.2.1, MPC version 1.3.1, isl version isl-0.26-GMP

@ GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
@ options passed: -mcpu=cortex-a8 -mfloat-abi=soft -mno-unaligned-access -mthumb -march=armv7-a+sec -g -O2 -std=gnu11 -ffreestanding -fno-builtin -fno-tree-loop-distribute-patterns -fno-stack-protector -fno-pie -fcommon -ffunction-sections -fdata-sections -fno-unwind-tables -fno-asynchronous-unwind-tables
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 1 "runtime.c"
	.section	.text.memcpy,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	memcpy
	.syntax unified
	.thumb
	.thumb_func
	.type	memcpy, %function
memcpy:
.LVL0:
.LFB0:
	.loc 1 7 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.loc 1 8 5 view .LVU1
	.loc 1 8 29 view .LVU2
	.loc 1 9 5 view .LVU3
	.loc 1 9 12 discriminator 1 view .LVU4
	.loc 1 9 12 is_stmt 0 discriminator 1 view .LVU5
	cbz	r2, .L2	@ n,
	subs	r3, r0, #1	@ ivtmp.33, dst,
	add	r2, r2, r1	@ _15, src
.LVL1:
.L3:
	.loc 1 9 17 is_stmt 1 discriminator 2 view .LVU6
@ runtime.c:9:     while (n--) *d++ = *s++;
	.loc 1 9 24 is_stmt 0 discriminator 2 view .LVU7
	ldrb	ip, [r1], #1	@ zero_extendqisi2	@ _1, MEM[(const unsigned char *)s_11 + 4294967295B]
.LVL2:
@ runtime.c:9:     while (n--) *d++ = *s++;
	.loc 1 9 12 discriminator 1 view .LVU8
	cmp	r1, r2	@ src, _15
@ runtime.c:9:     while (n--) *d++ = *s++;
	.loc 1 9 22 discriminator 2 view .LVU9
	strb	ip, [r3, #1]!	@ _1, MEM[(unsigned char *)_14]
	.loc 1 9 12 is_stmt 1 discriminator 1 view .LVU10
	.loc 1 9 12 is_stmt 0 discriminator 1 view .LVU11
	bne	.L3		@,
.LVL3:
.L2:
	.loc 1 10 5 is_stmt 1 view .LVU12
@ runtime.c:11: }
	.loc 1 11 1 is_stmt 0 view .LVU13
	bx	lr	@
	.cfi_endproc
.LFE0:
	.size	memcpy, .-memcpy
	.section	.text.memmove,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	memmove
	.syntax unified
	.thumb
	.thumb_func
	.type	memmove, %function
memmove:
.LVL4:
.LFB1:
	.loc 1 13 1 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.loc 1 14 5 view .LVU15
	.loc 1 14 29 view .LVU16
	.loc 1 15 5 view .LVU17
@ runtime.c:15:     if (d < s) while (n--) *d++ = *s++;
	.loc 1 15 8 is_stmt 0 view .LVU18
	cmp	r0, r1	@ dst, src
	bcs	.L10		@,
	.loc 1 15 23 is_stmt 1 discriminator 2 view .LVU19
.LVL5:
	.loc 1 15 23 is_stmt 0 discriminator 2 view .LVU20
	cbz	r2, .L16	@ n,
	subs	r3, r0, #1	@ ivtmp.52, dst,
	add	r2, r2, r1	@ _33, src
.LVL6:
.L12:
	.loc 1 15 28 is_stmt 1 discriminator 3 view .LVU21
@ runtime.c:15:     if (d < s) while (n--) *d++ = *s++;
	.loc 1 15 35 is_stmt 0 discriminator 3 view .LVU22
	ldrb	ip, [r1], #1	@ zero_extendqisi2	@ _1, MEM[(const unsigned char *)s_23 + 4294967295B]
.LVL7:
@ runtime.c:15:     if (d < s) while (n--) *d++ = *s++;
	.loc 1 15 23 discriminator 2 view .LVU23
	cmp	r1, r2	@ src, _33
@ runtime.c:15:     if (d < s) while (n--) *d++ = *s++;
	.loc 1 15 33 discriminator 3 view .LVU24
	strb	ip, [r3, #1]!	@ _1, MEM[(unsigned char *)_34]
	.loc 1 15 23 is_stmt 1 discriminator 2 view .LVU25
	.loc 1 15 23 is_stmt 0 discriminator 2 view .LVU26
	bne	.L12		@,
	bx	lr	@
.LVL8:
.L10:
	.loc 1 16 12 is_stmt 1 view .LVU27
@ runtime.c:16:     else { d += n; s += n; while (n--) *--d = *--s; }
	.loc 1 16 14 is_stmt 0 view .LVU28
	add	ip, r0, r2	@ d, dst, n
.LVL9:
	.loc 1 16 20 is_stmt 1 view .LVU29
@ runtime.c:16:     else { d += n; s += n; while (n--) *--d = *--s; }
	.loc 1 16 22 is_stmt 0 view .LVU30
	adds	r3, r1, r2	@ s, src, n
.LVL10:
	.loc 1 16 28 is_stmt 1 view .LVU31
	.loc 1 16 35 discriminator 1 view .LVU32
	.loc 1 16 35 is_stmt 0 discriminator 1 view .LVU33
	cbz	r2, .L16	@ n,
	mov	r2, ip	@ ivtmp.65, d
.LVL11:
.L14:
	.loc 1 16 40 is_stmt 1 discriminator 3 view .LVU34
@ runtime.c:16:     else { d += n; s += n; while (n--) *--d = *--s; }
	.loc 1 16 47 is_stmt 0 discriminator 3 view .LVU35
	ldrb	ip, [r3, #-1]!	@ zero_extendqisi2	@ _2, MEM[(const unsigned char *)s_19]
.LVL12:
@ runtime.c:16:     else { d += n; s += n; while (n--) *--d = *--s; }
	.loc 1 16 35 discriminator 1 view .LVU36
	cmp	r1, r3	@ src, s
@ runtime.c:16:     else { d += n; s += n; while (n--) *--d = *--s; }
	.loc 1 16 45 discriminator 3 view .LVU37
	strb	ip, [r2, #-1]!	@ _2, MEM[(unsigned char *)_5]
	.loc 1 16 35 is_stmt 1 discriminator 1 view .LVU38
	.loc 1 16 35 is_stmt 0 discriminator 1 view .LVU39
	bne	.L14		@,
.LVL13:
.L16:
@ runtime.c:18: }
	.loc 1 18 1 view .LVU40
	bx	lr	@
	.cfi_endproc
.LFE1:
	.size	memmove, .-memmove
	.section	.text.memset,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	memset
	.syntax unified
	.thumb
	.thumb_func
	.type	memset, %function
memset:
.LVL14:
.LFB2:
	.loc 1 20 1 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.loc 1 21 5 view .LVU42
	.loc 1 22 5 view .LVU43
	.loc 1 22 12 discriminator 1 view .LVU44
	.loc 1 22 12 is_stmt 0 discriminator 1 view .LVU45
	cbz	r2, .L26	@ n,
@ runtime.c:22:     while (n--) *d++ = (unsigned char)value;
	.loc 1 22 24 discriminator 2 view .LVU46
	uxtb	r1, r1	@ _4, value
.LVL15:
	.loc 1 22 24 discriminator 2 view .LVU47
	add	r2, r2, r0	@ _1, dst
.LVL16:
@ runtime.c:21:     unsigned char *d = dst;
	.loc 1 21 20 view .LVU48
	mov	r3, r0	@ d, dst
.LVL17:
.L23:
	.loc 1 22 17 is_stmt 1 discriminator 2 view .LVU49
@ runtime.c:22:     while (n--) *d++ = (unsigned char)value;
	.loc 1 22 22 is_stmt 0 discriminator 2 view .LVU50
	strb	r1, [r3], #1	@ _4, MEM[(unsigned char *)d_9 + 4294967295B]
.LVL18:
	.loc 1 22 12 is_stmt 1 discriminator 1 view .LVU51
	.loc 1 22 12 is_stmt 0 discriminator 1 view .LVU52
	cmp	r2, r3	@ _1, d
	bne	.L23		@,
.LVL19:
.L26:
@ runtime.c:24: }
	.loc 1 24 1 view .LVU53
	bx	lr	@
	.cfi_endproc
.LFE2:
	.size	memset, .-memset
	.section	.text.memcmp,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	memcmp
	.syntax unified
	.thumb
	.thumb_func
	.type	memcmp, %function
memcmp:
.LVL20:
.LFB3:
	.loc 1 26 1 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
@ runtime.c:28:     while (n--) { if (*x != *y) return (int)*x - (int)*y; ++x; ++y; }
	.loc 1 28 13 is_stmt 0 discriminator 3 view .LVU55
	add	ip, r2, #-1	@ n, n,
	.loc 1 27 5 is_stmt 1 view .LVU56
.LVL21:
	.loc 1 28 5 view .LVU57
	.loc 1 28 12 discriminator 3 view .LVU58
	.loc 1 28 12 is_stmt 0 discriminator 3 view .LVU59
	cbz	r2, .L33	@ n,
	subs	r3, r0, #1	@ ivtmp.94, a,
	subs	r1, r1, #1	@ ivtmp.96, b,
.LVL22:
	.loc 1 28 12 discriminator 3 view .LVU60
	add	ip, ip, r0	@ _32, a
.LVL23:
	.loc 1 28 12 discriminator 3 view .LVU61
	b	.L30		@
.LVL24:
.L29:
	.loc 1 28 12 discriminator 3 view .LVU62
	cmp	r3, ip	@ ivtmp.94, _32
	beq	.L33		@,
.LVL25:
.L30:
	.loc 1 28 19 is_stmt 1 discriminator 4 view .LVU63
	.loc 1 28 59 discriminator 2 view .LVU64
@ runtime.c:28:     while (n--) { if (*x != *y) return (int)*x - (int)*y; ++x; ++y; }
	.loc 1 28 23 is_stmt 0 discriminator 4 view .LVU65
	ldrb	r0, [r3, #1]!	@ zero_extendqisi2	@ _1, MEM[(const unsigned char *)_28]
.LVL26:
	.loc 1 28 64 is_stmt 1 discriminator 2 view .LVU66
	.loc 1 28 12 discriminator 3 view .LVU67
@ runtime.c:28:     while (n--) { if (*x != *y) return (int)*x - (int)*y; ++x; ++y; }
	.loc 1 28 29 is_stmt 0 discriminator 4 view .LVU68
	ldrb	r2, [r1, #1]!	@ zero_extendqisi2	@ _2, MEM[(const unsigned char *)_29]
@ runtime.c:28:     while (n--) { if (*x != *y) return (int)*x - (int)*y; ++x; ++y; }
	.loc 1 28 22 discriminator 4 view .LVU69
	cmp	r0, r2	@ _1, _2
	beq	.L29		@,
	.loc 1 28 33 is_stmt 1 discriminator 1 view .LVU70
@ runtime.c:28:     while (n--) { if (*x != *y) return (int)*x - (int)*y; ++x; ++y; }
	.loc 1 28 48 is_stmt 0 discriminator 1 view .LVU71
	subs	r0, r0, r2	@ <retval>, _1, _2
@ runtime.c:28:     while (n--) { if (*x != *y) return (int)*x - (int)*y; ++x; ++y; }
	.loc 1 28 48 view .LVU72
	bx	lr	@
.LVL27:
.L33:
@ runtime.c:29:     return 0;
	.loc 1 29 12 view .LVU73
	movs	r0, #0	@ <retval>,
	bx	lr	@
	.cfi_endproc
.LFE3:
	.size	memcmp, .-memcmp
	.section	.text.strlen,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	strlen
	.syntax unified
	.thumb
	.thumb_func
	.type	strlen, %function
strlen:
.LVL28:
.LFB4:
	.loc 1 32 1 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.loc 1 33 5 view .LVU75
	.loc 1 34 5 view .LVU76
	.loc 1 34 12 discriminator 1 view .LVU77
	ldrb	r3, [r0]	@ zero_extendqisi2	@ *s_4(D), *s_4(D)
	cbz	r3, .L37	@ *s_4(D),
@ runtime.c:33:     const char *p = s;
	.loc 1 33 17 is_stmt 0 view .LVU78
	mov	r3, r0	@ p, s
.LVL29:
.L36:
	.loc 1 34 16 is_stmt 1 discriminator 2 view .LVU79
	.loc 1 34 12 discriminator 1 view .LVU80
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2	@ MEM[(const char *)p_8], MEM[(const char *)p_8]
.LVL30:
	.loc 1 34 12 is_stmt 0 discriminator 1 view .LVU81
	cmp	r2, #0	@ MEM[(const char *)p_8]
	bne	.L36	@
@ runtime.c:35:     return (size_t)(p - s);
	.loc 1 35 23 view .LVU82
	subs	r0, r3, r0	@ <retval>, p, s
.LVL31:
	.loc 1 35 23 view .LVU83
	bx	lr	@
.LVL32:
.L37:
@ runtime.c:34:     while (*p) ++p;
	.loc 1 34 12 discriminator 1 view .LVU84
	mov	r0, r3	@ <retval>, *s_4(D)
.LVL33:
	.loc 1 35 5 is_stmt 1 view .LVU85
@ runtime.c:36: }
	.loc 1 36 1 is_stmt 0 view .LVU86
	bx	lr	@
	.cfi_endproc
.LFE4:
	.size	strlen, .-strlen
	.section	.rodata.ConsolePrintf.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"-\000"
	.align	2
.LC1:
	.ascii	"%\000"
	.align	2
.LC2:
	.ascii	"?\000"
	.section	.text.ConsolePrintf,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	ConsolePrintf
	.syntax unified
	.thumb
	.thumb_func
	.type	ConsolePrintf, %function
ConsolePrintf:
.LVL34:
.LFB6:
	.loc 1 46 1 is_stmt 1 view -0
	.cfi_startproc
	@ args = 4, pretend = 16, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 1
	.loc 1 47 5 view .LVU88
	.loc 1 48 4 view .LVU89
@ runtime.c:46: {
	.loc 1 46 1 is_stmt 0 view .LVU90
	push	{r0, r1, r2, r3}	@
	.cfi_def_cfa_offset 16
	.cfi_offset 0, -16
	.cfi_offset 1, -12
	.cfi_offset 2, -8
	.cfi_offset 3, -4
	push	{r4, r5, r6, r7, lr}	@
	.cfi_def_cfa_offset 36
	.cfi_offset 4, -36
	.cfi_offset 5, -32
	.cfi_offset 6, -28
	.cfi_offset 7, -24
	.cfi_offset 14, -20
	sub	sp, sp, #28	@,,
	.cfi_def_cfa_offset 64
@ runtime.c:46: {
	.loc 1 46 1 view .LVU91
	add	r2, sp, #48	@ tmp160,,
	ldr	r4, [r2], #4	@ fmt, fmt
@ runtime.c:49:     while (*fmt) {
	.loc 1 49 12 view .LVU92
	ldrb	r3, [r4]	@ zero_extendqisi2	@ _12, *fmt_19(D)
@ runtime.c:48:     va_start(ap, fmt);
	.loc 1 48 4 view .LVU93
	str	r2, [sp, #8]	@ tmp160, MEM[(struct  *)&ap].__ap
	.loc 1 49 5 is_stmt 1 view .LVU94
.LVL35:
	.loc 1 49 12 view .LVU95
	cbz	r3, .L39	@ _12,
.LBB10:
@ runtime.c:50:         char one[2] = {0, 0};
	.loc 1 50 14 is_stmt 0 view .LVU96
	movs	r5, #0	@ tmp162,
.L59:
	.loc 1 50 9 is_stmt 1 view .LVU97
@ runtime.c:51:         if (*fmt != '%') { one[0] = *fmt++; serial_puts(one); continue; }
	.loc 1 51 12 is_stmt 0 view .LVU98
	cmp	r3, #37	@ _12,
@ runtime.c:50:         char one[2] = {0, 0};
	.loc 1 50 14 view .LVU99
	strh	r5, [sp, #4]	@ movhi	@ tmp162, one
	.loc 1 51 9 is_stmt 1 view .LVU100
@ runtime.c:51:         if (*fmt != '%') { one[0] = *fmt++; serial_puts(one); continue; }
	.loc 1 51 12 is_stmt 0 view .LVU101
	bne	.L74		@,
	.loc 1 52 9 is_stmt 1 view .LVU102
.LVL36:
	.loc 1 53 9 view .LVU103
@ runtime.c:53:         switch (*fmt) {
	.loc 1 53 17 is_stmt 0 view .LVU104
	ldrb	r3, [r4, #1]	@ zero_extendqisi2	@ _2, MEM[(char *)fmt_35 + 1B]
@ runtime.c:53:         switch (*fmt) {
	.loc 1 53 9 view .LVU105
	cmp	r3, #120	@ _2,
	bhi	.L43		@,
	cmp	r3, #87	@ _2,
	bls	.L75		@,
	subs	r3, r3, #88	@ tmp169, _2,
	cmp	r3, #32	@ tmp169,
	bhi	.L43		@
	tbb	[pc, r3]	@ tmp169
.L48:
	.byte	(.L47-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L52-.L48)/2
	.byte	(.L51-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L50-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L49-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L43-.L48)/2
	.byte	(.L47-.L48)/2
	.p2align 1
.L43:
	.loc 1 66 18 is_stmt 1 view .LVU106
	movw	r0, #:lower16:.LC2	@,
	movt	r0, #:upper16:.LC2	@,
	bl	serial_puts		@
.LVL37:
	.loc 1 66 36 discriminator 1 view .LVU107
.L53:
	.loc 1 68 9 view .LVU108
	adds	r4, r4, #2	@ fmt, fmt,
.LVL38:
.L42:
	.loc 1 68 9 is_stmt 0 view .LVU109
.LBE10:
	.loc 1 49 12 is_stmt 1 view .LVU110
	ldrb	r3, [r4]	@ zero_extendqisi2	@ _12, *fmt_3
	cmp	r3, #0	@ _12
	bne	.L59	@
.LVL39:
.L39:
@ runtime.c:71: }
	.loc 1 71 1 is_stmt 0 view .LVU111
	add	sp, sp, #28	@,,
	.cfi_remember_state
	.cfi_def_cfa_offset 36
	@ sp needed	@
	pop	{r4, r5, r6, r7, lr}	@
	.cfi_restore 14
	.cfi_restore 7
	.cfi_restore 6
	.cfi_restore 5
	.cfi_restore 4
	.cfi_def_cfa_offset 16
	add	sp, sp, #16	@,,
	.cfi_restore 3
	.cfi_restore 2
	.cfi_restore 1
	.cfi_restore 0
	.cfi_def_cfa_offset 0
	bx	lr	@
.LVL40:
.L47:
	.cfi_restore_state
.LBB26:
	.loc 1 62 29 is_stmt 1 view .LVU112
@ runtime.c:62:         case 'x': case 'X': serial_hex(va_arg(ap, unsigned int)); break;
	.loc 1 62 39 is_stmt 0 view .LVU113
	ldr	r3, [sp, #8]	@ D.4171, ap.__ap
	adds	r2, r3, #4	@ D.4172, D.4171,
	str	r2, [sp, #8]	@ D.4172, ap.__ap
@ runtime.c:62:         case 'x': case 'X': serial_hex(va_arg(ap, unsigned int)); break;
	.loc 1 62 29 discriminator 1 view .LVU114
	ldr	r0, [r3]	@, MEM[(unsigned int *)_96]
	bl	serial_hex		@
.LVL41:
	.loc 1 62 66 is_stmt 1 discriminator 2 view .LVU115
@ runtime.c:62:         case 'x': case 'X': serial_hex(va_arg(ap, unsigned int)); break;
	.loc 1 62 66 is_stmt 0 view .LVU116
	b	.L53		@
.L51:
.LBB11:
	.loc 1 57 13 is_stmt 1 view .LVU117
@ runtime.c:57:             int value = va_arg(ap, int);
	.loc 1 57 17 is_stmt 0 view .LVU118
	ldr	r3, [sp, #8]	@ D.4169, ap.__ap
	adds	r2, r3, #4	@ D.4170, D.4169,
	str	r2, [sp, #8]	@ D.4170, ap.__ap
	ldr	r6, [r3]	@ value, MEM[(int *)_93]
	.loc 1 58 13 is_stmt 1 view .LVU119
@ runtime.c:58:             if (value < 0) { serial_puts("-"); decimal(0U - (uint32_t)value); }
	.loc 1 58 16 is_stmt 0 view .LVU120
	cmp	r6, #0	@ value,
	blt	.L76		@,
	.loc 1 59 18 is_stmt 1 view .LVU121
	mov	r3, r6	@ number, value
.LVL42:
.LBB12:
.LBI12:
	.loc 1 37 13 view .LVU122
.LBB13:
	.loc 1 39 5 view .LVU123
	.loc 1 39 19 view .LVU124
	.loc 1 40 5 view .LVU125
@ runtime.c:39:     char buf[11]; unsigned int i = 10;
	.loc 1 39 32 is_stmt 0 view .LVU126
	movs	r0, #10	@ i,
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 41 discriminator 1 view .LVU127
	movw	r7, #52429	@ tmp214,
	add	r6, sp, #22	@ ivtmp.127,,
	movt	r7, 52428	@ tmp214,
	mov	lr, r0	@ tmp216, i
@ runtime.c:40:     buf[i] = 0;
	.loc 1 40 12 view .LVU128
	movs	r2, #0	@ tmp209,
	strb	r2, [sp, #22]	@ tmp209, MEM[(char[11] *)_115][10]
.LVL43:
.L57:
	.loc 1 41 5 is_stmt 1 discriminator 1 view .LVU129
	.loc 1 41 10 discriminator 1 view .LVU130
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 41 is_stmt 0 discriminator 1 view .LVU131
	umull	r1, r2, r7, r3	@ tmp251, tmp213, tmp214, number
	mov	ip, r3	@ number, number
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 73 discriminator 1 view .LVU132
	cmp	ip, #9	@ number,
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 19 discriminator 1 view .LVU133
	add	r0, r0, #-1	@ i, i,
.LVL44:
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 41 discriminator 1 view .LVU134
	lsr	r2, r2, #3	@ tmp212, tmp213,
	mls	r1, lr, r2, r3	@ tmp217, tmp216, tmp212, number
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 56 discriminator 1 view .LVU135
	mov	r3, r2	@ number, tmp212
.LVL45:
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 21 discriminator 1 view .LVU136
	add	r2, r1, #48	@ tmp227, tmp217,
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 19 discriminator 1 view .LVU137
	strb	r2, [r6, #-1]!	@ tmp227, MEM[(char *)_64]
	.loc 1 41 49 is_stmt 1 discriminator 1 view .LVU138
.LVL46:
	.loc 1 41 73 discriminator 1 view .LVU139
	bhi	.L57		@,
	.loc 1 42 5 view .LVU140
	add	r3, sp, #12	@ tmp256,,
.LVL47:
	.loc 1 42 5 is_stmt 0 view .LVU141
	add	r0, r0, r3	@, tmp256
.LVL48:
	.loc 1 42 5 view .LVU142
	bl	serial_puts		@
.LVL49:
@ runtime.c:43: }
	.loc 1 43 1 view .LVU143
	b	.L53		@
.L52:
	.loc 1 43 1 view .LVU144
.LBE13:
.LBE12:
.LBE11:
	.loc 1 63 19 is_stmt 1 view .LVU145
@ runtime.c:63:         case 'c': one[0] = (char)va_arg(ap, int); serial_puts(one); break;
	.loc 1 63 33 is_stmt 0 view .LVU146
	ldr	r3, [sp, #8]	@ D.4173, ap.__ap
@ runtime.c:63:         case 'c': one[0] = (char)va_arg(ap, int); serial_puts(one); break;
	.loc 1 63 50 discriminator 1 view .LVU147
	add	r0, sp, #4	@,,
@ runtime.c:63:         case 'c': one[0] = (char)va_arg(ap, int); serial_puts(one); break;
	.loc 1 63 33 view .LVU148
	adds	r2, r3, #4	@ D.4174, D.4173,
	str	r2, [sp, #8]	@ D.4174, ap.__ap
@ runtime.c:63:         case 'c': one[0] = (char)va_arg(ap, int); serial_puts(one); break;
	.loc 1 63 28 discriminator 1 view .LVU149
	ldr	r3, [r3]	@ MEM[(int *)_99], MEM[(int *)_99]
	strb	r3, [sp, #4]	@ MEM[(int *)_99], one[0]
	.loc 1 63 50 is_stmt 1 discriminator 1 view .LVU150
	bl	serial_puts		@
.LVL50:
	.loc 1 63 68 discriminator 2 view .LVU151
@ runtime.c:63:         case 'c': one[0] = (char)va_arg(ap, int); serial_puts(one); break;
	.loc 1 63 68 is_stmt 0 view .LVU152
	b	.L53		@
.L49:
	.loc 1 55 19 is_stmt 1 view .LVU153
@ runtime.c:55:         case 'u': decimal(va_arg(ap, unsigned int)); break;
	.loc 1 55 26 is_stmt 0 view .LVU154
	ldr	r3, [sp, #8]	@ D.4167, ap.__ap
.LBB20:
.LBB21:
@ runtime.c:39:     char buf[11]; unsigned int i = 10;
	.loc 1 39 32 view .LVU155
	movs	r0, #10	@ i,
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 41 discriminator 1 view .LVU156
	movw	lr, #52429	@ tmp178,
	add	r6, sp, #22	@ ivtmp.135,,
	movt	lr, 52428	@ tmp178,
	mov	r7, r0	@ tmp180, i
.LBE21:
.LBE20:
@ runtime.c:55:         case 'u': decimal(va_arg(ap, unsigned int)); break;
	.loc 1 55 26 view .LVU157
	adds	r2, r3, #4	@ D.4168, D.4167,
	str	r2, [sp, #8]	@ D.4168, ap.__ap
	ldr	r2, [r3]	@ number, MEM[(unsigned int *)_91]
.LBB23:
.LBI20:
	.loc 1 37 13 is_stmt 1 view .LVU158
.LBB22:
	.loc 1 39 5 view .LVU159
	.loc 1 39 19 view .LVU160
.LVL51:
	.loc 1 40 5 view .LVU161
@ runtime.c:40:     buf[i] = 0;
	.loc 1 40 12 is_stmt 0 view .LVU162
	movs	r3, #0	@ tmp173,
	strb	r3, [sp, #22]	@ tmp173, MEM[(char[11] *)_115][10]
.LVL52:
.L54:
	.loc 1 41 5 is_stmt 1 discriminator 1 view .LVU163
	.loc 1 41 10 discriminator 1 view .LVU164
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 41 is_stmt 0 discriminator 1 view .LVU165
	umull	r1, r3, lr, r2	@ tmp249, tmp177, tmp178, number
	mov	ip, r2	@ number, number
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 73 discriminator 1 view .LVU166
	cmp	ip, #9	@ number,
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 19 discriminator 1 view .LVU167
	add	r0, r0, #-1	@ i, i,
.LVL53:
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 41 discriminator 1 view .LVU168
	lsr	r3, r3, #3	@ tmp176, tmp177,
	mls	r1, r7, r3, r2	@ tmp181, tmp180, tmp176, number
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 56 discriminator 1 view .LVU169
	mov	r2, r3	@ number, tmp176
.LVL54:
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 21 discriminator 1 view .LVU170
	add	r3, r1, #48	@ tmp183, tmp181,
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 19 discriminator 1 view .LVU171
	strb	r3, [r6, #-1]!	@ tmp183, MEM[(char *)_116]
	.loc 1 41 49 is_stmt 1 discriminator 1 view .LVU172
.LVL55:
	.loc 1 41 73 discriminator 1 view .LVU173
	bhi	.L54		@,
.LBE22:
.LBE23:
.LBB24:
.LBB16:
.LBB14:
	.loc 1 42 5 view .LVU174
	add	r3, sp, #12	@ tmp256,,
	add	r0, r0, r3	@, tmp256
.LVL56:
	.loc 1 42 5 is_stmt 0 view .LVU175
	bl	serial_puts		@
.LVL57:
	.loc 1 42 5 view .LVU176
	b	.L53		@
.LVL58:
.L50:
	.loc 1 42 5 view .LVU177
.LBE14:
.LBE16:
.LBE24:
	.loc 1 54 19 is_stmt 1 view .LVU178
	ldr	r3, [sp, #8]	@ D.4165, ap.__ap
	adds	r2, r3, #4	@ D.4166, D.4165,
	str	r2, [sp, #8]	@ D.4166, ap.__ap
@ runtime.c:54:         case 's': serial_puts(va_arg(ap, const char *)); break;
	.loc 1 54 19 is_stmt 0 discriminator 1 view .LVU179
	ldr	r0, [r3]	@, MEM[(const char * *)_55]
	bl	serial_puts		@
.LVL59:
	.loc 1 54 57 is_stmt 1 discriminator 2 view .LVU180
@ runtime.c:54:         case 's': serial_puts(va_arg(ap, const char *)); break;
	.loc 1 54 57 is_stmt 0 view .LVU181
	b	.L53		@
.LVL60:
.L74:
	.loc 1 51 28 is_stmt 1 discriminator 1 view .LVU182
@ runtime.c:51:         if (*fmt != '%') { one[0] = *fmt++; serial_puts(one); continue; }
	.loc 1 51 45 is_stmt 0 discriminator 1 view .LVU183
	add	r0, sp, #4	@ tmp253,,
@ runtime.c:51:         if (*fmt != '%') { one[0] = *fmt++; serial_puts(one); continue; }
	.loc 1 51 41 discriminator 1 view .LVU184
	adds	r4, r4, #1	@ fmt, fmt,
.LVL61:
@ runtime.c:51:         if (*fmt != '%') { one[0] = *fmt++; serial_puts(one); continue; }
	.loc 1 51 35 discriminator 1 view .LVU185
	strb	r3, [sp, #4]	@ _12, one[0]
	.loc 1 51 45 is_stmt 1 discriminator 1 view .LVU186
	bl	serial_puts		@
.LVL62:
	.loc 1 51 63 discriminator 1 view .LVU187
	b	.L42		@
.LVL63:
.L75:
@ runtime.c:53:         switch (*fmt) {
	.loc 1 53 9 is_stmt 0 view .LVU188
	cmp	r3, #0	@ _2
	beq	.L39	@
	cmp	r3, #37	@ _2,
	bne	.L43		@,
	.loc 1 64 19 is_stmt 1 view .LVU189
	movw	r0, #:lower16:.LC1	@,
	movt	r0, #:upper16:.LC1	@,
	bl	serial_puts		@
.LVL64:
	.loc 1 64 37 discriminator 1 view .LVU190
@ runtime.c:64:         case '%': serial_puts("%"); break;
	.loc 1 64 37 is_stmt 0 view .LVU191
	b	.L53		@
.L76:
.LBB25:
	.loc 1 58 30 is_stmt 1 discriminator 1 view .LVU192
	movw	r0, #:lower16:.LC0	@,
	movt	r0, #:upper16:.LC0	@,
	bl	serial_puts		@
.LVL65:
	.loc 1 58 48 discriminator 1 view .LVU193
	rsbs	r3, r6, #0	@ number, value
.LVL66:
.LBB17:
.LBI17:
	.loc 1 37 13 view .LVU194
.LBB18:
	.loc 1 39 5 view .LVU195
	.loc 1 39 19 view .LVU196
	.loc 1 40 5 view .LVU197
@ runtime.c:39:     char buf[11]; unsigned int i = 10;
	.loc 1 39 32 is_stmt 0 view .LVU198
	movs	r0, #10	@ i,
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 41 discriminator 1 view .LVU199
	movw	ip, #52429	@ tmp197,
	add	r6, sp, #22	@ ivtmp.119,,
	movt	ip, 52428	@ tmp197,
	mov	lr, r0	@ tmp199, i
@ runtime.c:40:     buf[i] = 0;
	.loc 1 40 12 view .LVU200
	movs	r2, #0	@ tmp192,
	strb	r2, [sp, #22]	@ tmp192, MEM[(char[11] *)_115][10]
.LVL67:
.L56:
	.loc 1 41 5 is_stmt 1 discriminator 1 view .LVU201
	.loc 1 41 10 discriminator 1 view .LVU202
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 41 is_stmt 0 discriminator 1 view .LVU203
	umull	r1, r2, ip, r3	@ tmp250, tmp196, tmp197, number
	mov	r7, r3	@ number, number
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 73 discriminator 1 view .LVU204
	cmp	r7, #9	@ number,
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 19 discriminator 1 view .LVU205
	add	r0, r0, #-1	@ i, i,
.LVL68:
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 41 discriminator 1 view .LVU206
	lsr	r2, r2, #3	@ tmp195, tmp196,
	mls	r1, lr, r2, r3	@ tmp200, tmp199, tmp195, number
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 56 discriminator 1 view .LVU207
	mov	r3, r2	@ number, tmp195
.LVL69:
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 21 discriminator 1 view .LVU208
	add	r2, r1, #48	@ tmp202, tmp200,
@ runtime.c:41:     do { buf[--i] = (char)('0' + number % 10U); number /= 10U; } while (number);
	.loc 1 41 19 discriminator 1 view .LVU209
	strb	r2, [r6, #-1]!	@ tmp202, MEM[(char *)_105]
	.loc 1 41 49 is_stmt 1 discriminator 1 view .LVU210
.LVL70:
	.loc 1 41 73 discriminator 1 view .LVU211
	bhi	.L56		@,
.LBE18:
.LBE17:
.LBB19:
.LBB15:
	.loc 1 42 5 view .LVU212
	add	r3, sp, #12	@ tmp256,,
.LVL71:
	.loc 1 42 5 is_stmt 0 view .LVU213
	add	r0, r0, r3	@, tmp256
.LVL72:
	.loc 1 42 5 view .LVU214
	bl	serial_puts		@
.LVL73:
	.loc 1 42 5 view .LVU215
	b	.L53		@
.LBE15:
.LBE19:
.LBE25:
.LBE26:
	.cfi_endproc
.LFE6:
	.size	ConsolePrintf, .-ConsolePrintf
	.text
.Letext0:
	.file 2 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stddef.h"
	.file 3 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdint.h"
	.file 4 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdarg.h"
	.file 5 "platform.h"
	.file 6 "<built-in>"
	.section	.debug_info,"",%progbits
.Ldebug_info0:
	.4byte	0x4dd
	.2byte	0x5
	.byte	0x1
	.byte	0x4
	.4byte	.Ldebug_abbrev0
	.uleb128 0x18
	.4byte	.LASF24
	.byte	0x1d
	.4byte	.LASF25
	.4byte	.LASF26
	.4byte	.LLRL29
	.4byte	0
	.4byte	.Ldebug_line0
	.uleb128 0x1
	.byte	0x8
	.byte	0x7
	.4byte	.LASF0
	.uleb128 0x1
	.byte	0x4
	.byte	0x7
	.4byte	.LASF1
	.uleb128 0x19
	.byte	0x4
	.byte	0x5
	.ascii	"int\000"
	.uleb128 0x7
	.4byte	.LASF9
	.byte	0x2
	.byte	0xd6
	.byte	0x16
	.4byte	0x2d
	.uleb128 0x1
	.byte	0x8
	.byte	0x5
	.4byte	.LASF2
	.uleb128 0x1
	.byte	0x8
	.byte	0x4
	.4byte	.LASF3
	.uleb128 0x1
	.byte	0x1
	.byte	0x6
	.4byte	.LASF4
	.uleb128 0x1
	.byte	0x2
	.byte	0x5
	.4byte	.LASF5
	.uleb128 0x1
	.byte	0x4
	.byte	0x5
	.4byte	.LASF6
	.uleb128 0x1
	.byte	0x1
	.byte	0x8
	.4byte	.LASF7
	.uleb128 0xf
	.4byte	0x6a
	.uleb128 0x1
	.byte	0x2
	.byte	0x7
	.4byte	.LASF8
	.uleb128 0x7
	.4byte	.LASF10
	.byte	0x3
	.byte	0x34
	.byte	0x1b
	.4byte	0x89
	.uleb128 0x1
	.byte	0x4
	.byte	0x7
	.4byte	.LASF11
	.uleb128 0x7
	.4byte	.LASF12
	.byte	0x4
	.byte	0x28
	.byte	0x1b
	.4byte	0x9c
	.uleb128 0x1a
	.4byte	.LASF27
	.byte	0x4
	.byte	0x6
	.byte	0
	.4byte	0xb3
	.uleb128 0x1b
	.4byte	.LASF28
	.4byte	0xb3
	.byte	0
	.byte	0
	.uleb128 0x1c
	.byte	0x4
	.uleb128 0x7
	.4byte	.LASF13
	.byte	0x4
	.byte	0x67
	.byte	0x18
	.4byte	0x90
	.uleb128 0x10
	.4byte	.LASF14
	.byte	0x6
	.4byte	0xd1
	.uleb128 0x11
	.4byte	0x7d
	.byte	0
	.uleb128 0x10
	.4byte	.LASF15
	.byte	0x5
	.4byte	0xe1
	.uleb128 0x11
	.4byte	0xe1
	.byte	0
	.uleb128 0x4
	.4byte	0xed
	.uleb128 0x1
	.byte	0x1
	.byte	0x8
	.4byte	.LASF16
	.uleb128 0xf
	.4byte	0xe6
	.uleb128 0x1d
	.4byte	.LASF22
	.byte	0x1
	.byte	0x2d
	.byte	0x6
	.4byte	.LFB6
	.4byte	.LFE6-.LFB6
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x2a0
	.uleb128 0x2
	.ascii	"fmt\000"
	.byte	0x2d
	.byte	0x1a
	.4byte	0x2a0
	.4byte	.LLST18
	.4byte	.LVUS18
	.uleb128 0x1e
	.uleb128 0x12
	.ascii	"ap\000"
	.byte	0x2f
	.byte	0xd
	.4byte	0xb5
	.uleb128 0x2
	.byte	0x91
	.sleb128 -56
	.uleb128 0x9
	.4byte	.LLRL19
	.uleb128 0x12
	.ascii	"one\000"
	.byte	0x32
	.byte	0xe
	.4byte	0x2a5
	.uleb128 0x2
	.byte	0x91
	.sleb128 -60
	.uleb128 0x1f
	.4byte	.LLRL20
	.4byte	0x1fb
	.uleb128 0x20
	.4byte	.LASF17
	.byte	0x1
	.byte	0x39
	.byte	0x11
	.4byte	0x34
	.uleb128 0x1
	.byte	0x56
	.uleb128 0x13
	.4byte	0x2b5
	.4byte	.LBI12
	.byte	.LVU122
	.4byte	.LLRL21
	.byte	0x3b
	.byte	0x12
	.4byte	0x1ab
	.uleb128 0xa
	.4byte	0x2c2
	.4byte	.LLST22
	.4byte	.LVUS22
	.uleb128 0x9
	.4byte	.LLRL21
	.uleb128 0xb
	.4byte	0x2ce
	.uleb128 0x2
	.byte	0x91
	.sleb128 -52
	.uleb128 0xc
	.4byte	0x2d8
	.4byte	.LLST23
	.4byte	.LVUS23
	.uleb128 0x5
	.4byte	.LVL49
	.4byte	0xd1
	.uleb128 0x5
	.4byte	.LVL57
	.4byte	0xd1
	.uleb128 0x5
	.4byte	.LVL73
	.4byte	0xd1
	.byte	0
	.byte	0
	.uleb128 0x21
	.4byte	0x2b5
	.4byte	.LBI17
	.byte	.LVU194
	.4byte	.LBB17
	.4byte	.LBE17-.LBB17
	.byte	0x1
	.byte	0x3a
	.byte	0x30
	.4byte	0x1e7
	.uleb128 0xa
	.4byte	0x2c2
	.4byte	.LLST24
	.4byte	.LVUS24
	.uleb128 0xb
	.4byte	0x2ce
	.uleb128 0x2
	.byte	0x91
	.sleb128 -52
	.uleb128 0xc
	.4byte	0x2d8
	.4byte	.LLST25
	.4byte	.LVUS25
	.byte	0
	.uleb128 0x14
	.4byte	.LVL65
	.4byte	0xd1
	.uleb128 0x6
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC0
	.byte	0
	.byte	0
	.uleb128 0x13
	.4byte	0x2b5
	.4byte	.LBI20
	.byte	.LVU158
	.4byte	.LLRL26
	.byte	0x37
	.byte	0x13
	.4byte	0x238
	.uleb128 0xa
	.4byte	0x2c2
	.4byte	.LLST27
	.4byte	.LVUS27
	.uleb128 0x9
	.4byte	.LLRL26
	.uleb128 0xb
	.4byte	0x2ce
	.uleb128 0x2
	.byte	0x91
	.sleb128 -52
	.uleb128 0xc
	.4byte	0x2d8
	.4byte	.LLST28
	.4byte	.LVUS28
	.byte	0
	.byte	0
	.uleb128 0xd
	.4byte	.LVL37
	.4byte	0xd1
	.4byte	0x24f
	.uleb128 0x6
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC2
	.byte	0
	.uleb128 0x5
	.4byte	.LVL41
	.4byte	0xc1
	.uleb128 0xd
	.4byte	.LVL50
	.4byte	0xd1
	.4byte	0x26d
	.uleb128 0x6
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x3
	.byte	0x91
	.sleb128 -92
	.byte	0
	.uleb128 0x5
	.4byte	.LVL59
	.4byte	0xd1
	.uleb128 0xd
	.4byte	.LVL62
	.4byte	0xd1
	.4byte	0x28b
	.uleb128 0x6
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x3
	.byte	0x91
	.sleb128 -92
	.byte	0
	.uleb128 0x14
	.4byte	.LVL64
	.4byte	0xd1
	.uleb128 0x6
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC1
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x4
	.4byte	0xe6
	.uleb128 0x15
	.4byte	0xe6
	.4byte	0x2b5
	.uleb128 0x16
	.4byte	0x2d
	.byte	0x1
	.byte	0
	.uleb128 0x22
	.4byte	.LASF29
	.byte	0x1
	.byte	0x25
	.byte	0xd
	.byte	0x1
	.4byte	0x2e1
	.uleb128 0x23
	.4byte	.LASF30
	.byte	0x1
	.byte	0x25
	.byte	0x1e
	.4byte	0x7d
	.uleb128 0x17
	.ascii	"buf\000"
	.byte	0xa
	.4byte	0x2e1
	.uleb128 0x17
	.ascii	"i\000"
	.byte	0x20
	.4byte	0x2d
	.byte	0
	.uleb128 0x15
	.4byte	0xe6
	.4byte	0x2f1
	.uleb128 0x16
	.4byte	0x2d
	.byte	0xa
	.byte	0
	.uleb128 0x8
	.4byte	.LASF18
	.byte	0x1f
	.byte	0x8
	.4byte	0x3b
	.4byte	.LFB4
	.4byte	.LFE4-.LFB4
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x32d
	.uleb128 0x2
	.ascii	"s\000"
	.byte	0x1f
	.byte	0x1b
	.4byte	0xe1
	.4byte	.LLST16
	.4byte	.LVUS16
	.uleb128 0x3
	.ascii	"p\000"
	.byte	0x21
	.byte	0x11
	.4byte	0xe1
	.4byte	.LLST17
	.4byte	.LVUS17
	.byte	0
	.uleb128 0x8
	.4byte	.LASF19
	.byte	0x19
	.byte	0x5
	.4byte	0x34
	.4byte	.LFB3
	.4byte	.LFE3-.LFB3
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x39c
	.uleb128 0x2
	.ascii	"a\000"
	.byte	0x19
	.byte	0x18
	.4byte	0x39c
	.4byte	.LLST11
	.4byte	.LVUS11
	.uleb128 0x2
	.ascii	"b\000"
	.byte	0x19
	.byte	0x27
	.4byte	0x39c
	.4byte	.LLST12
	.4byte	.LVUS12
	.uleb128 0x2
	.ascii	"n\000"
	.byte	0x19
	.byte	0x31
	.4byte	0x3b
	.4byte	.LLST13
	.4byte	.LVUS13
	.uleb128 0x3
	.ascii	"x\000"
	.byte	0x1b
	.byte	0x1a
	.4byte	0x3a2
	.4byte	.LLST14
	.4byte	.LVUS14
	.uleb128 0x3
	.ascii	"y\000"
	.byte	0x1b
	.byte	0x22
	.4byte	0x3a2
	.4byte	.LLST15
	.4byte	.LVUS15
	.byte	0
	.uleb128 0x4
	.4byte	0x3a1
	.uleb128 0x24
	.uleb128 0x4
	.4byte	0x71
	.uleb128 0x8
	.4byte	.LASF20
	.byte	0x13
	.byte	0x7
	.4byte	0xb3
	.4byte	.LFB2
	.4byte	.LFE2-.LFB2
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x404
	.uleb128 0xe
	.ascii	"dst\000"
	.byte	0x13
	.byte	0x14
	.4byte	0xb3
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x25
	.4byte	.LASF17
	.byte	0x1
	.byte	0x13
	.byte	0x1d
	.4byte	0x34
	.4byte	.LLST8
	.4byte	.LVUS8
	.uleb128 0x2
	.ascii	"n\000"
	.byte	0x13
	.byte	0x2b
	.4byte	0x3b
	.4byte	.LLST9
	.4byte	.LVUS9
	.uleb128 0x3
	.ascii	"d\000"
	.byte	0x15
	.byte	0x14
	.4byte	0x404
	.4byte	.LLST10
	.4byte	.LVUS10
	.byte	0
	.uleb128 0x4
	.4byte	0x6a
	.uleb128 0x8
	.4byte	.LASF21
	.byte	0xc
	.byte	0x7
	.4byte	0xb3
	.4byte	.LFB1
	.4byte	.LFE1-.LFB1
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x476
	.uleb128 0xe
	.ascii	"dst\000"
	.byte	0xc
	.byte	0x15
	.4byte	0xb3
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.ascii	"src\000"
	.byte	0xc
	.byte	0x26
	.4byte	0x39c
	.4byte	.LLST4
	.4byte	.LVUS4
	.uleb128 0x2
	.ascii	"n\000"
	.byte	0xc
	.byte	0x32
	.4byte	0x3b
	.4byte	.LLST5
	.4byte	.LVUS5
	.uleb128 0x3
	.ascii	"d\000"
	.byte	0xe
	.byte	0x14
	.4byte	0x404
	.4byte	.LLST6
	.4byte	.LVUS6
	.uleb128 0x3
	.ascii	"s\000"
	.byte	0xe
	.byte	0x32
	.4byte	0x3a2
	.4byte	.LLST7
	.4byte	.LVUS7
	.byte	0
	.uleb128 0x26
	.4byte	.LASF23
	.byte	0x1
	.byte	0x6
	.byte	0x7
	.4byte	0xb3
	.4byte	.LFB0
	.4byte	.LFE0-.LFB0
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0xe
	.ascii	"dst\000"
	.byte	0x6
	.byte	0x14
	.4byte	0xb3
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.ascii	"src\000"
	.byte	0x6
	.byte	0x25
	.4byte	0x39c
	.4byte	.LLST0
	.4byte	.LVUS0
	.uleb128 0x2
	.ascii	"n\000"
	.byte	0x6
	.byte	0x31
	.4byte	0x3b
	.4byte	.LLST1
	.4byte	.LVUS1
	.uleb128 0x3
	.ascii	"d\000"
	.byte	0x8
	.byte	0x14
	.4byte	0x404
	.4byte	.LLST2
	.4byte	.LVUS2
	.uleb128 0x3
	.ascii	"s\000"
	.byte	0x8
	.byte	0x32
	.4byte	0x3a2
	.4byte	.LLST3
	.4byte	.LVUS3
	.byte	0
	.byte	0
	.section	.debug_abbrev,"",%progbits
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0xe
	.byte	0
	.byte	0
	.uleb128 0x2
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x3
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x4
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 4
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x48
	.byte	0
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x6
	.uleb128 0x49
	.byte	0
	.uleb128 0x2
	.uleb128 0x18
	.uleb128 0x7e
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0x16
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x9
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x55
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0xa
	.uleb128 0x5
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x34
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0x34
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0xf
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x10
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 5
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 6
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x11
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x12
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x13
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x52
	.uleb128 0x1
	.uleb128 0x2138
	.uleb128 0xb
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x58
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x59
	.uleb128 0xb
	.uleb128 0x57
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x14
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x15
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x16
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x17
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0x21
	.sleb128 39
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x18
	.uleb128 0x11
	.byte	0x1
	.uleb128 0x25
	.uleb128 0xe
	.uleb128 0x13
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x1b
	.uleb128 0xe
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x10
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x19
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x8
	.byte	0
	.byte	0
	.uleb128 0x1a
	.uleb128 0x13
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1b
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0xb
	.uleb128 0x34
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x1c
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x1d
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1e
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x1f
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x20
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x21
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x52
	.uleb128 0x1
	.uleb128 0x2138
	.uleb128 0xb
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x58
	.uleb128 0xb
	.uleb128 0x59
	.uleb128 0xb
	.uleb128 0x57
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x22
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x20
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x23
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x24
	.uleb128 0x26
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x25
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x26
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_loclists,"",%progbits
	.4byte	.Ldebug_loc3-.Ldebug_loc2
.Ldebug_loc2:
	.2byte	0x5
	.byte	0x4
	.byte	0
	.4byte	0
.Ldebug_loc0:
.LVUS18:
	.uleb128 0
	.uleb128 .LVU95
	.uleb128 .LVU95
	.uleb128 .LVU103
	.uleb128 .LVU103
	.uleb128 .LVU109
	.uleb128 .LVU109
	.uleb128 .LVU111
	.uleb128 .LVU112
	.uleb128 .LVU182
	.uleb128 .LVU182
	.uleb128 .LVU188
	.uleb128 .LVU188
	.uleb128 0
.LLST18:
	.byte	0x6
	.4byte	.LVL34
	.byte	0x4
	.uleb128 .LVL34-.LVL34
	.uleb128 .LVL35-.LVL34
	.uleb128 0x2
	.byte	0x91
	.sleb128 -16
	.byte	0x4
	.uleb128 .LVL35-.LVL34
	.uleb128 .LVL36-.LVL34
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL36-.LVL34
	.uleb128 .LVL38-.LVL34
	.uleb128 0x3
	.byte	0x74
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL38-.LVL34
	.uleb128 .LVL39-.LVL34
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL40-.LVL34
	.uleb128 .LVL60-.LVL34
	.uleb128 0x3
	.byte	0x74
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL60-.LVL34
	.uleb128 .LVL63-.LVL34
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL63-.LVL34
	.uleb128 .LFE6-.LVL34
	.uleb128 0x3
	.byte	0x74
	.sleb128 1
	.byte	0x9f
	.byte	0
.LVUS22:
	.uleb128 .LVU122
	.uleb128 .LVU136
	.uleb128 .LVU136
	.uleb128 .LVU139
	.uleb128 .LVU139
	.uleb128 .LVU141
	.uleb128 .LVU141
	.uleb128 .LVU143
.LLST22:
	.byte	0x6
	.4byte	.LVL42
	.byte	0x4
	.uleb128 .LVL42-.LVL42
	.uleb128 .LVL45-.LVL42
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL45-.LVL42
	.uleb128 .LVL46-.LVL42
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL46-.LVL42
	.uleb128 .LVL47-.LVL42
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL47-.LVL42
	.uleb128 .LVL49-1-.LVL42
	.uleb128 0x19
	.byte	0x7c
	.sleb128 0
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0x77
	.sleb128 0
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0x1e
	.byte	0x8
	.byte	0x20
	.byte	0xa8
	.uleb128 0x26
	.byte	0x25
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x33
	.byte	0x25
	.byte	0x9f
	.byte	0
.LVUS23:
	.uleb128 .LVU125
	.uleb128 .LVU129
	.uleb128 .LVU129
	.uleb128 .LVU142
.LLST23:
	.byte	0x6
	.4byte	.LVL42
	.byte	0x4
	.uleb128 .LVL42-.LVL42
	.uleb128 .LVL43-.LVL42
	.uleb128 0x2
	.byte	0x3a
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL43-.LVL42
	.uleb128 .LVL48-.LVL42
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS24:
	.uleb128 .LVU194
	.uleb128 .LVU208
	.uleb128 .LVU208
	.uleb128 .LVU211
	.uleb128 .LVU211
	.uleb128 .LVU213
	.uleb128 .LVU213
	.uleb128 .LVU215
.LLST24:
	.byte	0x6
	.4byte	.LVL66
	.byte	0x4
	.uleb128 .LVL66-.LVL66
	.uleb128 .LVL69-.LVL66
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL69-.LVL66
	.uleb128 .LVL70-.LVL66
	.uleb128 0x1
	.byte	0x57
	.byte	0x4
	.uleb128 .LVL70-.LVL66
	.uleb128 .LVL71-.LVL66
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL71-.LVL66
	.uleb128 .LVL73-1-.LVL66
	.uleb128 0x19
	.byte	0x77
	.sleb128 0
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0x7c
	.sleb128 0
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0x1e
	.byte	0x8
	.byte	0x20
	.byte	0xa8
	.uleb128 0x26
	.byte	0x25
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x33
	.byte	0x25
	.byte	0x9f
	.byte	0
.LVUS25:
	.uleb128 .LVU197
	.uleb128 .LVU201
	.uleb128 .LVU201
	.uleb128 .LVU214
.LLST25:
	.byte	0x6
	.4byte	.LVL66
	.byte	0x4
	.uleb128 .LVL66-.LVL66
	.uleb128 .LVL67-.LVL66
	.uleb128 0x2
	.byte	0x3a
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL67-.LVL66
	.uleb128 .LVL72-.LVL66
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS27:
	.uleb128 .LVU163
	.uleb128 .LVU170
	.uleb128 .LVU170
	.uleb128 .LVU173
	.uleb128 .LVU173
	.uleb128 .LVU176
.LLST27:
	.byte	0x6
	.4byte	.LVL52
	.byte	0x4
	.uleb128 .LVL52-.LVL52
	.uleb128 .LVL54-.LVL52
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL54-.LVL52
	.uleb128 .LVL55-.LVL52
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL55-.LVL52
	.uleb128 .LVL57-1-.LVL52
	.uleb128 0x1
	.byte	0x52
	.byte	0
.LVUS28:
	.uleb128 .LVU161
	.uleb128 .LVU163
	.uleb128 .LVU163
	.uleb128 .LVU175
.LLST28:
	.byte	0x6
	.4byte	.LVL51
	.byte	0x4
	.uleb128 .LVL51-.LVL51
	.uleb128 .LVL52-.LVL51
	.uleb128 0x2
	.byte	0x3a
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL52-.LVL51
	.uleb128 .LVL56-.LVL51
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS16:
	.uleb128 0
	.uleb128 .LVU83
	.uleb128 .LVU83
	.uleb128 .LVU84
	.uleb128 .LVU84
	.uleb128 .LVU85
	.uleb128 .LVU85
	.uleb128 0
.LLST16:
	.byte	0x6
	.4byte	.LVL28
	.byte	0x4
	.uleb128 .LVL28-.LVL28
	.uleb128 .LVL31-.LVL28
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL31-.LVL28
	.uleb128 .LVL32-.LVL28
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL32-.LVL28
	.uleb128 .LVL33-.LVL28
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL33-.LVL28
	.uleb128 .LFE4-.LVL28
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS17:
	.uleb128 .LVU76
	.uleb128 .LVU79
	.uleb128 .LVU79
	.uleb128 .LVU80
	.uleb128 .LVU80
	.uleb128 .LVU81
	.uleb128 .LVU81
	.uleb128 .LVU84
	.uleb128 .LVU84
	.uleb128 .LVU85
	.uleb128 .LVU85
	.uleb128 0
.LLST17:
	.byte	0x6
	.4byte	.LVL28
	.byte	0x4
	.uleb128 .LVL28-.LVL28
	.uleb128 .LVL29-.LVL28
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL29-.LVL28
	.uleb128 .LVL29-.LVL28
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL29-.LVL28
	.uleb128 .LVL30-.LVL28
	.uleb128 0x3
	.byte	0x73
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL30-.LVL28
	.uleb128 .LVL32-.LVL28
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL32-.LVL28
	.uleb128 .LVL33-.LVL28
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL33-.LVL28
	.uleb128 .LFE4-.LVL28
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS11:
	.uleb128 0
	.uleb128 .LVU62
	.uleb128 .LVU62
	.uleb128 0
.LLST11:
	.byte	0x6
	.4byte	.LVL20
	.byte	0x4
	.uleb128 .LVL20-.LVL20
	.uleb128 .LVL24-.LVL20
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL24-.LVL20
	.uleb128 .LFE3-.LVL20
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS12:
	.uleb128 0
	.uleb128 .LVU60
	.uleb128 .LVU60
	.uleb128 .LVU62
	.uleb128 .LVU62
	.uleb128 0
.LLST12:
	.byte	0x6
	.4byte	.LVL20
	.byte	0x4
	.uleb128 .LVL20-.LVL20
	.uleb128 .LVL22-.LVL20
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL22-.LVL20
	.uleb128 .LVL24-.LVL20
	.uleb128 0x3
	.byte	0x71
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL24-.LVL20
	.uleb128 .LFE3-.LVL20
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x1
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS13:
	.uleb128 0
	.uleb128 .LVU59
	.uleb128 .LVU59
	.uleb128 .LVU61
	.uleb128 .LVU61
	.uleb128 .LVU62
	.uleb128 .LVU62
	.uleb128 .LVU66
	.uleb128 .LVU66
	.uleb128 .LVU68
	.uleb128 .LVU68
	.uleb128 .LVU73
.LLST13:
	.byte	0x6
	.4byte	.LVL20
	.byte	0x4
	.uleb128 .LVL20-.LVL20
	.uleb128 .LVL21-.LVL20
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL21-.LVL20
	.uleb128 .LVL23-.LVL20
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL23-.LVL20
	.uleb128 .LVL24-.LVL20
	.uleb128 0x3
	.byte	0x72
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL24-.LVL20
	.uleb128 .LVL26-.LVL20
	.uleb128 0x19
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x73
	.sleb128 0
	.byte	0x1c
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x2
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x22
	.byte	0x32
	.byte	0x1c
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL26-.LVL20
	.uleb128 .LVL26-.LVL20
	.uleb128 0x18
	.byte	0x73
	.sleb128 0
	.byte	0x20
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x22
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x2
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x22
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL26-.LVL20
	.uleb128 .LVL27-.LVL20
	.uleb128 0x19
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x73
	.sleb128 0
	.byte	0x1c
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x2
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x22
	.byte	0x32
	.byte	0x1c
	.byte	0x9f
	.byte	0
.LVUS14:
	.uleb128 .LVU57
	.uleb128 .LVU62
	.uleb128 .LVU62
	.uleb128 .LVU73
.LLST14:
	.byte	0x6
	.4byte	.LVL21
	.byte	0x4
	.uleb128 .LVL21-.LVL21
	.uleb128 .LVL24-.LVL21
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL24-.LVL21
	.uleb128 .LVL27-.LVL21
	.uleb128 0x3
	.byte	0x73
	.sleb128 1
	.byte	0x9f
	.byte	0
.LVUS15:
	.uleb128 .LVU57
	.uleb128 .LVU60
	.uleb128 .LVU60
	.uleb128 .LVU62
	.uleb128 .LVU62
	.uleb128 .LVU66
	.uleb128 .LVU66
	.uleb128 .LVU67
	.uleb128 .LVU67
	.uleb128 .LVU73
.LLST15:
	.byte	0x6
	.4byte	.LVL21
	.byte	0x4
	.uleb128 .LVL21-.LVL21
	.uleb128 .LVL22-.LVL21
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL22-.LVL21
	.uleb128 .LVL24-.LVL21
	.uleb128 0x3
	.byte	0x71
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL24-.LVL21
	.uleb128 .LVL26-.LVL21
	.uleb128 0x19
	.byte	0x73
	.sleb128 0
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x1c
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x1
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x22
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL26-.LVL21
	.uleb128 .LVL26-.LVL21
	.uleb128 0x17
	.byte	0x73
	.sleb128 0
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x1c
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x1
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x22
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL26-.LVL21
	.uleb128 .LVL27-.LVL21
	.uleb128 0x19
	.byte	0x73
	.sleb128 0
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x1c
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x1
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x22
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0
.LVUS8:
	.uleb128 0
	.uleb128 .LVU47
	.uleb128 .LVU47
	.uleb128 0
.LLST8:
	.byte	0x6
	.4byte	.LVL14
	.byte	0x4
	.uleb128 .LVL14-.LVL14
	.uleb128 .LVL15-.LVL14
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL15-.LVL14
	.uleb128 .LFE2-.LVL14
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x1
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS9:
	.uleb128 0
	.uleb128 .LVU45
	.uleb128 .LVU45
	.uleb128 .LVU48
	.uleb128 .LVU48
	.uleb128 .LVU49
.LLST9:
	.byte	0x6
	.4byte	.LVL14
	.byte	0x4
	.uleb128 .LVL14-.LVL14
	.uleb128 .LVL14-.LVL14
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL14-.LVL14
	.uleb128 .LVL16-.LVL14
	.uleb128 0x3
	.byte	0x72
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL16-.LVL14
	.uleb128 .LVL17-.LVL14
	.uleb128 0xc
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x2
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x31
	.byte	0x1c
	.byte	0x9f
	.byte	0
.LVUS10:
	.uleb128 .LVU43
	.uleb128 .LVU49
	.uleb128 .LVU49
	.uleb128 .LVU50
	.uleb128 .LVU50
	.uleb128 .LVU51
	.uleb128 .LVU51
	.uleb128 .LVU53
.LLST10:
	.byte	0x6
	.4byte	.LVL14
	.byte	0x4
	.uleb128 .LVL14-.LVL14
	.uleb128 .LVL17-.LVL14
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL17-.LVL14
	.uleb128 .LVL17-.LVL14
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL17-.LVL14
	.uleb128 .LVL18-.LVL14
	.uleb128 0x3
	.byte	0x73
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL18-.LVL14
	.uleb128 .LVL19-.LVL14
	.uleb128 0x1
	.byte	0x53
	.byte	0
.LVUS4:
	.uleb128 0
	.uleb128 .LVU21
	.uleb128 .LVU21
	.uleb128 .LVU27
	.uleb128 .LVU27
	.uleb128 0
.LLST4:
	.byte	0x6
	.4byte	.LVL4
	.byte	0x4
	.uleb128 .LVL4-.LVL4
	.uleb128 .LVL6-.LVL4
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL6-.LVL4
	.uleb128 .LVL8-.LVL4
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x1
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL8-.LVL4
	.uleb128 .LFE1-.LVL4
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS5:
	.uleb128 0
	.uleb128 .LVU20
	.uleb128 .LVU20
	.uleb128 .LVU21
	.uleb128 .LVU21
	.uleb128 .LVU27
	.uleb128 .LVU27
	.uleb128 .LVU33
	.uleb128 .LVU33
	.uleb128 .LVU34
	.uleb128 .LVU34
	.uleb128 .LVU40
.LLST5:
	.byte	0x6
	.4byte	.LVL4
	.byte	0x4
	.uleb128 .LVL4-.LVL4
	.uleb128 .LVL5-.LVL4
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL5-.LVL4
	.uleb128 .LVL6-.LVL4
	.uleb128 0x3
	.byte	0x72
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL6-.LVL4
	.uleb128 .LVL8-.LVL4
	.uleb128 0xc
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x2
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x31
	.byte	0x1c
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL8-.LVL4
	.uleb128 .LVL10-.LVL4
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL10-.LVL4
	.uleb128 .LVL11-.LVL4
	.uleb128 0x3
	.byte	0x72
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL11-.LVL4
	.uleb128 .LVL13-.LVL4
	.uleb128 0xc
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x2
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x31
	.byte	0x1c
	.byte	0x9f
	.byte	0
.LVUS6:
	.uleb128 .LVU16
	.uleb128 .LVU21
	.uleb128 .LVU27
	.uleb128 .LVU29
	.uleb128 .LVU29
	.uleb128 .LVU34
	.uleb128 .LVU34
	.uleb128 .LVU40
.LLST6:
	.byte	0x6
	.4byte	.LVL4
	.byte	0x4
	.uleb128 .LVL4-.LVL4
	.uleb128 .LVL6-.LVL4
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL8-.LVL4
	.uleb128 .LVL9-.LVL4
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL9-.LVL4
	.uleb128 .LVL11-.LVL4
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL11-.LVL4
	.uleb128 .LVL13-.LVL4
	.uleb128 0xd
	.byte	0x70
	.sleb128 0
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x2
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x22
	.byte	0x9f
	.byte	0
.LVUS7:
	.uleb128 .LVU17
	.uleb128 .LVU22
	.uleb128 .LVU22
	.uleb128 .LVU23
	.uleb128 .LVU23
	.uleb128 .LVU31
	.uleb128 .LVU31
	.uleb128 .LVU35
	.uleb128 .LVU35
	.uleb128 .LVU36
	.uleb128 .LVU36
	.uleb128 .LVU40
.LLST7:
	.byte	0x6
	.4byte	.LVL4
	.byte	0x4
	.uleb128 .LVL4-.LVL4
	.uleb128 .LVL6-.LVL4
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL6-.LVL4
	.uleb128 .LVL7-.LVL4
	.uleb128 0x3
	.byte	0x71
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL7-.LVL4
	.uleb128 .LVL10-.LVL4
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL10-.LVL4
	.uleb128 .LVL11-.LVL4
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL11-.LVL4
	.uleb128 .LVL12-.LVL4
	.uleb128 0x3
	.byte	0x73
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL12-.LVL4
	.uleb128 .LVL13-.LVL4
	.uleb128 0x1
	.byte	0x53
	.byte	0
.LVUS0:
	.uleb128 0
	.uleb128 .LVU6
	.uleb128 .LVU6
	.uleb128 0
.LLST0:
	.byte	0x6
	.4byte	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL1-.LVL0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL1-.LVL0
	.uleb128 .LFE0-.LVL0
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x1
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS1:
	.uleb128 0
	.uleb128 .LVU5
	.uleb128 .LVU5
	.uleb128 .LVU6
	.uleb128 .LVU6
	.uleb128 .LVU12
.LLST1:
	.byte	0x6
	.4byte	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL0-.LVL0
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL1-.LVL0
	.uleb128 0x3
	.byte	0x72
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL1-.LVL0
	.uleb128 .LVL3-.LVL0
	.uleb128 0xc
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x2
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x31
	.byte	0x1c
	.byte	0x9f
	.byte	0
.LVUS2:
	.uleb128 .LVU2
	.uleb128 .LVU6
.LLST2:
	.byte	0x8
	.4byte	.LVL0
	.uleb128 .LVL1-.LVL0
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS3:
	.uleb128 .LVU3
	.uleb128 .LVU7
	.uleb128 .LVU7
	.uleb128 .LVU8
	.uleb128 .LVU8
	.uleb128 0
.LLST3:
	.byte	0x6
	.4byte	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL1-.LVL0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL1-.LVL0
	.uleb128 .LVL2-.LVL0
	.uleb128 0x3
	.byte	0x71
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL2-.LVL0
	.uleb128 .LFE0-.LVL0
	.uleb128 0x1
	.byte	0x51
	.byte	0
.Ldebug_loc3:
	.section	.debug_aranges,"",%progbits
	.4byte	0x44
	.2byte	0x2
	.4byte	.Ldebug_info0
	.byte	0x4
	.byte	0
	.2byte	0
	.2byte	0
	.4byte	.LFB0
	.4byte	.LFE0-.LFB0
	.4byte	.LFB1
	.4byte	.LFE1-.LFB1
	.4byte	.LFB2
	.4byte	.LFE2-.LFB2
	.4byte	.LFB3
	.4byte	.LFE3-.LFB3
	.4byte	.LFB4
	.4byte	.LFE4-.LFB4
	.4byte	.LFB6
	.4byte	.LFE6-.LFB6
	.4byte	0
	.4byte	0
	.section	.debug_rnglists,"",%progbits
.Ldebug_ranges0:
	.4byte	.Ldebug_ranges3-.Ldebug_ranges2
.Ldebug_ranges2:
	.2byte	0x5
	.byte	0x4
	.byte	0
	.4byte	0
.LLRL19:
	.byte	0x5
	.4byte	.LBB10
	.byte	0x4
	.uleb128 .LBB10-.LBB10
	.uleb128 .LBE10-.LBB10
	.byte	0x4
	.uleb128 .LBB26-.LBB10
	.uleb128 .LBE26-.LBB10
	.byte	0
.LLRL20:
	.byte	0x5
	.4byte	.LBB11
	.byte	0x4
	.uleb128 .LBB11-.LBB11
	.uleb128 .LBE11-.LBB11
	.byte	0x4
	.uleb128 .LBB24-.LBB11
	.uleb128 .LBE24-.LBB11
	.byte	0x4
	.uleb128 .LBB25-.LBB11
	.uleb128 .LBE25-.LBB11
	.byte	0
.LLRL21:
	.byte	0x5
	.4byte	.LBB12
	.byte	0x4
	.uleb128 .LBB12-.LBB12
	.uleb128 .LBE12-.LBB12
	.byte	0x4
	.uleb128 .LBB16-.LBB12
	.uleb128 .LBE16-.LBB12
	.byte	0x4
	.uleb128 .LBB19-.LBB12
	.uleb128 .LBE19-.LBB12
	.byte	0
.LLRL26:
	.byte	0x5
	.4byte	.LBB20
	.byte	0x4
	.uleb128 .LBB20-.LBB20
	.uleb128 .LBE20-.LBB20
	.byte	0x4
	.uleb128 .LBB23-.LBB20
	.uleb128 .LBE23-.LBB20
	.byte	0
.LLRL29:
	.byte	0x7
	.4byte	.LFB0
	.uleb128 .LFE0-.LFB0
	.byte	0x7
	.4byte	.LFB1
	.uleb128 .LFE1-.LFB1
	.byte	0x7
	.4byte	.LFB2
	.uleb128 .LFE2-.LFB2
	.byte	0x7
	.4byte	.LFB3
	.uleb128 .LFE3-.LFB3
	.byte	0x7
	.4byte	.LFB4
	.uleb128 .LFE4-.LFB4
	.byte	0x7
	.4byte	.LFB6
	.uleb128 .LFE6-.LFB6
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"",%progbits
.Ldebug_line0:
	.section	.debug_str,"MS",%progbits,1
.LASF9:
	.ascii	"size_t\000"
.LASF19:
	.ascii	"memcmp\000"
.LASF17:
	.ascii	"value\000"
.LASF21:
	.ascii	"memmove\000"
.LASF29:
	.ascii	"decimal\000"
.LASF22:
	.ascii	"ConsolePrintf\000"
.LASF12:
	.ascii	"__gnuc_va_list\000"
.LASF7:
	.ascii	"unsigned char\000"
.LASF11:
	.ascii	"long unsigned int\000"
.LASF8:
	.ascii	"short unsigned int\000"
.LASF15:
	.ascii	"serial_puts\000"
.LASF24:
	.ascii	"GNU C11 13.2.1 20231009 -mcpu=cortex-a8 -mfloat-abi"
	.ascii	"=soft -mno-unaligned-access -mthumb -march=armv7-a+"
	.ascii	"sec -g -O2 -std=gnu11 -ffreestanding -fno-builtin -"
	.ascii	"fno-tree-loop-distribute-patterns -fno-stack-protec"
	.ascii	"tor -fno-pie -fcommon -ffunction-sections -fdata-se"
	.ascii	"ctions -fno-unwind-tables -fno-asynchronous-unwind-"
	.ascii	"tables\000"
.LASF20:
	.ascii	"memset\000"
.LASF13:
	.ascii	"va_list\000"
.LASF1:
	.ascii	"unsigned int\000"
.LASF0:
	.ascii	"long long unsigned int\000"
.LASF28:
	.ascii	"__ap\000"
.LASF30:
	.ascii	"number\000"
.LASF27:
	.ascii	"__va_list\000"
.LASF2:
	.ascii	"long long int\000"
.LASF16:
	.ascii	"char\000"
.LASF14:
	.ascii	"serial_hex\000"
.LASF5:
	.ascii	"short int\000"
.LASF23:
	.ascii	"memcpy\000"
.LASF10:
	.ascii	"uint32_t\000"
.LASF6:
	.ascii	"long int\000"
.LASF26:
	.ascii	"/home/herbert/Documentos/OCLM2/.bbb_thumb_i3u3iwpc/"
	.ascii	"origem\000"
.LASF3:
	.ascii	"long double\000"
.LASF4:
	.ascii	"signed char\000"
.LASF25:
	.ascii	"runtime.c\000"
.LASF18:
	.ascii	"strlen\000"
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
