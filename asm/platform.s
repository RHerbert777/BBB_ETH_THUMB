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
	.file	"platform.c"
@ GNU C11 (15:13.2.rel1-2) version 13.2.1 20231009 (arm-none-eabi)
@	compiled by GNU C version 13.2.0, GMP version 6.3.0, MPFR version 4.2.1, MPC version 1.3.1, isl version isl-0.26-GMP

@ GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
@ options passed: -mcpu=cortex-a8 -mfloat-abi=soft -mno-unaligned-access -mthumb -march=armv7-a+sec -g -O2 -std=gnu11 -ffreestanding -fno-builtin -fno-tree-loop-distribute-patterns -fno-stack-protector -fno-pie -fcommon -ffunction-sections -fdata-sections -fno-unwind-tables -fno-asynchronous-unwind-tables
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 1 "platform.c"
	.section	.rodata.require_clear.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	" valor=0x\000"
	.align	2
.LC1:
	.ascii	"\015\012\000"
	.align	2
.LC2:
	.ascii	"TIMEOUT registrador=0x\000"
	.section	.text.require_clear,"ax",%progbits
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	require_clear, %function
require_clear:
.LVL0:
.LFB4:
	.loc 1 36 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.loc 1 37 5 view .LVU1
.LBB33:
.LBB34:
@ platform.c:30:     while ((REG(address) & mask) != 0U) {
	.loc 1 30 11 is_stmt 0 view .LVU2
	movw	r3, #38528	@ ivtmp_13,
.LVL1:
	.loc 1 30 11 view .LVU3
	movt	r3, 152	@ ivtmp_13,
.LVL2:
	.loc 1 30 11 view .LVU4
.LBE34:
.LBI33:
	.loc 1 27 12 is_stmt 1 view .LVU5
.LBB35:
	.loc 1 29 5 view .LVU6
	.loc 1 30 5 view .LVU7
@ platform.c:30:     while ((REG(address) & mask) != 0U) {
	.loc 1 30 11 is_stmt 0 view .LVU8
	b	.L2		@
.LVL3:
.L4:
@ platform.c:31:         if (--tries == 0U) return -1;
	.loc 1 31 12 view .LVU9
	subs	r3, r3, #1	@ ivtmp_13, ivtmp_13,
	beq	.L3		@,
.L2:
	.loc 1 31 9 is_stmt 1 view .LVU10
	.loc 1 30 66 view .LVU11
@ platform.c:30:     while ((REG(address) & mask) != 0U) {
	.loc 1 30 14 is_stmt 0 view .LVU12
	ldr	r2, [r0]	@ _14, *_62
@ platform.c:30:     while ((REG(address) & mask) != 0U) {
	.loc 1 30 66 view .LVU13
	tst	r1, r2	@ mask, _14
	bne	.L4		@,
	bx	lr	@
.L3:
.LVL4:
	.loc 1 30 66 view .LVU14
	movw	ip, #:lower16:.LC2	@ ivtmp.55,
.LBE35:
.LBE33:
.LBB36:
.LBB37:
.LBB38:
.LBB39:
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 discriminator 1 view .LVU15
	mov	r2, #36864	@ tmp156,
	movt	ip, #:upper16:.LC2	@ ivtmp.55,
	movt	r2, 17632	@ tmp156,
.LVL5:
	.loc 1 11 14 discriminator 1 view .LVU16
.LBE39:
.LBE38:
	.loc 1 17 16 is_stmt 1 discriminator 2 view .LVU17
@ platform.c:17:     while (*s) serial_char((unsigned char)*s++);
	.loc 1 17 12 is_stmt 0 discriminator 1 view .LVU18
	movs	r1, #84	@ _59,
.LVL6:
.LBB41:
.LBI38:
	.loc 1 9 13 is_stmt 1 view .LVU19
.LBB40:
	.loc 1 11 5 view .LVU20
.L6:
	.loc 1 11 86 discriminator 1 view .LVU21
	.loc 1 11 78 discriminator 1 view .LVU22
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU23
	ldr	r3, [r2, #20]	@ _57, MEM[(volatile uint32_t *)1155567636B]
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 78 discriminator 1 view .LVU24
	lsls	r3, r3, #26	@, _57,
	bpl	.L6		@,
	.loc 1 12 5 is_stmt 1 view .LVU25
@ platform.c:12:     REG(UART0) = c;
	.loc 1 12 54 is_stmt 0 view .LVU26
	str	r1, [r2]	@ _59, MEM[(volatile uint32_t *)1155567616B]
	.loc 1 12 54 view .LVU27
.LBE40:
.LBE41:
	.loc 1 17 12 is_stmt 1 discriminator 1 view .LVU28
	ldrb	r1, [ip, #1]!	@ zero_extendqisi2	@ _59, MEM[(const char *)_66]
	cmp	r1, #0	@ _59
	bne	.L6	@
.LBE37:
.LBE36:
.LBB42:
.LBB43:
.LBB44:
.LBB45:
.LBB46:
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU29
	mov	r2, #36864	@ tmp162,
	movt	r2, 17632	@ tmp162,
.LBE46:
.LBE45:
.LBE44:
@ platform.c:22:     for (shift = 28; shift >= 0; shift -= 4) {
	.loc 1 22 16 view .LVU30
	mov	ip, #28	@ shift,
.LBE43:
.LBE42:
@ platform.c:36: {
	.loc 1 36 1 view .LVU31
	push	{r4}	@
	.cfi_def_cfa_offset 4
	.cfi_offset 4, -4
.LVL7:
.L11:
.LBB54:
.LBB53:
.LBB51:
	.loc 1 23 9 is_stmt 1 view .LVU32
@ platform.c:23:         uint32_t digit = (n >> shift) & 15U;
	.loc 1 23 29 is_stmt 0 view .LVU33
	lsr	r3, r0, ip	@ tmp159, address, shift
@ platform.c:23:         uint32_t digit = (n >> shift) & 15U;
	.loc 1 23 18 view .LVU34
	and	r1, r3, #15	@ digit, tmp159,
.LVL8:
	.loc 1 24 9 is_stmt 1 view .LVU35
	.loc 1 24 9 is_stmt 0 view .LVU36
	cmp	r1, #9	@ digit,
@ platform.c:24:         serial_char((unsigned char)(digit < 10 ? '0' + digit : 'a' + digit - 10));
	.loc 1 24 54 discriminator 1 view .LVU37
	mov	r3, r1	@ _63, digit
@ platform.c:24:         serial_char((unsigned char)(digit < 10 ? '0' + digit : 'a' + digit - 10));
	.loc 1 24 9 discriminator 1 view .LVU38
	ite	ls
	addls	r1, r1, #48	@ iftmp.1_47, _63,
.LVL9:
@ platform.c:24:         serial_char((unsigned char)(digit < 10 ? '0' + digit : 'a' + digit - 10));
	.loc 1 24 9 discriminator 2 view .LVU39
	addhi	r1, r3, #87	@ iftmp.1_47, _63,
.LVL10:
.LBB49:
.LBI45:
	.loc 1 9 13 is_stmt 1 view .LVU40
.LBB47:
	.loc 1 11 5 view .LVU41
.L10:
	.loc 1 11 86 discriminator 1 view .LVU42
	.loc 1 11 78 discriminator 1 view .LVU43
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU44
	ldr	r3, [r2, #20]	@ _50, MEM[(volatile uint32_t *)1155567636B]
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 78 discriminator 1 view .LVU45
	lsls	r3, r3, #26	@, _50,
	bpl	.L10		@,
	.loc 1 12 5 is_stmt 1 view .LVU46
.LBE47:
.LBE49:
.LBE51:
@ platform.c:22:     for (shift = 28; shift >= 0; shift -= 4) {
	.loc 1 22 40 is_stmt 0 discriminator 2 view .LVU47
	sub	ip, ip, #4	@ shift, shift,
.LVL11:
.LBB52:
.LBB50:
.LBB48:
@ platform.c:12:     REG(UART0) = c;
	.loc 1 12 54 view .LVU48
	str	r1, [r2]	@ iftmp.1_47, MEM[(volatile uint32_t *)1155567616B]
.LVL12:
	.loc 1 12 54 view .LVU49
.LBE48:
.LBE50:
.LBE52:
	.loc 1 22 40 is_stmt 1 discriminator 2 view .LVU50
	.loc 1 22 28 discriminator 1 view .LVU51
	cmn	ip, #4	@ shift,
	bne	.L11		@,
	movw	ip, #:lower16:.LC0	@ ivtmp.43,
.LVL13:
	.loc 1 22 28 is_stmt 0 discriminator 1 view .LVU52
.LBE53:
.LBE54:
.LBB55:
.LBB56:
.LBB57:
.LBB58:
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 discriminator 1 view .LVU53
	mov	r2, #36864	@ tmp165,
	movt	ip, #:upper16:.LC0	@ ivtmp.43,
	movt	r2, 17632	@ tmp165,
.LBE58:
.LBE57:
@ platform.c:17:     while (*s) serial_char((unsigned char)*s++);
	.loc 1 17 12 discriminator 1 view .LVU54
	movs	r1, #32	@ _40,
.LVL14:
.L12:
.LBB60:
.LBB59:
	.loc 1 11 86 is_stmt 1 discriminator 1 view .LVU55
	.loc 1 11 78 discriminator 1 view .LVU56
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU57
	ldr	r3, [r2, #20]	@ _38, MEM[(volatile uint32_t *)1155567636B]
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 78 discriminator 1 view .LVU58
	lsls	r4, r3, #26	@, _38,
	bpl	.L12		@,
	.loc 1 12 5 is_stmt 1 view .LVU59
@ platform.c:12:     REG(UART0) = c;
	.loc 1 12 54 is_stmt 0 view .LVU60
	str	r1, [r2]	@ _40, MEM[(volatile uint32_t *)1155567616B]
.LVL15:
	.loc 1 12 54 view .LVU61
.LBE59:
.LBE60:
	.loc 1 17 12 is_stmt 1 discriminator 1 view .LVU62
	ldrb	r1, [ip, #1]!	@ zero_extendqisi2	@ _40, MEM[(const char *)_64]
	cmp	r1, #0	@ _40
	bne	.L12	@
.LVL16:
	.loc 1 17 12 is_stmt 0 discriminator 1 view .LVU63
.LBE56:
.LBE55:
	.loc 1 39 35 is_stmt 1 discriminator 1 view .LVU64
.LBB61:
.LBB62:
.LBB63:
.LBB64:
.LBB65:
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU65
	mov	r2, #36864	@ tmp171,
	movt	r2, 17632	@ tmp171,
.LBE65:
.LBE64:
.LBE63:
.LBE62:
.LBE61:
@ platform.c:39:         serial_puts(" valor=0x"); serial_hex(REG(address)); serial_puts("\r\n");
	.loc 1 39 35 discriminator 1 view .LVU66
	ldr	r4, [r0]	@ _2, *_62
.LVL17:
.LBB73:
.LBI61:
	.loc 1 19 6 is_stmt 1 view .LVU67
.LBB72:
	.loc 1 21 5 view .LVU68
	.loc 1 22 5 view .LVU69
	.loc 1 22 28 discriminator 1 view .LVU70
@ platform.c:22:     for (shift = 28; shift >= 0; shift -= 4) {
	.loc 1 22 16 is_stmt 0 view .LVU71
	movs	r0, #28	@ shift,
.LVL18:
.L17:
.LBB70:
	.loc 1 23 9 is_stmt 1 view .LVU72
@ platform.c:23:         uint32_t digit = (n >> shift) & 15U;
	.loc 1 23 29 is_stmt 0 view .LVU73
	lsr	r3, r4, r0	@ tmp168, _2, shift
@ platform.c:23:         uint32_t digit = (n >> shift) & 15U;
	.loc 1 23 18 view .LVU74
	and	r1, r3, #15	@ digit, tmp168,
.LVL19:
	.loc 1 24 9 is_stmt 1 view .LVU75
	cmp	r1, #9	@ digit,
@ platform.c:24:         serial_char((unsigned char)(digit < 10 ? '0' + digit : 'a' + digit - 10));
	.loc 1 24 54 is_stmt 0 discriminator 1 view .LVU76
	mov	r3, r1	@ _17, digit
@ platform.c:24:         serial_char((unsigned char)(digit < 10 ? '0' + digit : 'a' + digit - 10));
	.loc 1 24 9 discriminator 1 view .LVU77
	ite	ls
	addls	r1, r1, #48	@ iftmp.1_28, _17,
.LVL20:
@ platform.c:24:         serial_char((unsigned char)(digit < 10 ? '0' + digit : 'a' + digit - 10));
	.loc 1 24 9 discriminator 2 view .LVU78
	addhi	r1, r3, #87	@ iftmp.1_28, _17,
.LVL21:
.LBB68:
.LBI64:
	.loc 1 9 13 is_stmt 1 view .LVU79
.LBB66:
	.loc 1 11 5 view .LVU80
.L16:
	.loc 1 11 86 discriminator 1 view .LVU81
	.loc 1 11 78 discriminator 1 view .LVU82
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU83
	ldr	r3, [r2, #20]	@ _31, MEM[(volatile uint32_t *)1155567636B]
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 78 discriminator 1 view .LVU84
	lsls	r3, r3, #26	@, _31,
	bpl	.L16		@,
	.loc 1 12 5 is_stmt 1 view .LVU85
.LBE66:
.LBE68:
.LBE70:
@ platform.c:22:     for (shift = 28; shift >= 0; shift -= 4) {
	.loc 1 22 40 is_stmt 0 discriminator 2 view .LVU86
	subs	r0, r0, #4	@ shift, shift,
.LVL22:
.LBB71:
.LBB69:
.LBB67:
@ platform.c:12:     REG(UART0) = c;
	.loc 1 12 54 view .LVU87
	str	r1, [r2]	@ iftmp.1_28, MEM[(volatile uint32_t *)1155567616B]
.LVL23:
	.loc 1 12 54 view .LVU88
.LBE67:
.LBE69:
.LBE71:
	.loc 1 22 40 is_stmt 1 discriminator 2 view .LVU89
	.loc 1 22 28 discriminator 1 view .LVU90
	adds	r1, r0, #4	@, shift,
	bne	.L17		@,
.LVL24:
	.loc 1 22 28 is_stmt 0 discriminator 1 view .LVU91
	movw	r0, #:lower16:.LC1	@ ivtmp.30,
.LVL25:
	.loc 1 22 28 discriminator 1 view .LVU92
.LBE72:
.LBE73:
.LBB74:
.LBB75:
.LBB76:
.LBB77:
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 discriminator 1 view .LVU93
	mov	r2, #36864	@ tmp174,
	movt	r0, #:upper16:.LC1	@ ivtmp.30,
	movt	r2, 17632	@ tmp174,
.LBE77:
.LBE76:
@ platform.c:17:     while (*s) serial_char((unsigned char)*s++);
	.loc 1 17 12 discriminator 1 view .LVU94
	movs	r1, #13	@ _21,
.LVL26:
.L18:
.LBB79:
.LBB78:
	.loc 1 11 86 is_stmt 1 discriminator 1 view .LVU95
	.loc 1 11 78 discriminator 1 view .LVU96
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU97
	ldr	r3, [r2, #20]	@ _19, MEM[(volatile uint32_t *)1155567636B]
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 78 discriminator 1 view .LVU98
	lsls	r3, r3, #26	@, _19,
	bpl	.L18		@,
	.loc 1 12 5 is_stmt 1 view .LVU99
@ platform.c:12:     REG(UART0) = c;
	.loc 1 12 54 is_stmt 0 view .LVU100
	str	r1, [r2]	@ _21, MEM[(volatile uint32_t *)1155567616B]
.LVL27:
	.loc 1 12 54 view .LVU101
.LBE78:
.LBE79:
	.loc 1 17 12 is_stmt 1 discriminator 1 view .LVU102
	ldrb	r1, [r0, #1]!	@ zero_extendqisi2	@ _21, MEM[(const char *)_29]
	cmp	r1, #0	@ _21
	bne	.L18	@
.LVL28:
.L20:
	.loc 1 17 12 is_stmt 0 discriminator 1 view .LVU103
.LBE75:
.LBE74:
	.loc 1 40 9 is_stmt 1 view .LVU104
	.loc 1 40 19 view .LVU105
	.loc 1 40 9 view .LVU106
	.loc 1 40 9 view .LVU107
	.loc 1 40 19 view .LVU108
	.loc 1 40 9 view .LVU109
	b	.L20		@
	.cfi_endproc
.LFE4:
	.size	require_clear, .-require_clear
	.section	.rodata.serial_puts.str1.4,"aMS",%progbits,1
	.align	2
.LC3:
	.ascii	"(null)\000"
	.section	.text.serial_puts,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	serial_puts
	.syntax unified
	.thumb
	.thumb_func
	.type	serial_puts, %function
serial_puts:
.LVL29:
.LFB1:
	.loc 1 15 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.loc 1 16 5 view .LVU111
@ platform.c:16:     if (s == 0) s = "(null)";
	.loc 1 16 8 is_stmt 0 view .LVU112
	cbz	r0, .L47	@ s,
@ platform.c:17:     while (*s) serial_char((unsigned char)*s++);
	.loc 1 17 12 discriminator 1 view .LVU113
	ldrb	r1, [r0]	@ zero_extendqisi2	@ _1, *s_4(D)
	.loc 1 17 12 is_stmt 1 discriminator 1 view .LVU114
	cbz	r1, .L51	@ _1,
.LVL30:
.L43:
.LBB82:
.LBB83:
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU115
	mov	r2, #36864	@ tmp121,
	movt	r2, 17632	@ tmp121,
.L44:
	.loc 1 11 86 is_stmt 1 discriminator 1 view .LVU116
	.loc 1 11 78 discriminator 1 view .LVU117
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU118
	ldr	r3, [r2, #20]	@ _7, MEM[(volatile uint32_t *)1155567636B]
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 78 discriminator 1 view .LVU119
	lsls	r3, r3, #26	@, _7,
	bpl	.L44		@,
	.loc 1 12 5 is_stmt 1 view .LVU120
@ platform.c:12:     REG(UART0) = c;
	.loc 1 12 54 is_stmt 0 view .LVU121
	str	r1, [r2]	@ _1, MEM[(volatile uint32_t *)1155567616B]
.LVL31:
	.loc 1 12 54 view .LVU122
.LBE83:
.LBE82:
	.loc 1 17 12 is_stmt 1 discriminator 1 view .LVU123
	ldrb	r1, [r0, #1]!	@ zero_extendqisi2	@ _1, MEM[(const char *)_20]
	cmp	r1, #0	@ _1
	bne	.L44	@
@ platform.c:18: }
	.loc 1 18 1 is_stmt 0 view .LVU124
	bx	lr	@
.LVL32:
.L47:
@ platform.c:16:     if (s == 0) s = "(null)";
	.loc 1 16 19 discriminator 1 view .LVU125
	movw	r0, #:lower16:.LC3	@ s,
.LVL33:
	.loc 1 16 19 discriminator 1 view .LVU126
	movs	r1, #40	@ _1,
	movt	r0, #:upper16:.LC3	@ s,
	b	.L43		@
.LVL34:
.L51:
	.loc 1 16 19 discriminator 1 view .LVU127
	bx	lr	@
	.cfi_endproc
.LFE1:
	.size	serial_puts, .-serial_puts
	.section	.text.serial_hex,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	serial_hex
	.syntax unified
	.thumb
	.thumb_func
	.type	serial_hex, %function
serial_hex:
.LVL35:
.LFB2:
	.loc 1 20 1 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.loc 1 21 5 view .LVU129
	.loc 1 22 5 view .LVU130
	.loc 1 22 28 discriminator 1 view .LVU131
.LBB87:
.LBB88:
.LBB89:
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU132
	mov	r2, #36864	@ tmp126,
	movt	r2, 17632	@ tmp126,
.LBE89:
.LBE88:
.LBE87:
@ platform.c:22:     for (shift = 28; shift >= 0; shift -= 4) {
	.loc 1 22 16 view .LVU133
	mov	ip, #28	@ shift,
.LVL36:
.L56:
.LBB94:
	.loc 1 23 9 is_stmt 1 view .LVU134
@ platform.c:23:         uint32_t digit = (n >> shift) & 15U;
	.loc 1 23 29 is_stmt 0 view .LVU135
	lsr	r3, r0, ip	@ tmp123, n, shift
@ platform.c:23:         uint32_t digit = (n >> shift) & 15U;
	.loc 1 23 18 view .LVU136
	and	r1, r3, #15	@ digit, tmp123,
.LVL37:
	.loc 1 24 9 is_stmt 1 view .LVU137
	cmp	r1, #9	@ digit,
@ platform.c:24:         serial_char((unsigned char)(digit < 10 ? '0' + digit : 'a' + digit - 10));
	.loc 1 24 54 is_stmt 0 discriminator 1 view .LVU138
	mov	r3, r1	@ _17, digit
@ platform.c:24:         serial_char((unsigned char)(digit < 10 ? '0' + digit : 'a' + digit - 10));
	.loc 1 24 9 discriminator 1 view .LVU139
	ite	ls
	addls	r1, r1, #48	@ iftmp.1_5, _17,
.LVL38:
@ platform.c:24:         serial_char((unsigned char)(digit < 10 ? '0' + digit : 'a' + digit - 10));
	.loc 1 24 9 discriminator 2 view .LVU140
	addhi	r1, r3, #87	@ iftmp.1_5, _17,
.LVL39:
.LBB92:
.LBI88:
	.loc 1 9 13 is_stmt 1 view .LVU141
.LBB90:
	.loc 1 11 5 view .LVU142
.L55:
	.loc 1 11 86 discriminator 1 view .LVU143
	.loc 1 11 78 discriminator 1 view .LVU144
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU145
	ldr	r3, [r2, #20]	@ _13, MEM[(volatile uint32_t *)1155567636B]
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 78 discriminator 1 view .LVU146
	lsls	r3, r3, #26	@, _13,
	bpl	.L55		@,
	.loc 1 12 5 is_stmt 1 view .LVU147
.LBE90:
.LBE92:
.LBE94:
@ platform.c:22:     for (shift = 28; shift >= 0; shift -= 4) {
	.loc 1 22 40 is_stmt 0 discriminator 2 view .LVU148
	sub	ip, ip, #4	@ shift, shift,
.LVL40:
.LBB95:
.LBB93:
.LBB91:
@ platform.c:12:     REG(UART0) = c;
	.loc 1 12 54 view .LVU149
	str	r1, [r2]	@ iftmp.1_5, MEM[(volatile uint32_t *)1155567616B]
.LVL41:
	.loc 1 12 54 view .LVU150
.LBE91:
.LBE93:
.LBE95:
	.loc 1 22 40 is_stmt 1 discriminator 2 view .LVU151
	.loc 1 22 28 discriminator 1 view .LVU152
	cmn	ip, #4	@ shift,
	bne	.L56		@,
@ platform.c:26: }
	.loc 1 26 1 is_stmt 0 view .LVU153
	bx	lr	@
	.cfi_endproc
.LFE2:
	.size	serial_hex, .-serial_hex
	.section	.rodata.platform_init.str1.4,"aMS",%progbits,1
	.align	2
.LC4:
	.ascii	"SCTLR entrada=0x\000"
	.align	2
.LC5:
	.ascii	" apos startup=0x\000"
	.align	2
.LC6:
	.ascii	"PARE: startup nao desativou MMU/caches. SCTLR=0x\000"
	.align	2
.LC7:
	.ascii	"Watchdog parado; timer pronto; MMU/caches desligado"
	.ascii	"s.\015\012\000"
	.section	.text.platform_init,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	platform_init
	.syntax unified
	.thumb
	.thumb_func
	.type	platform_init, %function
platform_init:
.LFB5:
	.loc 1 44 1 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 45 5 view .LVU155
	.loc 1 46 5 view .LVU156
@ platform.c:44: {
	.loc 1 44 1 is_stmt 0 view .LVU157
	push	{r3, r4, r5, r6, r7, lr}	@
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	.cfi_offset 4, -20
	.cfi_offset 5, -16
	.cfi_offset 6, -12
	.cfi_offset 7, -8
	.cfi_offset 14, -4
@ platform.c:46:     __asm__ volatile("mrc p15, 0, %0, c1, c0, 0" : "=r"(sctlr));
	.loc 1 46 5 view .LVU158
	.syntax unified
@ 46 "platform.c" 1
	mrc p15, 0, r1, c1, c0, 0	@ sctlr
@ 0 "" 2
.LVL42:
	.loc 1 47 5 is_stmt 1 view .LVU159
	.thumb
	.syntax unified
.LBB135:
.LBI135:
	.loc 1 14 6 view .LVU160
.LBB136:
	.loc 1 16 5 view .LVU161
	.loc 1 17 12 discriminator 1 view .LVU162
	movw	r4, #:lower16:.LC4	@ ivtmp.142,
.LBB137:
.LBB138:
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU163
	mov	r2, #36864	@ tmp179,
	movt	r4, #:upper16:.LC4	@ ivtmp.142,
	movt	r2, 17632	@ tmp179,
.LBE138:
.LBE137:
@ platform.c:17:     while (*s) serial_char((unsigned char)*s++);
	.loc 1 17 12 discriminator 1 view .LVU164
	movs	r0, #83	@ _75,
.LVL43:
.L61:
.LBB140:
.LBB139:
	.loc 1 11 86 is_stmt 1 discriminator 1 view .LVU165
	.loc 1 11 78 discriminator 1 view .LVU166
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU167
	ldr	r3, [r2, #20]	@ _73, MEM[(volatile uint32_t *)1155567636B]
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 78 discriminator 1 view .LVU168
	lsls	r7, r3, #26	@, _73,
	bpl	.L61		@,
	.loc 1 12 5 is_stmt 1 view .LVU169
@ platform.c:12:     REG(UART0) = c;
	.loc 1 12 54 is_stmt 0 view .LVU170
	str	r0, [r2]	@ _75, MEM[(volatile uint32_t *)1155567616B]
.LVL44:
	.loc 1 12 54 view .LVU171
.LBE139:
.LBE140:
	.loc 1 17 12 is_stmt 1 discriminator 1 view .LVU172
	ldrb	r0, [r4, #1]!	@ zero_extendqisi2	@ _75, MEM[(const char *)_136]
	cmp	r0, #0	@ _75
	bne	.L61	@
.LVL45:
	.loc 1 17 12 is_stmt 0 discriminator 1 view .LVU173
.LBE136:
.LBE135:
	.loc 1 47 38 is_stmt 1 discriminator 1 view .LVU174
	movw	r3, #:lower16:boot_sctlr_before	@ tmp182,
	movt	r3, #:upper16:boot_sctlr_before	@ tmp182,
.LBB141:
.LBB142:
.LBB143:
.LBB144:
.LBB145:
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU175
	mov	r2, #36864	@ tmp186,
	movt	r2, 17632	@ tmp186,
.LBE145:
.LBE144:
.LBE143:
.LBE142:
.LBE141:
@ platform.c:47:     serial_puts("SCTLR entrada=0x"); serial_hex(boot_sctlr_before);
	.loc 1 47 38 discriminator 1 view .LVU176
	ldr	r4, [r3]	@ boot_sctlr_before.2_1, boot_sctlr_before
.LVL46:
.LBB153:
.LBI141:
	.loc 1 19 6 is_stmt 1 view .LVU177
.LBB152:
	.loc 1 21 5 view .LVU178
	.loc 1 22 5 view .LVU179
	.loc 1 22 28 discriminator 1 view .LVU180
@ platform.c:22:     for (shift = 28; shift >= 0; shift -= 4) {
	.loc 1 22 16 is_stmt 0 view .LVU181
	mov	ip, #28	@ shift,
.LVL47:
.L66:
.LBB150:
	.loc 1 23 9 is_stmt 1 view .LVU182
@ platform.c:23:         uint32_t digit = (n >> shift) & 15U;
	.loc 1 23 29 is_stmt 0 view .LVU183
	lsr	r3, r4, ip	@ tmp183, boot_sctlr_before.2_1, shift
@ platform.c:23:         uint32_t digit = (n >> shift) & 15U;
	.loc 1 23 18 view .LVU184
	and	r0, r3, #15	@ digit, tmp183,
.LVL48:
	.loc 1 24 9 is_stmt 1 view .LVU185
	cmp	r0, #9	@ digit,
@ platform.c:24:         serial_char((unsigned char)(digit < 10 ? '0' + digit : 'a' + digit - 10));
	.loc 1 24 54 is_stmt 0 discriminator 1 view .LVU186
	mov	r3, r0	@ _58, digit
@ platform.c:24:         serial_char((unsigned char)(digit < 10 ? '0' + digit : 'a' + digit - 10));
	.loc 1 24 9 discriminator 1 view .LVU187
	ite	ls
	addls	r0, r0, #48	@ iftmp.1_63, _58,
.LVL49:
@ platform.c:24:         serial_char((unsigned char)(digit < 10 ? '0' + digit : 'a' + digit - 10));
	.loc 1 24 9 discriminator 2 view .LVU188
	addhi	r0, r3, #87	@ iftmp.1_63, _58,
.LVL50:
.LBB148:
.LBI144:
	.loc 1 9 13 is_stmt 1 view .LVU189
.LBB146:
	.loc 1 11 5 view .LVU190
.L65:
	.loc 1 11 86 discriminator 1 view .LVU191
	.loc 1 11 78 discriminator 1 view .LVU192
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU193
	ldr	r3, [r2, #20]	@ _66, MEM[(volatile uint32_t *)1155567636B]
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 78 discriminator 1 view .LVU194
	lsls	r6, r3, #26	@, _66,
	bpl	.L65		@,
	.loc 1 12 5 is_stmt 1 view .LVU195
.LBE146:
.LBE148:
.LBE150:
@ platform.c:22:     for (shift = 28; shift >= 0; shift -= 4) {
	.loc 1 22 40 is_stmt 0 discriminator 2 view .LVU196
	sub	ip, ip, #4	@ shift, shift,
.LVL51:
.LBB151:
.LBB149:
.LBB147:
@ platform.c:12:     REG(UART0) = c;
	.loc 1 12 54 view .LVU197
	str	r0, [r2]	@ iftmp.1_63, MEM[(volatile uint32_t *)1155567616B]
.LVL52:
	.loc 1 12 54 view .LVU198
.LBE147:
.LBE149:
.LBE151:
	.loc 1 22 40 is_stmt 1 discriminator 2 view .LVU199
	.loc 1 22 28 discriminator 1 view .LVU200
	cmn	ip, #4	@ shift,
	bne	.L66		@,
	movw	r4, #:lower16:.LC5	@ ivtmp.130,
.LVL53:
	.loc 1 22 28 is_stmt 0 discriminator 1 view .LVU201
.LBE152:
.LBE153:
.LBB154:
.LBB155:
.LBB156:
.LBB157:
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 discriminator 1 view .LVU202
	mov	r2, #36864	@ tmp189,
	movt	r4, #:upper16:.LC5	@ ivtmp.130,
	movt	r2, 17632	@ tmp189,
.LBE157:
.LBE156:
@ platform.c:17:     while (*s) serial_char((unsigned char)*s++);
	.loc 1 17 12 discriminator 1 view .LVU203
	movs	r0, #32	@ _56,
.LVL54:
.L67:
.LBB159:
.LBB158:
	.loc 1 11 86 is_stmt 1 discriminator 1 view .LVU204
	.loc 1 11 78 discriminator 1 view .LVU205
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU206
	ldr	r3, [r2, #20]	@ _54, MEM[(volatile uint32_t *)1155567636B]
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 78 discriminator 1 view .LVU207
	lsls	r5, r3, #26	@, _54,
	bpl	.L67		@,
	.loc 1 12 5 is_stmt 1 view .LVU208
@ platform.c:12:     REG(UART0) = c;
	.loc 1 12 54 is_stmt 0 view .LVU209
	str	r0, [r2]	@ _56, MEM[(volatile uint32_t *)1155567616B]
.LVL55:
	.loc 1 12 54 view .LVU210
.LBE158:
.LBE159:
	.loc 1 17 12 is_stmt 1 discriminator 1 view .LVU211
	ldrb	r0, [r4, #1]!	@ zero_extendqisi2	@ _56, MEM[(const char *)_59]
	cmp	r0, #0	@ _56
	bne	.L67	@
.LBE155:
.LBE154:
.LBB160:
.LBB161:
.LBB162:
.LBB163:
.LBB164:
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU212
	mov	r2, #36864	@ tmp195,
	movt	r2, 17632	@ tmp195,
.LBE164:
.LBE163:
.LBE162:
@ platform.c:22:     for (shift = 28; shift >= 0; shift -= 4) {
	.loc 1 22 16 view .LVU213
	mov	ip, #28	@ shift,
.LVL56:
.L72:
.LBB169:
	.loc 1 23 9 is_stmt 1 view .LVU214
@ platform.c:23:         uint32_t digit = (n >> shift) & 15U;
	.loc 1 23 29 is_stmt 0 view .LVU215
	lsr	r3, r1, ip	@ tmp192, sctlr, shift
@ platform.c:23:         uint32_t digit = (n >> shift) & 15U;
	.loc 1 23 18 view .LVU216
	and	r0, r3, #15	@ digit, tmp192,
.LVL57:
	.loc 1 24 9 is_stmt 1 view .LVU217
	cmp	r0, #9	@ digit,
@ platform.c:24:         serial_char((unsigned char)(digit < 10 ? '0' + digit : 'a' + digit - 10));
	.loc 1 24 54 is_stmt 0 discriminator 1 view .LVU218
	mov	r3, r0	@ _8, digit
@ platform.c:24:         serial_char((unsigned char)(digit < 10 ? '0' + digit : 'a' + digit - 10));
	.loc 1 24 9 discriminator 1 view .LVU219
	ite	ls
	addls	r0, r0, #48	@ iftmp.1_44, _8,
.LVL58:
@ platform.c:24:         serial_char((unsigned char)(digit < 10 ? '0' + digit : 'a' + digit - 10));
	.loc 1 24 9 discriminator 2 view .LVU220
	addhi	r0, r3, #87	@ iftmp.1_44, _8,
.LVL59:
.LBB167:
.LBI163:
	.loc 1 9 13 is_stmt 1 view .LVU221
.LBB165:
	.loc 1 11 5 view .LVU222
.L71:
	.loc 1 11 86 discriminator 1 view .LVU223
	.loc 1 11 78 discriminator 1 view .LVU224
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU225
	ldr	r3, [r2, #20]	@ _47, MEM[(volatile uint32_t *)1155567636B]
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 78 discriminator 1 view .LVU226
	lsls	r4, r3, #26	@, _47,
	bpl	.L71		@,
	.loc 1 12 5 is_stmt 1 view .LVU227
.LBE165:
.LBE167:
.LBE169:
@ platform.c:22:     for (shift = 28; shift >= 0; shift -= 4) {
	.loc 1 22 40 is_stmt 0 discriminator 2 view .LVU228
	sub	ip, ip, #4	@ shift, shift,
.LVL60:
.LBB170:
.LBB168:
.LBB166:
@ platform.c:12:     REG(UART0) = c;
	.loc 1 12 54 view .LVU229
	str	r0, [r2]	@ iftmp.1_44, MEM[(volatile uint32_t *)1155567616B]
.LVL61:
	.loc 1 12 54 view .LVU230
.LBE166:
.LBE168:
.LBE170:
	.loc 1 22 40 is_stmt 1 discriminator 2 view .LVU231
	.loc 1 22 28 discriminator 1 view .LVU232
	cmn	ip, #4	@ shift,
	bne	.L72		@,
	movw	ip, #:lower16:.LC1	@ ivtmp.96,
.LVL62:
	.loc 1 22 28 is_stmt 0 discriminator 1 view .LVU233
	movt	ip, #:upper16:.LC1	@ ivtmp.96,
.LBE161:
.LBE160:
.LBB172:
.LBB173:
.LBB174:
.LBB175:
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 discriminator 1 view .LVU234
	mov	r2, #36864	@ tmp198,
	movt	r2, 17632	@ tmp198,
.LBE175:
.LBE174:
.LBE173:
.LBE172:
.LBB179:
.LBB171:
@ platform.c:22:     for (shift = 28; shift >= 0; shift -= 4) {
	.loc 1 22 28 discriminator 1 view .LVU235
	mov	r0, ip	@ ivtmp.118, ivtmp.96
.LBE171:
.LBE179:
.LBB180:
.LBB178:
@ platform.c:17:     while (*s) serial_char((unsigned char)*s++);
	.loc 1 17 12 discriminator 1 view .LVU236
	movs	r4, #13	@ _37,
.LVL63:
.L73:
.LBB177:
.LBB176:
	.loc 1 11 86 is_stmt 1 discriminator 1 view .LVU237
	.loc 1 11 78 discriminator 1 view .LVU238
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU239
	ldr	r3, [r2, #20]	@ _35, MEM[(volatile uint32_t *)1155567636B]
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 78 discriminator 1 view .LVU240
	lsls	r3, r3, #26	@, _35,
	bpl	.L73		@,
	.loc 1 12 5 is_stmt 1 view .LVU241
@ platform.c:12:     REG(UART0) = c;
	.loc 1 12 54 is_stmt 0 view .LVU242
	str	r4, [r2]	@ _37, MEM[(volatile uint32_t *)1155567616B]
.LVL64:
	.loc 1 12 54 view .LVU243
.LBE176:
.LBE177:
	.loc 1 17 12 is_stmt 1 discriminator 1 view .LVU244
	ldrb	r4, [r0, #1]!	@ zero_extendqisi2	@ _37, MEM[(const char *)_40]
	cmp	r4, #0	@ _37
	bne	.L73	@
.LVL65:
	.loc 1 17 12 is_stmt 0 discriminator 1 view .LVU245
.LBE178:
.LBE180:
	.loc 1 49 5 is_stmt 1 view .LVU246
@ platform.c:49:     if ((sctlr & ((1U << 0) | (1U << 2) | (1U << 12))) != 0U) {
	.loc 1 49 16 is_stmt 0 view .LVU247
	movw	r3, #4101	@ tmp201,
@ platform.c:49:     if ((sctlr & ((1U << 0) | (1U << 2) | (1U << 12))) != 0U) {
	.loc 1 49 8 view .LVU248
	tst	r1, r3	@ sctlr, tmp201
	beq	.L75		@,
	movw	r4, #:lower16:.LC6	@ ivtmp.108,
.LBB181:
.LBB182:
.LBB183:
.LBB184:
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 discriminator 1 view .LVU249
	mov	r2, #36864	@ tmp203,
	movt	r4, #:upper16:.LC6	@ ivtmp.108,
	movt	r2, 17632	@ tmp203,
.LBE184:
.LBE183:
@ platform.c:17:     while (*s) serial_char((unsigned char)*s++);
	.loc 1 17 12 discriminator 1 view .LVU250
	movs	r0, #80	@ _101,
.L76:
.LBB186:
.LBB185:
	.loc 1 11 86 is_stmt 1 discriminator 1 view .LVU251
	.loc 1 11 78 discriminator 1 view .LVU252
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU253
	ldr	r3, [r2, #20]	@ _99, MEM[(volatile uint32_t *)1155567636B]
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 78 discriminator 1 view .LVU254
	lsls	r7, r3, #26	@, _99,
	bpl	.L76		@,
	.loc 1 12 5 is_stmt 1 view .LVU255
@ platform.c:12:     REG(UART0) = c;
	.loc 1 12 54 is_stmt 0 view .LVU256
	str	r0, [r2]	@ _101, MEM[(volatile uint32_t *)1155567616B]
.LVL66:
	.loc 1 12 54 view .LVU257
.LBE185:
.LBE186:
	.loc 1 17 12 is_stmt 1 discriminator 1 view .LVU258
	ldrb	r0, [r4, #1]!	@ zero_extendqisi2	@ _101, MEM[(const char *)_78]
	cmp	r0, #0	@ _101
	bne	.L76	@
.LBE182:
.LBE181:
.LBB187:
.LBB188:
.LBB189:
.LBB190:
.LBB191:
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU259
	mov	r2, #36864	@ tmp209,
	movt	r2, 17632	@ tmp209,
.LBE191:
.LBE190:
.LBE189:
@ platform.c:22:     for (shift = 28; shift >= 0; shift -= 4) {
	.loc 1 22 16 view .LVU260
	movs	r4, #28	@ shift,
.LVL67:
.L81:
.LBB196:
	.loc 1 23 9 is_stmt 1 view .LVU261
@ platform.c:23:         uint32_t digit = (n >> shift) & 15U;
	.loc 1 23 29 is_stmt 0 view .LVU262
	lsr	r3, r1, r4	@ tmp206, sctlr, shift
@ platform.c:23:         uint32_t digit = (n >> shift) & 15U;
	.loc 1 23 18 view .LVU263
	and	r0, r3, #15	@ digit, tmp206,
.LVL68:
	.loc 1 24 9 is_stmt 1 view .LVU264
	cmp	r0, #9	@ digit,
@ platform.c:24:         serial_char((unsigned char)(digit < 10 ? '0' + digit : 'a' + digit - 10));
	.loc 1 24 54 is_stmt 0 discriminator 1 view .LVU265
	mov	r3, r0	@ _129, digit
@ platform.c:24:         serial_char((unsigned char)(digit < 10 ? '0' + digit : 'a' + digit - 10));
	.loc 1 24 9 discriminator 1 view .LVU266
	ite	ls
	addls	r0, r0, #48	@ iftmp.1_89, _129,
.LVL69:
@ platform.c:24:         serial_char((unsigned char)(digit < 10 ? '0' + digit : 'a' + digit - 10));
	.loc 1 24 9 discriminator 2 view .LVU267
	addhi	r0, r3, #87	@ iftmp.1_89, _129,
.LVL70:
.LBB194:
.LBI190:
	.loc 1 9 13 is_stmt 1 view .LVU268
.LBB192:
	.loc 1 11 5 view .LVU269
.L80:
	.loc 1 11 86 discriminator 1 view .LVU270
	.loc 1 11 78 discriminator 1 view .LVU271
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU272
	ldr	r3, [r2, #20]	@ _92, MEM[(volatile uint32_t *)1155567636B]
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 78 discriminator 1 view .LVU273
	lsls	r6, r3, #26	@, _92,
	bpl	.L80		@,
	.loc 1 12 5 is_stmt 1 view .LVU274
.LBE192:
.LBE194:
.LBE196:
@ platform.c:22:     for (shift = 28; shift >= 0; shift -= 4) {
	.loc 1 22 40 is_stmt 0 discriminator 2 view .LVU275
	subs	r4, r4, #4	@ shift, shift,
.LVL71:
.LBB197:
.LBB195:
.LBB193:
@ platform.c:12:     REG(UART0) = c;
	.loc 1 12 54 view .LVU276
	str	r0, [r2]	@ iftmp.1_89, MEM[(volatile uint32_t *)1155567616B]
.LVL72:
	.loc 1 12 54 view .LVU277
.LBE193:
.LBE195:
.LBE197:
	.loc 1 22 40 is_stmt 1 discriminator 2 view .LVU278
	.loc 1 22 28 discriminator 1 view .LVU279
	adds	r5, r4, #4	@, shift,
	bne	.L81		@,
.LVL73:
	.loc 1 22 28 is_stmt 0 discriminator 1 view .LVU280
.LBE188:
.LBE187:
.LBB198:
.LBB199:
.LBB200:
.LBB201:
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 discriminator 1 view .LVU281
	mov	r2, #36864	@ tmp212,
	movt	r2, 17632	@ tmp212,
.LBE201:
.LBE200:
@ platform.c:17:     while (*s) serial_char((unsigned char)*s++);
	.loc 1 17 12 discriminator 1 view .LVU282
	movs	r1, #13	@ _82,
.LVL74:
.L82:
.LBB203:
.LBB202:
	.loc 1 11 86 is_stmt 1 discriminator 1 view .LVU283
	.loc 1 11 78 discriminator 1 view .LVU284
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU285
	ldr	r3, [r2, #20]	@ _80, MEM[(volatile uint32_t *)1155567636B]
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 78 discriminator 1 view .LVU286
	lsls	r0, r3, #26	@, _80,
	bpl	.L82		@,
	.loc 1 12 5 is_stmt 1 view .LVU287
@ platform.c:12:     REG(UART0) = c;
	.loc 1 12 54 is_stmt 0 view .LVU288
	str	r1, [r2]	@ _82, MEM[(volatile uint32_t *)1155567616B]
.LVL75:
	.loc 1 12 54 view .LVU289
.LBE202:
.LBE203:
	.loc 1 17 12 is_stmt 1 discriminator 1 view .LVU290
	ldrb	r1, [ip, #1]!	@ zero_extendqisi2	@ _82, MEM[(const char *)_119]
	cmp	r1, #0	@ _82
	bne	.L82	@
.LVL76:
.L84:
	.loc 1 17 12 is_stmt 0 discriminator 1 view .LVU291
.LBE199:
.LBE198:
	.loc 1 52 9 is_stmt 1 view .LVU292
	.loc 1 52 19 view .LVU293
	.loc 1 52 9 view .LVU294
	.loc 1 52 9 view .LVU295
	.loc 1 52 19 view .LVU296
	.loc 1 52 9 view .LVU297
	b	.L84		@
.LVL77:
.L75:
	.loc 1 55 5 view .LVU298
@ platform.c:56:     REG(0x44e35048U) = 0xaaaaU;
	.loc 1 56 54 is_stmt 0 view .LVU299
	mov	r5, #20480	@ tmp216,
	movt	r5, 17635	@ tmp216,
@ platform.c:55:     require_clear(0x44e35034U, 0x10U);
	.loc 1 55 5 view .LVU300
	movs	r1, #16	@,
.LVL78:
	.loc 1 55 5 view .LVU301
	movw	r0, #20532	@,
	movt	r0, 17635	@,
@ platform.c:62:     REG(0x44e00504U) = 1U;
	.loc 1 62 54 view .LVU302
	movs	r6, #1	@ tmp223,
@ platform.c:55:     require_clear(0x44e35034U, 0x10U);
	.loc 1 55 5 view .LVU303
	bl	require_clear		@
.LVL79:
	.loc 1 56 5 is_stmt 1 view .LVU304
@ platform.c:56:     REG(0x44e35048U) = 0xaaaaU;
	.loc 1 56 54 is_stmt 0 view .LVU305
	movw	r3, #43690	@ tmp217,
@ platform.c:57:     require_clear(0x44e35034U, 0x10U);
	.loc 1 57 5 view .LVU306
	movs	r1, #16	@,
@ platform.c:56:     REG(0x44e35048U) = 0xaaaaU;
	.loc 1 56 54 view .LVU307
	str	r3, [r5, #72]	@ tmp217, MEM[(volatile uint32_t *)1155747912B]
	.loc 1 57 5 is_stmt 1 view .LVU308
	movw	r0, #20532	@,
	movt	r0, 17635	@,
	bl	require_clear		@
.LVL80:
	.loc 1 58 5 view .LVU309
@ platform.c:58:     REG(0x44e35048U) = 0x5555U;
	.loc 1 58 54 is_stmt 0 view .LVU310
	movw	r3, #21845	@ tmp220,
@ platform.c:59:     require_clear(0x44e35034U, 0x10U);
	.loc 1 59 5 view .LVU311
	movs	r1, #16	@,
@ platform.c:58:     REG(0x44e35048U) = 0x5555U;
	.loc 1 58 54 view .LVU312
	str	r3, [r5, #72]	@ tmp220, MEM[(volatile uint32_t *)1155747912B]
	.loc 1 59 5 is_stmt 1 view .LVU313
	movw	r0, #20532	@,
	movt	r0, 17635	@,
	bl	require_clear		@
.LVL81:
	.loc 1 62 5 view .LVU314
@ platform.c:62:     REG(0x44e00504U) = 1U;
	.loc 1 62 54 is_stmt 0 view .LVU315
	movs	r3, #0	@ tmp222,
	movt	r3, 17632	@ tmp222,
@ platform.c:63:     REG(0x44e0007cU) = 2U;
	.loc 1 63 54 view .LVU316
	movs	r7, #2	@ tmp225,
@ platform.c:64:     require_clear(0x44e0007cU, 0x30000U);
	.loc 1 64 5 view .LVU317
	mov	r1, #196608	@,
	movs	r0, #124	@,
@ platform.c:62:     REG(0x44e00504U) = 1U;
	.loc 1 62 54 view .LVU318
	str	r6, [r3, #1284]	@ tmp223, MEM[(volatile uint32_t *)1155532036B]
	.loc 1 63 5 is_stmt 1 view .LVU319
@ platform.c:64:     require_clear(0x44e0007cU, 0x30000U);
	.loc 1 64 5 is_stmt 0 view .LVU320
	movt	r0, 17632	@,
@ platform.c:63:     REG(0x44e0007cU) = 2U;
	.loc 1 63 54 view .LVU321
	str	r7, [r3, #124]	@ tmp225, MEM[(volatile uint32_t *)1155530876B]
	.loc 1 64 5 is_stmt 1 view .LVU322
@ platform.c:66:     REG(TIMER7 + 0x38U) = 0;
	.loc 1 66 62 is_stmt 0 view .LVU323
	mov	r5, #40960	@ tmp228,
	movt	r5, 18436	@ tmp228,
@ platform.c:64:     require_clear(0x44e0007cU, 0x30000U);
	.loc 1 64 5 view .LVU324
	bl	require_clear		@
.LVL82:
	.loc 1 65 5 is_stmt 1 view .LVU325
	mov	r1, r6	@, tmp223
	movw	r0, #41032	@,
	movt	r0, 18436	@,
	bl	require_clear		@
.LVL83:
	.loc 1 66 5 view .LVU326
@ platform.c:67:     require_clear(TIMER7 + 0x48U, 1U);
	.loc 1 67 5 is_stmt 0 view .LVU327
	mov	r1, r6	@, tmp223
@ platform.c:66:     REG(TIMER7 + 0x38U) = 0;
	.loc 1 66 62 view .LVU328
	str	r4, [r5, #56]	@ _37, MEM[(volatile uint32_t *)1208262712B]
	.loc 1 67 5 is_stmt 1 view .LVU329
	movw	r0, #41032	@,
	movt	r0, 18436	@,
	bl	require_clear		@
.LVL84:
	.loc 1 68 5 view .LVU330
@ platform.c:69:     require_clear(TIMER7 + 0x48U, 4U);
	.loc 1 69 5 is_stmt 0 view .LVU331
	movs	r1, #4	@,
@ platform.c:68:     REG(TIMER7 + 0x40U) = 0;
	.loc 1 68 62 view .LVU332
	str	r4, [r5, #64]	@ _37, MEM[(volatile uint32_t *)1208262720B]
	.loc 1 69 5 is_stmt 1 view .LVU333
	movw	r0, #41032	@,
	movt	r0, 18436	@,
	bl	require_clear		@
.LVL85:
	.loc 1 70 5 view .LVU334
@ platform.c:71:     require_clear(TIMER7 + 0x48U, 2U);
	.loc 1 71 5 is_stmt 0 view .LVU335
	mov	r1, r7	@, tmp225
@ platform.c:70:     REG(TIMER7 + 0x3cU) = 0;
	.loc 1 70 62 view .LVU336
	str	r4, [r5, #60]	@ _37, MEM[(volatile uint32_t *)1208262716B]
	.loc 1 71 5 is_stmt 1 view .LVU337
	movw	r0, #41032	@,
	movt	r0, 18436	@,
	bl	require_clear		@
.LVL86:
	.loc 1 72 5 view .LVU338
@ platform.c:72:     REG(TIMER7 + 0x38U) = 3U;
	.loc 1 72 62 is_stmt 0 view .LVU339
	movs	r3, #3	@ tmp238,
@ platform.c:73:     require_clear(TIMER7 + 0x48U, 1U);
	.loc 1 73 5 view .LVU340
	mov	r1, r6	@, tmp223
@ platform.c:72:     REG(TIMER7 + 0x38U) = 3U;
	.loc 1 72 62 view .LVU341
	str	r3, [r5, #56]	@ tmp238, MEM[(volatile uint32_t *)1208262712B]
	.loc 1 73 5 is_stmt 1 view .LVU342
	movw	r0, #41032	@,
	movt	r0, 18436	@,
	bl	require_clear		@
.LVL87:
	.loc 1 74 5 view .LVU343
@ platform.c:74:     last_ticks = REG(TIMER7 + 0x3cU);
	.loc 1 74 19 is_stmt 0 view .LVU344
	ldr	r4, [r5, #60]	@ _3, MEM[(volatile uint32_t *)1208262716B]
@ platform.c:74:     last_ticks = REG(TIMER7 + 0x3cU);
	.loc 1 74 16 view .LVU345
	movw	r3, #:lower16:last_ticks	@ tmp241,
	movw	r0, #:lower16:.LC7	@ ivtmp.113,
	movt	r3, #:upper16:last_ticks	@ tmp241,
.LBB204:
.LBB205:
.LBB206:
.LBB207:
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 discriminator 1 view .LVU346
	mov	r2, #36864	@ tmp242,
	movt	r0, #:upper16:.LC7	@ ivtmp.113,
	movt	r2, 17632	@ tmp242,
.LBE207:
.LBE206:
@ platform.c:17:     while (*s) serial_char((unsigned char)*s++);
	.loc 1 17 12 discriminator 1 view .LVU347
	movs	r1, #87	@ _108,
.LBE205:
.LBE204:
@ platform.c:74:     last_ticks = REG(TIMER7 + 0x3cU);
	.loc 1 74 16 view .LVU348
	str	r4, [r3]	@ _3, last_ticks
	.loc 1 75 5 is_stmt 1 view .LVU349
.LVL88:
.LBB211:
.LBI204:
	.loc 1 14 6 view .LVU350
.LBB210:
	.loc 1 16 5 view .LVU351
	.loc 1 17 12 discriminator 1 view .LVU352
.L85:
.LBB209:
.LBB208:
	.loc 1 11 86 discriminator 1 view .LVU353
	.loc 1 11 78 discriminator 1 view .LVU354
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 14 is_stmt 0 discriminator 1 view .LVU355
	ldr	r3, [r2, #20]	@ _106, MEM[(volatile uint32_t *)1155567636B]
@ platform.c:11:     while ((REG(UART0 + 0x14) & 0x20U) == 0U) {}
	.loc 1 11 78 discriminator 1 view .LVU356
	lsls	r3, r3, #26	@, _106,
	bpl	.L85		@,
	.loc 1 12 5 is_stmt 1 view .LVU357
@ platform.c:12:     REG(UART0) = c;
	.loc 1 12 54 is_stmt 0 view .LVU358
	str	r1, [r2]	@ _108, MEM[(volatile uint32_t *)1155567616B]
.LVL89:
	.loc 1 12 54 view .LVU359
.LBE208:
.LBE209:
	.loc 1 17 12 is_stmt 1 discriminator 1 view .LVU360
	ldrb	r1, [r0, #1]!	@ zero_extendqisi2	@ _108, MEM[(const char *)_97]
	cmp	r1, #0	@ _108
	bne	.L85	@
.LBE210:
.LBE211:
@ platform.c:76: }
	.loc 1 76 1 is_stmt 0 view .LVU361
	pop	{r3, r4, r5, r6, r7, pc}	@
	.cfi_endproc
.LFE5:
	.size	platform_init, .-platform_init
	.section	.text.millis,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	millis
	.syntax unified
	.thumb
	.thumb_func
	.type	millis, %function
millis:
.LFB6:
	.loc 1 78 1 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.loc 1 79 5 view .LVU363
@ platform.c:79:     uint32_t now = REG(TIMER7 + 0x3cU);
	.loc 1 79 14 is_stmt 0 view .LVU364
	mov	r3, #40960	@ tmp123,
@ platform.c:82:     remainder_ticks += ticks;
	.loc 1 82 21 view .LVU365
	movw	r2, #:lower16:remainder_ticks	@ tmp126,
@ platform.c:79:     uint32_t now = REG(TIMER7 + 0x3cU);
	.loc 1 79 14 view .LVU366
	movt	r3, 18436	@ tmp123,
@ platform.c:82:     remainder_ticks += ticks;
	.loc 1 82 21 view .LVU367
	movt	r2, #:upper16:remainder_ticks	@ tmp126,
@ platform.c:80:     uint32_t ticks = now - last_ticks;
	.loc 1 80 26 view .LVU368
	movw	r1, #:lower16:last_ticks	@ tmp124,
	movt	r1, #:upper16:last_ticks	@ tmp124,
@ platform.c:78: {
	.loc 1 78 1 view .LVU369
	push	{r4}	@
	.cfi_def_cfa_offset 4
	.cfi_offset 4, -4
@ platform.c:79:     uint32_t now = REG(TIMER7 + 0x3cU);
	.loc 1 79 14 view .LVU370
	ldr	r4, [r3, #60]	@ now, MEM[(volatile uint32_t *)1208262716B]
.LVL90:
	.loc 1 80 5 is_stmt 1 view .LVU371
@ platform.c:82:     remainder_ticks += ticks;
	.loc 1 82 21 is_stmt 0 view .LVU372
	ldr	r3, [r2]	@ remainder_ticks, remainder_ticks
@ platform.c:80:     uint32_t ticks = now - last_ticks;
	.loc 1 80 26 view .LVU373
	ldr	r0, [r1]	@ last_ticks.5_1, last_ticks
.LVL91:
	.loc 1 81 5 is_stmt 1 view .LVU374
@ platform.c:82:     remainder_ticks += ticks;
	.loc 1 82 21 is_stmt 0 view .LVU375
	add	r3, r3, r4	@ tmp127, now
@ platform.c:81:     last_ticks = now;
	.loc 1 81 16 view .LVU376
	str	r4, [r1]	@ now, last_ticks
	.loc 1 82 5 is_stmt 1 view .LVU377
	.loc 1 83 5 view .LVU378
@ platform.c:82:     remainder_ticks += ticks;
	.loc 1 82 21 is_stmt 0 view .LVU379
	subs	r3, r3, r0	@ _3, tmp127, last_ticks.5_1
@ platform.c:83:     milliseconds += remainder_ticks / 24000U;
	.loc 1 83 37 view .LVU380
	movw	r0, #6641	@ tmp131,
.LVL92:
	.loc 1 83 37 view .LVU381
	movt	r0, 1398	@ tmp131,
@ platform.c:86: }
	.loc 1 86 1 view .LVU382
	pop	{r4}		@
	.cfi_restore 4
	.cfi_def_cfa_offset 0
.LVL93:
@ platform.c:83:     milliseconds += remainder_ticks / 24000U;
	.loc 1 83 37 view .LVU383
	umull	r1, r0, r0, r3	@ tmp143, tmp130, tmp131, _3
@ platform.c:84:     remainder_ticks %= 24000U;
	.loc 1 84 21 view .LVU384
	movw	r1, #24000	@ tmp140,
@ platform.c:83:     milliseconds += remainder_ticks / 24000U;
	.loc 1 83 37 view .LVU385
	lsrs	r0, r0, #9	@ tmp129, tmp130,
@ platform.c:84:     remainder_ticks %= 24000U;
	.loc 1 84 21 view .LVU386
	mls	r3, r1, r0, r3	@ tmp141, tmp140, tmp129, _3
	str	r3, [r2]	@ tmp141, remainder_ticks
@ platform.c:83:     milliseconds += remainder_ticks / 24000U;
	.loc 1 83 18 view .LVU387
	movw	r3, #:lower16:milliseconds	@ tmp132,
	movt	r3, #:upper16:milliseconds	@ tmp132,
	ldr	r2, [r3]	@ milliseconds, milliseconds
	add	r0, r0, r2	@ <retval>, milliseconds
	str	r0, [r3]	@ <retval>, milliseconds
	.loc 1 84 5 is_stmt 1 view .LVU388
	.loc 1 85 5 view .LVU389
@ platform.c:86: }
	.loc 1 86 1 is_stmt 0 view .LVU390
	bx	lr	@
	.cfi_endproc
.LFE6:
	.size	millis, .-millis
	.section	.text.tim_delay,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	tim_delay
	.syntax unified
	.thumb
	.thumb_func
	.type	tim_delay, %function
tim_delay:
.LVL94:
.LFB7:
	.loc 1 88 1 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 89 5 view .LVU392
.LBB216:
.LBI216:
	.loc 1 77 10 view .LVU393
.LBB217:
	.loc 1 79 5 view .LVU394
.LBE217:
.LBE216:
@ platform.c:88: {
	.loc 1 88 1 is_stmt 0 view .LVU395
	push	{r4, r5, r6, r7, r8, r9, r10, lr}	@
	.cfi_def_cfa_offset 32
	.cfi_offset 4, -32
	.cfi_offset 5, -28
	.cfi_offset 6, -24
	.cfi_offset 7, -20
	.cfi_offset 8, -16
	.cfi_offset 9, -12
	.cfi_offset 10, -8
	.cfi_offset 14, -4
.LBB220:
.LBB218:
@ platform.c:79:     uint32_t now = REG(TIMER7 + 0x3cU);
	.loc 1 79 14 view .LVU396
	mov	r7, #40960	@ tmp130,
@ platform.c:82:     remainder_ticks += ticks;
	.loc 1 82 21 view .LVU397
	movw	lr, #:lower16:remainder_ticks	@ tmp162,
@ platform.c:79:     uint32_t now = REG(TIMER7 + 0x3cU);
	.loc 1 79 14 view .LVU398
	movt	r7, 18436	@ tmp130,
@ platform.c:82:     remainder_ticks += ticks;
	.loc 1 82 21 view .LVU399
	movt	lr, #:upper16:remainder_ticks	@ tmp162,
@ platform.c:80:     uint32_t ticks = now - last_ticks;
	.loc 1 80 26 view .LVU400
	movw	r5, #:lower16:last_ticks	@ tmp161,
	movt	r5, #:upper16:last_ticks	@ tmp161,
@ platform.c:79:     uint32_t now = REG(TIMER7 + 0x3cU);
	.loc 1 79 14 view .LVU401
	ldr	r1, [r7, #60]	@ now, MEM[(volatile uint32_t *)1208262716B]
.LVL95:
	.loc 1 80 5 is_stmt 1 view .LVU402
@ platform.c:82:     remainder_ticks += ticks;
	.loc 1 82 21 is_stmt 0 view .LVU403
	ldr	r3, [lr]	@ remainder_ticks, remainder_ticks
@ platform.c:83:     milliseconds += remainder_ticks / 24000U;
	.loc 1 83 37 view .LVU404
	movw	r6, #6641	@ tmp138,
@ platform.c:80:     uint32_t ticks = now - last_ticks;
	.loc 1 80 26 view .LVU405
	ldr	r2, [r5]	@ last_ticks.5_10, last_ticks
.LVL96:
	.loc 1 81 5 is_stmt 1 view .LVU406
@ platform.c:83:     milliseconds += remainder_ticks / 24000U;
	.loc 1 83 37 is_stmt 0 view .LVU407
	movt	r6, 1398	@ tmp138,
@ platform.c:82:     remainder_ticks += ticks;
	.loc 1 82 21 view .LVU408
	add	r3, r3, r1	@ tmp134, now
@ platform.c:83:     milliseconds += remainder_ticks / 24000U;
	.loc 1 83 18 view .LVU409
	movw	ip, #:lower16:milliseconds	@ tmp160,
@ platform.c:82:     remainder_ticks += ticks;
	.loc 1 82 21 view .LVU410
	subs	r3, r3, r2	@ _13, tmp134, last_ticks.5_10
@ platform.c:83:     milliseconds += remainder_ticks / 24000U;
	.loc 1 83 18 view .LVU411
	movt	ip, #:upper16:milliseconds	@ tmp160,
@ platform.c:84:     remainder_ticks %= 24000U;
	.loc 1 84 21 view .LVU412
	movw	r8, #24000	@ tmp145,
@ platform.c:81:     last_ticks = now;
	.loc 1 81 16 view .LVU413
	str	r1, [r5]	@ now, last_ticks
	.loc 1 82 5 is_stmt 1 view .LVU414
	.loc 1 83 5 view .LVU415
@ platform.c:83:     milliseconds += remainder_ticks / 24000U;
	.loc 1 83 37 is_stmt 0 view .LVU416
	umull	r2, r9, r6, r3	@ tmp164, tmp137, tmp138, _13
.LVL97:
@ platform.c:83:     milliseconds += remainder_ticks / 24000U;
	.loc 1 83 18 view .LVU417
	ldr	r2, [ip]	@ milliseconds, milliseconds
@ platform.c:83:     milliseconds += remainder_ticks / 24000U;
	.loc 1 83 37 view .LVU418
	lsr	r9, r9, #9	@ tmp136, tmp137,
@ platform.c:84:     remainder_ticks %= 24000U;
	.loc 1 84 21 view .LVU419
	mls	r3, r8, r9, r3	@ prephitmp_6, tmp145, tmp136, _13
@ platform.c:83:     milliseconds += remainder_ticks / 24000U;
	.loc 1 83 18 view .LVU420
	add	r9, r9, r2	@ _16, milliseconds
	str	r9, [ip]	@ _16, milliseconds
	.loc 1 84 5 is_stmt 1 view .LVU421
	.loc 1 85 5 view .LVU422
.LVL98:
	.loc 1 85 5 is_stmt 0 view .LVU423
.LBE218:
.LBE220:
	.loc 1 90 5 is_stmt 1 view .LVU424
@ platform.c:90:     while ((uint32_t)(millis() - start) < ms) {}
	.loc 1 90 11 is_stmt 0 view .LVU425
	mov	r4, r9	@ prephitmp_11, _16
.LBB221:
.LBB219:
@ platform.c:84:     remainder_ticks %= 24000U;
	.loc 1 84 21 view .LVU426
	str	r3, [lr]	@ prephitmp_6, remainder_ticks
.L118:
	.loc 1 84 21 view .LVU427
.LBE219:
.LBE221:
	.loc 1 90 48 is_stmt 1 discriminator 1 view .LVU428
	.loc 1 90 41 discriminator 1 view .LVU429
.LBB222:
.LBI222:
	.loc 1 77 10 view .LVU430
.LBB223:
	.loc 1 79 5 view .LVU431
	mov	r2, r1	@ prephitmp_40, now
@ platform.c:79:     uint32_t now = REG(TIMER7 + 0x3cU);
	.loc 1 79 14 is_stmt 0 view .LVU432
	ldr	r1, [r7, #60]	@ now, MEM[(volatile uint32_t *)1208262716B]
.LVL99:
	.loc 1 80 5 is_stmt 1 view .LVU433
	.loc 1 81 5 view .LVU434
@ platform.c:82:     remainder_ticks += ticks;
	.loc 1 82 21 is_stmt 0 view .LVU435
	add	r3, r3, r1	@ tmp149, now
	subs	r3, r3, r2	@ _22, tmp149, prephitmp_40
@ platform.c:81:     last_ticks = now;
	.loc 1 81 16 view .LVU436
	str	r1, [r5]	@ now, last_ticks
.LVL100:
	.loc 1 82 5 is_stmt 1 view .LVU437
	.loc 1 83 5 view .LVU438
@ platform.c:83:     milliseconds += remainder_ticks / 24000U;
	.loc 1 83 37 is_stmt 0 view .LVU439
	umull	r10, r2, r6, r3	@ tmp165, tmp151, tmp138, _22
	lsrs	r2, r2, #9	@ tmp150, tmp151,
@ platform.c:83:     milliseconds += remainder_ticks / 24000U;
	.loc 1 83 18 view .LVU440
	add	r4, r4, r2	@ prephitmp_11, tmp150
	str	r4, [ip]	@ prephitmp_11, milliseconds
	.loc 1 84 5 is_stmt 1 view .LVU441
@ platform.c:84:     remainder_ticks %= 24000U;
	.loc 1 84 21 is_stmt 0 view .LVU442
	mls	r3, r8, r2, r3	@ prephitmp_6, tmp145, tmp150, _22
.LBE223:
.LBE222:
@ platform.c:90:     while ((uint32_t)(millis() - start) < ms) {}
	.loc 1 90 32 discriminator 1 view .LVU443
	sub	r2, r4, r9	@ tmp159, prephitmp_11, _16
@ platform.c:90:     while ((uint32_t)(millis() - start) < ms) {}
	.loc 1 90 41 discriminator 1 view .LVU444
	cmp	r2, r0	@ tmp159, ms
.LBB225:
.LBB224:
@ platform.c:84:     remainder_ticks %= 24000U;
	.loc 1 84 21 view .LVU445
	str	r3, [lr]	@ prephitmp_6, remainder_ticks
	.loc 1 85 5 is_stmt 1 view .LVU446
.LVL101:
	.loc 1 85 5 is_stmt 0 view .LVU447
.LBE224:
.LBE225:
@ platform.c:90:     while ((uint32_t)(millis() - start) < ms) {}
	.loc 1 90 41 discriminator 1 view .LVU448
	bcc	.L118		@,
@ platform.c:91: }
	.loc 1 91 1 view .LVU449
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}	@
	.loc 1 91 1 view .LVU450
	.cfi_endproc
.LFE7:
	.size	tim_delay, .-tim_delay
	.section	.rodata.fault_report.str1.4,"aMS",%progbits,1
	.align	2
.LC8:
	.ascii	"\015\012FAULT tipo=\000"
	.align	2
.LC9:
	.ascii	" PC=0x\000"
	.align	2
.LC10:
	.ascii	" STATUS=0x\000"
	.align	2
.LC11:
	.ascii	" ADDR=0x\000"
	.align	2
.LC12:
	.ascii	" STAGE=0x\000"
	.align	2
.LC13:
	.ascii	"\015\0121=data abort, 2=prefetch abort, 3=undefined"
	.ascii	". Execucao parada.\015\012\000"
	.section	.text.fault_report,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	fault_report
	.syntax unified
	.thumb
	.thumb_func
	.type	fault_report, %function
fault_report:
.LVL102:
.LFB8:
	.loc 1 93 1 is_stmt 1 view -0
	.cfi_startproc
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 94 5 view .LVU452
@ platform.c:93: {
	.loc 1 93 1 is_stmt 0 view .LVU453
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
@ platform.c:93: {
	.loc 1 93 1 view .LVU454
	mov	r6, r1	@ pc, tmp127
	mov	r7, r0	@ kind, tmp126
	mov	r5, r2	@ status, tmp128
	mov	r4, r3	@ address, tmp129
@ platform.c:94:     __asm__ volatile("cpsid if" ::: "memory");
	.loc 1 94 5 view .LVU455
	.syntax unified
@ 94 "platform.c" 1
	cpsid if	
@ 0 "" 2
	.loc 1 95 5 is_stmt 1 view .LVU456
	.thumb
	.syntax unified
	movw	r0, #:lower16:.LC8	@,
.LVL103:
	.loc 1 95 5 is_stmt 0 view .LVU457
	movt	r0, #:upper16:.LC8	@,
	bl	serial_puts		@
.LVL104:
	.loc 1 95 37 is_stmt 1 discriminator 1 view .LVU458
	mov	r0, r7	@, kind
	bl	serial_hex		@
.LVL105:
	.loc 1 96 5 view .LVU459
	movw	r0, #:lower16:.LC9	@,
	movt	r0, #:upper16:.LC9	@,
	bl	serial_puts		@
.LVL106:
	.loc 1 96 28 discriminator 1 view .LVU460
	mov	r0, r6	@, pc
	bl	serial_hex		@
.LVL107:
	.loc 1 97 5 view .LVU461
	movw	r0, #:lower16:.LC10	@,
	movt	r0, #:upper16:.LC10	@,
	bl	serial_puts		@
.LVL108:
	.loc 1 97 32 discriminator 1 view .LVU462
	mov	r0, r5	@, status
	bl	serial_hex		@
.LVL109:
	.loc 1 98 5 view .LVU463
	movw	r0, #:lower16:.LC11	@,
	movt	r0, #:upper16:.LC11	@,
	bl	serial_puts		@
.LVL110:
	.loc 1 98 30 discriminator 1 view .LVU464
	mov	r0, r4	@, address
	bl	serial_hex		@
.LVL111:
	.loc 1 99 5 view .LVU465
	movw	r0, #:lower16:.LC12	@,
	movt	r0, #:upper16:.LC12	@,
	bl	serial_puts		@
.LVL112:
	.loc 1 99 31 discriminator 1 view .LVU466
	movw	r3, #:lower16:net_stage	@ tmp124,
	movt	r3, #:upper16:net_stage	@ tmp124,
	ldr	r0, [r3]	@ net_stage.10_1, net_stage
	bl	serial_hex		@
.LVL113:
	.loc 1 100 5 view .LVU467
	movw	r0, #:lower16:.LC13	@,
	movt	r0, #:upper16:.LC13	@,
	bl	serial_puts		@
.LVL114:
.L122:
	.loc 1 101 5 view .LVU468
	.loc 1 101 15 view .LVU469
	.loc 1 101 5 view .LVU470
	.loc 1 101 5 view .LVU471
	.loc 1 101 15 view .LVU472
	.loc 1 101 5 view .LVU473
	b	.L122		@
	.cfi_endproc
.LFE8:
	.size	fault_report, .-fault_report
	.section	.bss.milliseconds,"aw",%nobits
	.align	2
	.type	milliseconds, %object
	.size	milliseconds, 4
milliseconds:
	.space	4
	.section	.bss.remainder_ticks,"aw",%nobits
	.align	2
	.type	remainder_ticks, %object
	.size	remainder_ticks, 4
remainder_ticks:
	.space	4
	.section	.bss.last_ticks,"aw",%nobits
	.align	2
	.type	last_ticks, %object
	.size	last_ticks, 4
last_ticks:
	.space	4
	.text
.Letext0:
	.file 2 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdint.h"
	.file 3 "platform.h"
	.section	.debug_info,"",%progbits
.Ldebug_info0:
	.4byte	0x8f3
	.2byte	0x5
	.byte	0x1
	.byte	0x4
	.4byte	.Ldebug_abbrev0
	.uleb128 0x1c
	.4byte	.LASF32
	.byte	0x1d
	.4byte	.LASF33
	.4byte	.LASF34
	.4byte	.LLRL72
	.4byte	0
	.4byte	.Ldebug_line0
	.uleb128 0x6
	.byte	0x8
	.byte	0x7
	.4byte	.LASF0
	.uleb128 0x6
	.byte	0x4
	.byte	0x7
	.4byte	.LASF1
	.uleb128 0x6
	.byte	0x1
	.byte	0x6
	.4byte	.LASF2
	.uleb128 0x6
	.byte	0x2
	.byte	0x5
	.4byte	.LASF3
	.uleb128 0x6
	.byte	0x4
	.byte	0x5
	.4byte	.LASF4
	.uleb128 0x6
	.byte	0x8
	.byte	0x5
	.4byte	.LASF5
	.uleb128 0x6
	.byte	0x1
	.byte	0x8
	.4byte	.LASF6
	.uleb128 0x6
	.byte	0x2
	.byte	0x7
	.4byte	.LASF7
	.uleb128 0x13
	.4byte	.LASF9
	.byte	0x34
	.byte	0x1b
	.4byte	0x6e
	.uleb128 0x1d
	.4byte	0x5e
	.uleb128 0x6
	.byte	0x4
	.byte	0x7
	.4byte	.LASF8
	.uleb128 0x1e
	.byte	0x4
	.byte	0x5
	.ascii	"int\000"
	.uleb128 0x13
	.4byte	.LASF10
	.byte	0x56
	.byte	0x16
	.4byte	0x2d
	.uleb128 0x14
	.4byte	.LASF14
	.byte	0x3
	.byte	0x4
	.byte	0x1a
	.4byte	0x69
	.uleb128 0xf
	.4byte	.LASF11
	.byte	0x11
	.4byte	0x5e
	.uleb128 0x5
	.byte	0x3
	.4byte	last_ticks
	.uleb128 0xf
	.4byte	.LASF12
	.byte	0x1d
	.4byte	0x5e
	.uleb128 0x5
	.byte	0x3
	.4byte	remainder_ticks
	.uleb128 0xf
	.4byte	.LASF13
	.byte	0x2e
	.4byte	0x5e
	.uleb128 0x5
	.byte	0x3
	.4byte	milliseconds
	.uleb128 0x14
	.4byte	.LASF15
	.byte	0x1
	.byte	0x7
	.byte	0x11
	.4byte	0x5e
	.uleb128 0x10
	.4byte	.LASF19
	.byte	0x5c
	.4byte	.LFB8
	.4byte	.LFE8-.LFB8
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x20f
	.uleb128 0xc
	.4byte	.LASF16
	.byte	0x5c
	.byte	0x1c
	.4byte	0x5e
	.4byte	.LLST68
	.4byte	.LVUS68
	.uleb128 0x1f
	.ascii	"pc\000"
	.byte	0x1
	.byte	0x5c
	.byte	0x2b
	.4byte	0x5e
	.4byte	.LLST69
	.4byte	.LVUS69
	.uleb128 0xc
	.4byte	.LASF17
	.byte	0x5c
	.byte	0x38
	.4byte	0x5e
	.4byte	.LLST70
	.4byte	.LVUS70
	.uleb128 0xc
	.4byte	.LASF18
	.byte	0x5c
	.byte	0x49
	.4byte	0x5e
	.4byte	.LLST71
	.4byte	.LVUS71
	.uleb128 0x4
	.4byte	.LVL104
	.4byte	0x7fc
	.4byte	0x146
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC8
	.byte	0
	.uleb128 0x4
	.4byte	.LVL105
	.4byte	0x7d0
	.4byte	0x15a
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x77
	.sleb128 0
	.byte	0
	.uleb128 0x4
	.4byte	.LVL106
	.4byte	0x7fc
	.4byte	0x171
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC9
	.byte	0
	.uleb128 0x4
	.4byte	.LVL107
	.4byte	0x7d0
	.4byte	0x185
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.byte	0
	.uleb128 0x4
	.4byte	.LVL108
	.4byte	0x7fc
	.4byte	0x19c
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC10
	.byte	0
	.uleb128 0x4
	.4byte	.LVL109
	.4byte	0x7d0
	.4byte	0x1b0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x75
	.sleb128 0
	.byte	0
	.uleb128 0x4
	.4byte	.LVL110
	.4byte	0x7fc
	.4byte	0x1c7
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC11
	.byte	0
	.uleb128 0x4
	.4byte	.LVL111
	.4byte	0x7d0
	.4byte	0x1db
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
	.byte	0
	.uleb128 0x4
	.4byte	.LVL112
	.4byte	0x7fc
	.4byte	0x1f2
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC12
	.byte	0
	.uleb128 0x20
	.4byte	.LVL113
	.4byte	0x7d0
	.uleb128 0x15
	.4byte	.LVL114
	.4byte	0x7fc
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC13
	.byte	0
	.byte	0
	.uleb128 0x10
	.4byte	.LASF20
	.byte	0x57
	.4byte	.LFB7
	.4byte	.LFE7-.LFB7
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x2a9
	.uleb128 0x21
	.ascii	"ms\000"
	.byte	0x1
	.byte	0x57
	.byte	0x19
	.4byte	0x5e
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x16
	.4byte	.LASF21
	.byte	0x59
	.4byte	0x5e
	.4byte	.LLST61
	.4byte	.LVUS61
	.uleb128 0xd
	.4byte	0x2a9
	.4byte	.LBI216
	.byte	.LVU393
	.4byte	.LLRL62
	.byte	0x59
	.byte	0x16
	.4byte	0x277
	.uleb128 0x9
	.4byte	.LLRL62
	.uleb128 0x2
	.4byte	0x2ba
	.4byte	.LLST63
	.4byte	.LVUS63
	.uleb128 0x2
	.4byte	0x2c6
	.4byte	.LLST64
	.4byte	.LVUS64
	.byte	0
	.byte	0
	.uleb128 0x7
	.4byte	0x2a9
	.4byte	.LBI222
	.byte	.LVU430
	.4byte	.LLRL65
	.byte	0x5a
	.byte	0x17
	.uleb128 0x9
	.4byte	.LLRL65
	.uleb128 0x2
	.4byte	0x2ba
	.4byte	.LLST66
	.4byte	.LVUS66
	.uleb128 0x2
	.4byte	0x2c6
	.4byte	.LLST67
	.4byte	.LVUS67
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x22
	.4byte	.LASF35
	.byte	0x1
	.byte	0x4d
	.byte	0xa
	.4byte	0x5e
	.byte	0x1
	.4byte	0x2d2
	.uleb128 0x23
	.ascii	"now\000"
	.byte	0x1
	.byte	0x4f
	.byte	0xe
	.4byte	0x5e
	.uleb128 0xe
	.4byte	.LASF22
	.byte	0x50
	.byte	0xe
	.4byte	0x5e
	.byte	0
	.uleb128 0x10
	.4byte	.LASF23
	.byte	0x2b
	.4byte	.LFB5
	.4byte	.LFE5-.LFB5
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x5ca
	.uleb128 0x16
	.4byte	.LASF24
	.byte	0x2d
	.4byte	0x5e
	.4byte	.LLST30
	.4byte	.LVUS30
	.uleb128 0x17
	.4byte	0x7fc
	.4byte	.LBI135
	.byte	.LVU160
	.4byte	.LBB135
	.4byte	.LBE135-.LBB135
	.byte	0x2f
	.byte	0x5
	.4byte	0x32d
	.uleb128 0x5
	.4byte	0x806
	.4byte	.LLST31
	.4byte	.LVUS31
	.uleb128 0x8
	.4byte	0x822
	.4byte	.LLRL32
	.uleb128 0x3
	.4byte	0x82f
	.byte	0
	.byte	0
	.uleb128 0xd
	.4byte	0x7d0
	.4byte	.LBI141
	.byte	.LVU177
	.4byte	.LLRL33
	.byte	0x2f
	.byte	0x26
	.4byte	0x397
	.uleb128 0x5
	.4byte	0x7da
	.4byte	.LLST34
	.4byte	.LVUS34
	.uleb128 0x9
	.4byte	.LLRL33
	.uleb128 0x2
	.4byte	0x7e3
	.4byte	.LLST35
	.4byte	.LVUS35
	.uleb128 0xa
	.4byte	0x7ee
	.4byte	.LLRL36
	.uleb128 0x2
	.4byte	0x7ef
	.4byte	.LLST37
	.4byte	.LVUS37
	.uleb128 0x7
	.4byte	0x822
	.4byte	.LBI144
	.byte	.LVU189
	.4byte	.LLRL38
	.byte	0x18
	.byte	0x9
	.uleb128 0x5
	.4byte	0x82f
	.4byte	.LLST39
	.4byte	.LVUS39
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0xb
	.4byte	0x7fc
	.4byte	.LBB154
	.4byte	.LBE154-.LBB154
	.byte	0x30
	.byte	0x5
	.4byte	0x3bf
	.uleb128 0x3
	.4byte	0x806
	.uleb128 0x8
	.4byte	0x822
	.4byte	.LLRL40
	.uleb128 0x3
	.4byte	0x82f
	.byte	0
	.byte	0
	.uleb128 0x11
	.4byte	0x7d0
	.4byte	.LLRL41
	.byte	0x30
	.byte	0x26
	.4byte	0x41c
	.uleb128 0x3
	.4byte	0x7da
	.uleb128 0x9
	.4byte	.LLRL41
	.uleb128 0x2
	.4byte	0x7e3
	.4byte	.LLST42
	.4byte	.LVUS42
	.uleb128 0xa
	.4byte	0x7ee
	.4byte	.LLRL43
	.uleb128 0x2
	.4byte	0x7ef
	.4byte	.LLST44
	.4byte	.LVUS44
	.uleb128 0x7
	.4byte	0x822
	.4byte	.LBI163
	.byte	.LVU221
	.4byte	.LLRL45
	.byte	0x18
	.byte	0x9
	.uleb128 0x5
	.4byte	0x82f
	.4byte	.LLST46
	.4byte	.LVUS46
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x11
	.4byte	0x7fc
	.4byte	.LLRL47
	.byte	0x30
	.byte	0x39
	.4byte	0x440
	.uleb128 0x3
	.4byte	0x806
	.uleb128 0x8
	.4byte	0x822
	.4byte	.LLRL48
	.uleb128 0x3
	.4byte	0x82f
	.byte	0
	.byte	0
	.uleb128 0xb
	.4byte	0x7fc
	.4byte	.LBB181
	.4byte	.LBE181-.LBB181
	.byte	0x32
	.byte	0x9
	.4byte	0x468
	.uleb128 0x3
	.4byte	0x806
	.uleb128 0x8
	.4byte	0x822
	.4byte	.LLRL49
	.uleb128 0x3
	.4byte	0x82f
	.byte	0
	.byte	0
	.uleb128 0xb
	.4byte	0x7d0
	.4byte	.LBB187
	.4byte	.LBE187-.LBB187
	.byte	0x33
	.byte	0x9
	.4byte	0x4c3
	.uleb128 0x3
	.4byte	0x7da
	.uleb128 0x2
	.4byte	0x7e3
	.4byte	.LLST50
	.4byte	.LVUS50
	.uleb128 0xa
	.4byte	0x7ee
	.4byte	.LLRL51
	.uleb128 0x2
	.4byte	0x7ef
	.4byte	.LLST52
	.4byte	.LVUS52
	.uleb128 0x7
	.4byte	0x822
	.4byte	.LBI190
	.byte	.LVU268
	.4byte	.LLRL53
	.byte	0x18
	.byte	0x9
	.uleb128 0x5
	.4byte	0x82f
	.4byte	.LLST54
	.4byte	.LVUS54
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0xb
	.4byte	0x7fc
	.4byte	.LBB198
	.4byte	.LBE198-.LBB198
	.byte	0x33
	.byte	0x1c
	.4byte	0x4eb
	.uleb128 0x3
	.4byte	0x806
	.uleb128 0x8
	.4byte	0x822
	.4byte	.LLRL55
	.uleb128 0x3
	.4byte	0x82f
	.byte	0
	.byte	0
	.uleb128 0xd
	.4byte	0x7fc
	.4byte	.LBI204
	.byte	.LVU350
	.4byte	.LLRL56
	.byte	0x4b
	.byte	0x5
	.4byte	0x51c
	.uleb128 0x5
	.4byte	0x806
	.4byte	.LLST57
	.4byte	.LVUS57
	.uleb128 0x8
	.4byte	0x822
	.4byte	.LLRL58
	.uleb128 0x3
	.4byte	0x82f
	.byte	0
	.byte	0
	.uleb128 0x4
	.4byte	.LVL79
	.4byte	0x5ca
	.4byte	0x52f
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x40
	.byte	0
	.uleb128 0x4
	.4byte	.LVL80
	.4byte	0x5ca
	.4byte	0x542
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x40
	.byte	0
	.uleb128 0x4
	.4byte	.LVL81
	.4byte	0x5ca
	.4byte	0x555
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x40
	.byte	0
	.uleb128 0x4
	.4byte	.LVL82
	.4byte	0x5ca
	.4byte	0x56a
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x3
	.byte	0x48
	.byte	0x3d
	.byte	0x24
	.byte	0
	.uleb128 0x4
	.4byte	.LVL83
	.4byte	0x5ca
	.4byte	0x57e
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.byte	0
	.uleb128 0x4
	.4byte	.LVL84
	.4byte	0x5ca
	.4byte	0x592
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.byte	0
	.uleb128 0x4
	.4byte	.LVL85
	.4byte	0x5ca
	.4byte	0x5a5
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x34
	.byte	0
	.uleb128 0x4
	.4byte	.LVL86
	.4byte	0x5ca
	.4byte	0x5b9
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x77
	.sleb128 0
	.byte	0
	.uleb128 0x15
	.4byte	.LVL87
	.4byte	0x5ca
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0x24
	.4byte	.LASF36
	.byte	0x1
	.byte	0x23
	.byte	0xd
	.4byte	.LFB4
	.4byte	.LFE4-.LFB4
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x79f
	.uleb128 0xc
	.4byte	.LASF18
	.byte	0x23
	.byte	0x24
	.4byte	0x5e
	.4byte	.LLST0
	.4byte	.LVUS0
	.uleb128 0xc
	.4byte	.LASF25
	.byte	0x23
	.byte	0x36
	.4byte	0x5e
	.4byte	.LLST1
	.4byte	.LVUS1
	.uleb128 0x17
	.4byte	0x79f
	.4byte	.LBI33
	.byte	.LVU5
	.4byte	.LBB33
	.4byte	.LBE33-.LBB33
	.byte	0x25
	.byte	0x9
	.4byte	0x64c
	.uleb128 0x5
	.4byte	0x7ba
	.4byte	.LLST2
	.4byte	.LVUS2
	.uleb128 0x5
	.4byte	0x7b0
	.4byte	.LLST3
	.4byte	.LVUS3
	.uleb128 0x9
	.4byte	.LLRL4
	.uleb128 0x2
	.4byte	0x7c4
	.4byte	.LLST5
	.4byte	.LVUS5
	.byte	0
	.byte	0
	.uleb128 0xb
	.4byte	0x7fc
	.4byte	.LBB36
	.4byte	.LBE36-.LBB36
	.byte	0x26
	.byte	0x9
	.4byte	0x68b
	.uleb128 0x5
	.4byte	0x806
	.4byte	.LLST6
	.4byte	.LVUS6
	.uleb128 0x7
	.4byte	0x822
	.4byte	.LBI38
	.byte	.LVU19
	.4byte	.LLRL7
	.byte	0x11
	.byte	0x10
	.uleb128 0x5
	.4byte	0x82f
	.4byte	.LLST8
	.4byte	.LVUS8
	.byte	0
	.byte	0
	.uleb128 0x11
	.4byte	0x7d0
	.4byte	.LLRL9
	.byte	0x26
	.byte	0x30
	.4byte	0x6e8
	.uleb128 0x3
	.4byte	0x7da
	.uleb128 0x9
	.4byte	.LLRL9
	.uleb128 0x2
	.4byte	0x7e3
	.4byte	.LLST10
	.4byte	.LVUS10
	.uleb128 0xa
	.4byte	0x7ee
	.4byte	.LLRL11
	.uleb128 0x2
	.4byte	0x7ef
	.4byte	.LLST12
	.4byte	.LVUS12
	.uleb128 0x7
	.4byte	0x822
	.4byte	.LBI45
	.byte	.LVU40
	.4byte	.LLRL13
	.byte	0x18
	.byte	0x9
	.uleb128 0x5
	.4byte	0x82f
	.4byte	.LLST14
	.4byte	.LVUS14
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0xb
	.4byte	0x7fc
	.4byte	.LBB55
	.4byte	.LBE55-.LBB55
	.byte	0x27
	.byte	0x9
	.4byte	0x710
	.uleb128 0x3
	.4byte	0x806
	.uleb128 0x8
	.4byte	0x822
	.4byte	.LLRL15
	.uleb128 0x3
	.4byte	0x82f
	.byte	0
	.byte	0
	.uleb128 0xd
	.4byte	0x7d0
	.4byte	.LBI61
	.byte	.LVU67
	.4byte	.LLRL16
	.byte	0x27
	.byte	0x23
	.4byte	0x77a
	.uleb128 0x5
	.4byte	0x7da
	.4byte	.LLST17
	.4byte	.LVUS17
	.uleb128 0x9
	.4byte	.LLRL16
	.uleb128 0x2
	.4byte	0x7e3
	.4byte	.LLST18
	.4byte	.LVUS18
	.uleb128 0xa
	.4byte	0x7ee
	.4byte	.LLRL19
	.uleb128 0x2
	.4byte	0x7ef
	.4byte	.LLST20
	.4byte	.LVUS20
	.uleb128 0x7
	.4byte	0x822
	.4byte	.LBI64
	.byte	.LVU79
	.4byte	.LLRL21
	.byte	0x18
	.byte	0x9
	.uleb128 0x5
	.4byte	0x82f
	.4byte	.LLST22
	.4byte	.LVUS22
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x18
	.4byte	0x7fc
	.4byte	.LBB74
	.4byte	.LBE74-.LBB74
	.byte	0x27
	.byte	0x5d
	.uleb128 0x3
	.4byte	0x806
	.uleb128 0x8
	.4byte	0x822
	.4byte	.LLRL23
	.uleb128 0x3
	.4byte	0x82f
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x25
	.4byte	.LASF37
	.byte	0x1
	.byte	0x1b
	.byte	0xc
	.4byte	0x75
	.byte	0x1
	.4byte	0x7d0
	.uleb128 0x19
	.4byte	.LASF18
	.byte	0x20
	.4byte	0x5e
	.uleb128 0x19
	.4byte	.LASF25
	.byte	0x32
	.4byte	0x5e
	.uleb128 0xe
	.4byte	.LASF26
	.byte	0x1d
	.byte	0xe
	.4byte	0x5e
	.byte	0
	.uleb128 0x1a
	.4byte	.LASF29
	.byte	0x13
	.4byte	0x7fc
	.uleb128 0x12
	.ascii	"n\000"
	.byte	0x13
	.byte	0x1a
	.4byte	0x5e
	.uleb128 0xe
	.4byte	.LASF27
	.byte	0x15
	.byte	0x9
	.4byte	0x75
	.uleb128 0x26
	.uleb128 0xe
	.4byte	.LASF28
	.byte	0x17
	.byte	0x12
	.4byte	0x5e
	.byte	0
	.byte	0
	.uleb128 0x1a
	.4byte	.LASF30
	.byte	0xe
	.4byte	0x810
	.uleb128 0x12
	.ascii	"s\000"
	.byte	0xe
	.byte	0x1e
	.4byte	0x810
	.byte	0
	.uleb128 0x27
	.byte	0x4
	.4byte	0x81d
	.uleb128 0x6
	.byte	0x1
	.byte	0x8
	.4byte	.LASF31
	.uleb128 0x28
	.4byte	0x816
	.uleb128 0x29
	.4byte	.LASF38
	.byte	0x1
	.byte	0x9
	.byte	0xd
	.byte	0x1
	.4byte	0x839
	.uleb128 0x12
	.ascii	"c\000"
	.byte	0x9
	.byte	0x27
	.4byte	0x50
	.byte	0
	.uleb128 0x1b
	.4byte	0x7fc
	.4byte	.LFB1
	.4byte	.LFE1-.LFB1
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x86f
	.uleb128 0x5
	.4byte	0x806
	.4byte	.LLST24
	.4byte	.LVUS24
	.uleb128 0x18
	.4byte	0x822
	.4byte	.LBB82
	.4byte	.LBE82-.LBB82
	.byte	0x11
	.byte	0x10
	.uleb128 0x3
	.4byte	0x82f
	.byte	0
	.byte	0
	.uleb128 0x1b
	.4byte	0x7d0
	.4byte	.LFB2
	.4byte	.LFE2-.LFB2
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x8cc
	.uleb128 0x2a
	.4byte	0x7da
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.4byte	0x7e3
	.4byte	.LLST25
	.4byte	.LVUS25
	.uleb128 0xa
	.4byte	0x7ee
	.4byte	.LLRL26
	.uleb128 0x2
	.4byte	0x7ef
	.4byte	.LLST27
	.4byte	.LVUS27
	.uleb128 0x7
	.4byte	0x822
	.4byte	.LBI88
	.byte	.LVU141
	.4byte	.LLRL28
	.byte	0x18
	.byte	0x9
	.uleb128 0x5
	.4byte	0x82f
	.4byte	.LLST29
	.4byte	.LVUS29
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x2b
	.4byte	0x2a9
	.4byte	.LFB6
	.4byte	.LFE6-.LFB6
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x2
	.4byte	0x2ba
	.4byte	.LLST59
	.4byte	.LVUS59
	.uleb128 0x2
	.4byte	0x2c6
	.4byte	.LLST60
	.4byte	.LVUS60
	.byte	0
	.byte	0
	.section	.debug_abbrev,"",%progbits
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0x49
	.byte	0
	.uleb128 0x2
	.uleb128 0x18
	.uleb128 0x7e
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x2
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
	.uleb128 0x3
	.uleb128 0x5
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x4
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
	.uleb128 0x5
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
	.uleb128 0x6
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
	.uleb128 0x7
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
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x58
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x59
	.uleb128 0x21
	.sleb128 17
	.uleb128 0x57
	.uleb128 0x21
	.sleb128 16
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
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x55
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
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
	.uleb128 0xc
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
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
	.uleb128 0xd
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
	.uleb128 0xe
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xf
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0x21
	.sleb128 6
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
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
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 6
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
	.uleb128 0x11
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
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
	.uleb128 0x12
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
	.byte	0
	.byte	0
	.uleb128 0x13
	.uleb128 0x16
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 2
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x14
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
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x15
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x16
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 14
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x17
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
	.uleb128 0x18
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x58
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x59
	.uleb128 0xb
	.uleb128 0x57
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x19
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0x21
	.sleb128 27
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1a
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
	.uleb128 0x21
	.sleb128 6
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x20
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1b
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x31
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
	.uleb128 0x1c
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
	.uleb128 0x1d
	.uleb128 0x35
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1e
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
	.uleb128 0x1f
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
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
	.uleb128 0x20
	.uleb128 0x48
	.byte	0
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x21
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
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
	.uleb128 0x22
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
	.uleb128 0x20
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x23
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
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
	.uleb128 0x25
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
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x20
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x26
	.uleb128 0xb
	.byte	0x1
	.byte	0
	.byte	0
	.uleb128 0x27
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x28
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x29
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
	.uleb128 0x2a
	.uleb128 0x5
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x2b
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x31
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
.LVUS68:
	.uleb128 0
	.uleb128 .LVU457
	.uleb128 .LVU457
	.uleb128 0
.LLST68:
	.byte	0x6
	.4byte	.LVL102
	.byte	0x4
	.uleb128 .LVL102-.LVL102
	.uleb128 .LVL103-.LVL102
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL103-.LVL102
	.uleb128 .LFE8-.LVL102
	.uleb128 0x1
	.byte	0x57
	.byte	0
.LVUS69:
	.uleb128 0
	.uleb128 .LVU458
	.uleb128 .LVU458
	.uleb128 0
.LLST69:
	.byte	0x6
	.4byte	.LVL102
	.byte	0x4
	.uleb128 .LVL102-.LVL102
	.uleb128 .LVL104-1-.LVL102
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL104-1-.LVL102
	.uleb128 .LFE8-.LVL102
	.uleb128 0x1
	.byte	0x56
	.byte	0
.LVUS70:
	.uleb128 0
	.uleb128 .LVU458
	.uleb128 .LVU458
	.uleb128 0
.LLST70:
	.byte	0x6
	.4byte	.LVL102
	.byte	0x4
	.uleb128 .LVL102-.LVL102
	.uleb128 .LVL104-1-.LVL102
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL104-1-.LVL102
	.uleb128 .LFE8-.LVL102
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS71:
	.uleb128 0
	.uleb128 .LVU458
	.uleb128 .LVU458
	.uleb128 0
.LLST71:
	.byte	0x6
	.4byte	.LVL102
	.byte	0x4
	.uleb128 .LVL102-.LVL102
	.uleb128 .LVL104-1-.LVL102
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL104-1-.LVL102
	.uleb128 .LFE8-.LVL102
	.uleb128 0x1
	.byte	0x54
	.byte	0
.LVUS61:
	.uleb128 .LVU423
	.uleb128 0
.LLST61:
	.byte	0x8
	.4byte	.LVL98
	.uleb128 .LFE7-.LVL98
	.uleb128 0x1
	.byte	0x59
	.byte	0
.LVUS63:
	.uleb128 .LVU402
	.uleb128 .LVU423
.LLST63:
	.byte	0x8
	.4byte	.LVL95
	.uleb128 .LVL98-.LVL95
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS64:
	.uleb128 .LVU406
	.uleb128 .LVU417
.LLST64:
	.byte	0x8
	.4byte	.LVL96
	.uleb128 .LVL97-.LVL96
	.uleb128 0x6
	.byte	0x71
	.sleb128 0
	.byte	0x72
	.sleb128 0
	.byte	0x1c
	.byte	0x9f
	.byte	0
.LVUS66:
	.uleb128 .LVU433
	.uleb128 .LVU447
.LLST66:
	.byte	0x8
	.4byte	.LVL99
	.uleb128 .LVL101-.LVL99
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS67:
	.uleb128 .LVU434
	.uleb128 .LVU437
.LLST67:
	.byte	0x8
	.4byte	.LVL99
	.uleb128 .LVL100-.LVL99
	.uleb128 0xa
	.byte	0x71
	.sleb128 0
	.byte	0x3
	.4byte	last_ticks
	.byte	0x6
	.byte	0x1c
	.byte	0x9f
	.byte	0
.LVUS30:
	.uleb128 .LVU159
	.uleb128 .LVU283
	.uleb128 .LVU298
	.uleb128 .LVU301
.LLST30:
	.byte	0x6
	.4byte	.LVL42
	.byte	0x4
	.uleb128 .LVL42-.LVL42
	.uleb128 .LVL74-.LVL42
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL77-.LVL42
	.uleb128 .LVL78-.LVL42
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS31:
	.uleb128 .LVU160
	.uleb128 .LVU165
.LLST31:
	.byte	0x8
	.4byte	.LVL42
	.uleb128 .LVL43-.LVL42
	.uleb128 0x6
	.byte	0x3
	.4byte	.LC4
	.byte	0x9f
	.byte	0
.LVUS34:
	.uleb128 .LVU177
	.uleb128 .LVU201
.LLST34:
	.byte	0x8
	.4byte	.LVL46
	.uleb128 .LVL53-.LVL46
	.uleb128 0x1
	.byte	0x54
	.byte	0
.LVUS35:
	.uleb128 .LVU180
	.uleb128 .LVU182
	.uleb128 .LVU182
	.uleb128 .LVU197
	.uleb128 .LVU197
	.uleb128 .LVU200
	.uleb128 .LVU200
	.uleb128 .LVU204
.LLST35:
	.byte	0x6
	.4byte	.LVL46
	.byte	0x4
	.uleb128 .LVL46-.LVL46
	.uleb128 .LVL47-.LVL46
	.uleb128 0x2
	.byte	0x4c
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL47-.LVL46
	.uleb128 .LVL51-.LVL46
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL51-.LVL46
	.uleb128 .LVL52-.LVL46
	.uleb128 0x3
	.byte	0x7c
	.sleb128 4
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL52-.LVL46
	.uleb128 .LVL54-.LVL46
	.uleb128 0x1
	.byte	0x5c
	.byte	0
.LVUS37:
	.uleb128 .LVU185
	.uleb128 .LVU188
	.uleb128 .LVU188
	.uleb128 .LVU191
	.uleb128 .LVU191
	.uleb128 .LVU197
	.uleb128 .LVU197
	.uleb128 .LVU201
.LLST37:
	.byte	0x6
	.4byte	.LVL48
	.byte	0x4
	.uleb128 .LVL48-.LVL48
	.uleb128 .LVL49-.LVL48
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL49-.LVL48
	.uleb128 .LVL50-.LVL48
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL50-.LVL48
	.uleb128 .LVL51-.LVL48
	.uleb128 0x8
	.byte	0x74
	.sleb128 0
	.byte	0x7c
	.sleb128 0
	.byte	0x25
	.byte	0x3f
	.byte	0x1a
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL51-.LVL48
	.uleb128 .LVL53-.LVL48
	.uleb128 0x8
	.byte	0x74
	.sleb128 0
	.byte	0x7c
	.sleb128 4
	.byte	0x25
	.byte	0x3f
	.byte	0x1a
	.byte	0x9f
	.byte	0
.LVUS39:
	.uleb128 .LVU189
	.uleb128 .LVU198
.LLST39:
	.byte	0x8
	.4byte	.LVL50
	.uleb128 .LVL52-.LVL50
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS42:
	.uleb128 .LVU214
	.uleb128 .LVU229
	.uleb128 .LVU229
	.uleb128 .LVU232
	.uleb128 .LVU232
	.uleb128 .LVU233
.LLST42:
	.byte	0x6
	.4byte	.LVL56
	.byte	0x4
	.uleb128 .LVL56-.LVL56
	.uleb128 .LVL60-.LVL56
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL60-.LVL56
	.uleb128 .LVL61-.LVL56
	.uleb128 0x3
	.byte	0x7c
	.sleb128 4
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL61-.LVL56
	.uleb128 .LVL62-.LVL56
	.uleb128 0x1
	.byte	0x5c
	.byte	0
.LVUS44:
	.uleb128 .LVU217
	.uleb128 .LVU220
	.uleb128 .LVU220
	.uleb128 .LVU223
	.uleb128 .LVU223
	.uleb128 .LVU229
	.uleb128 .LVU229
	.uleb128 .LVU233
.LLST44:
	.byte	0x6
	.4byte	.LVL57
	.byte	0x4
	.uleb128 .LVL57-.LVL57
	.uleb128 .LVL58-.LVL57
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL58-.LVL57
	.uleb128 .LVL59-.LVL57
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL59-.LVL57
	.uleb128 .LVL60-.LVL57
	.uleb128 0x8
	.byte	0x71
	.sleb128 0
	.byte	0x7c
	.sleb128 0
	.byte	0x25
	.byte	0x3f
	.byte	0x1a
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL60-.LVL57
	.uleb128 .LVL62-.LVL57
	.uleb128 0x8
	.byte	0x71
	.sleb128 0
	.byte	0x7c
	.sleb128 4
	.byte	0x25
	.byte	0x3f
	.byte	0x1a
	.byte	0x9f
	.byte	0
.LVUS46:
	.uleb128 .LVU221
	.uleb128 .LVU230
.LLST46:
	.byte	0x8
	.4byte	.LVL59
	.uleb128 .LVL61-.LVL59
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS50:
	.uleb128 .LVU261
	.uleb128 .LVU276
	.uleb128 .LVU276
	.uleb128 .LVU279
	.uleb128 .LVU279
	.uleb128 .LVU283
.LLST50:
	.byte	0x6
	.4byte	.LVL67
	.byte	0x4
	.uleb128 .LVL67-.LVL67
	.uleb128 .LVL71-.LVL67
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL71-.LVL67
	.uleb128 .LVL72-.LVL67
	.uleb128 0x3
	.byte	0x74
	.sleb128 4
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL72-.LVL67
	.uleb128 .LVL74-.LVL67
	.uleb128 0x1
	.byte	0x54
	.byte	0
.LVUS52:
	.uleb128 .LVU264
	.uleb128 .LVU267
	.uleb128 .LVU267
	.uleb128 .LVU270
	.uleb128 .LVU270
	.uleb128 .LVU276
	.uleb128 .LVU276
	.uleb128 .LVU280
	.uleb128 .LVU280
	.uleb128 .LVU283
.LLST52:
	.byte	0x6
	.4byte	.LVL68
	.byte	0x4
	.uleb128 .LVL68-.LVL68
	.uleb128 .LVL69-.LVL68
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL69-.LVL68
	.uleb128 .LVL70-.LVL68
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL70-.LVL68
	.uleb128 .LVL71-.LVL68
	.uleb128 0x8
	.byte	0x71
	.sleb128 0
	.byte	0x74
	.sleb128 0
	.byte	0x25
	.byte	0x3f
	.byte	0x1a
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL71-.LVL68
	.uleb128 .LVL73-.LVL68
	.uleb128 0x8
	.byte	0x71
	.sleb128 0
	.byte	0x74
	.sleb128 4
	.byte	0x25
	.byte	0x3f
	.byte	0x1a
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL73-.LVL68
	.uleb128 .LVL74-.LVL68
	.uleb128 0x8
	.byte	0x71
	.sleb128 0
	.byte	0x75
	.sleb128 0
	.byte	0x25
	.byte	0x3f
	.byte	0x1a
	.byte	0x9f
	.byte	0
.LVUS54:
	.uleb128 .LVU268
	.uleb128 .LVU277
.LLST54:
	.byte	0x8
	.4byte	.LVL70
	.uleb128 .LVL72-.LVL70
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS57:
	.uleb128 .LVU350
	.uleb128 .LVU353
.LLST57:
	.byte	0x8
	.4byte	.LVL88
	.uleb128 .LVL88-.LVL88
	.uleb128 0x6
	.byte	0x3
	.4byte	.LC7
	.byte	0x9f
	.byte	0
.LVUS0:
	.uleb128 0
	.uleb128 .LVU72
	.uleb128 .LVU72
	.uleb128 0
.LLST0:
	.byte	0x6
	.4byte	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL18-.LVL0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL18-.LVL0
	.uleb128 .LFE4-.LVL0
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
.LVUS1:
	.uleb128 0
	.uleb128 .LVU19
	.uleb128 .LVU19
	.uleb128 0
.LLST1:
	.byte	0x6
	.4byte	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL6-.LVL0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL6-.LVL0
	.uleb128 .LFE4-.LVL0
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
.LVUS2:
	.uleb128 .LVU4
	.uleb128 .LVU14
.LLST2:
	.byte	0x8
	.4byte	.LVL2
	.uleb128 .LVL4-.LVL2
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS3:
	.uleb128 .LVU3
	.uleb128 .LVU14
.LLST3:
	.byte	0x8
	.4byte	.LVL1
	.uleb128 .LVL4-.LVL1
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS5:
	.uleb128 .LVU7
	.uleb128 .LVU9
.LLST5:
	.byte	0x8
	.4byte	.LVL2
	.uleb128 .LVL3-.LVL2
	.uleb128 0x6
	.byte	0xc
	.4byte	0x989680
	.byte	0x9f
	.byte	0
.LVUS6:
	.uleb128 .LVU16
	.uleb128 .LVU18
	.uleb128 .LVU18
	.uleb128 .LVU21
	.uleb128 .LVU21
	.uleb128 .LVU32
.LLST6:
	.byte	0x6
	.4byte	.LVL5
	.byte	0x4
	.uleb128 .LVL5-.LVL5
	.uleb128 .LVL5-.LVL5
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL5-.LVL5
	.uleb128 .LVL6-.LVL5
	.uleb128 0x3
	.byte	0x7c
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL6-.LVL5
	.uleb128 .LVL7-.LVL5
	.uleb128 0x6
	.byte	0x3
	.4byte	.LC2+1
	.byte	0x9f
	.byte	0
.LVUS8:
	.uleb128 .LVU19
	.uleb128 .LVU21
.LLST8:
	.byte	0x8
	.4byte	.LVL6
	.uleb128 .LVL6-.LVL6
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS10:
	.uleb128 .LVU32
	.uleb128 .LVU48
	.uleb128 .LVU48
	.uleb128 .LVU51
	.uleb128 .LVU51
	.uleb128 .LVU52
.LLST10:
	.byte	0x6
	.4byte	.LVL7
	.byte	0x4
	.uleb128 .LVL7-.LVL7
	.uleb128 .LVL11-.LVL7
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL11-.LVL7
	.uleb128 .LVL12-.LVL7
	.uleb128 0x3
	.byte	0x7c
	.sleb128 4
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL12-.LVL7
	.uleb128 .LVL13-.LVL7
	.uleb128 0x1
	.byte	0x5c
	.byte	0
.LVUS12:
	.uleb128 .LVU35
	.uleb128 .LVU39
	.uleb128 .LVU39
	.uleb128 .LVU42
	.uleb128 .LVU42
	.uleb128 .LVU48
	.uleb128 .LVU48
	.uleb128 .LVU52
.LLST12:
	.byte	0x6
	.4byte	.LVL8
	.byte	0x4
	.uleb128 .LVL8-.LVL8
	.uleb128 .LVL9-.LVL8
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL9-.LVL8
	.uleb128 .LVL10-.LVL8
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL10-.LVL8
	.uleb128 .LVL11-.LVL8
	.uleb128 0x8
	.byte	0x70
	.sleb128 0
	.byte	0x7c
	.sleb128 0
	.byte	0x25
	.byte	0x3f
	.byte	0x1a
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL11-.LVL8
	.uleb128 .LVL13-.LVL8
	.uleb128 0x8
	.byte	0x70
	.sleb128 0
	.byte	0x7c
	.sleb128 4
	.byte	0x25
	.byte	0x3f
	.byte	0x1a
	.byte	0x9f
	.byte	0
.LVUS14:
	.uleb128 .LVU40
	.uleb128 .LVU49
.LLST14:
	.byte	0x8
	.4byte	.LVL10
	.uleb128 .LVL12-.LVL10
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS17:
	.uleb128 .LVU67
	.uleb128 .LVU95
.LLST17:
	.byte	0x8
	.4byte	.LVL17
	.uleb128 .LVL26-.LVL17
	.uleb128 0x1
	.byte	0x54
	.byte	0
.LVUS18:
	.uleb128 .LVU70
	.uleb128 .LVU72
	.uleb128 .LVU72
	.uleb128 .LVU87
	.uleb128 .LVU87
	.uleb128 .LVU90
	.uleb128 .LVU90
	.uleb128 .LVU92
	.uleb128 .LVU92
	.uleb128 .LVU95
.LLST18:
	.byte	0x6
	.4byte	.LVL17
	.byte	0x4
	.uleb128 .LVL17-.LVL17
	.uleb128 .LVL18-.LVL17
	.uleb128 0x2
	.byte	0x4c
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL18-.LVL17
	.uleb128 .LVL22-.LVL17
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL22-.LVL17
	.uleb128 .LVL23-.LVL17
	.uleb128 0x3
	.byte	0x70
	.sleb128 4
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL23-.LVL17
	.uleb128 .LVL25-.LVL17
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL25-.LVL17
	.uleb128 .LVL26-.LVL17
	.uleb128 0x3
	.byte	0x71
	.sleb128 -4
	.byte	0x9f
	.byte	0
.LVUS20:
	.uleb128 .LVU75
	.uleb128 .LVU78
	.uleb128 .LVU78
	.uleb128 .LVU81
	.uleb128 .LVU81
	.uleb128 .LVU87
	.uleb128 .LVU87
	.uleb128 .LVU91
	.uleb128 .LVU91
	.uleb128 .LVU95
.LLST20:
	.byte	0x6
	.4byte	.LVL19
	.byte	0x4
	.uleb128 .LVL19-.LVL19
	.uleb128 .LVL20-.LVL19
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL20-.LVL19
	.uleb128 .LVL21-.LVL19
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL21-.LVL19
	.uleb128 .LVL22-.LVL19
	.uleb128 0x8
	.byte	0x74
	.sleb128 0
	.byte	0x70
	.sleb128 0
	.byte	0x25
	.byte	0x3f
	.byte	0x1a
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL22-.LVL19
	.uleb128 .LVL24-.LVL19
	.uleb128 0x8
	.byte	0x74
	.sleb128 0
	.byte	0x70
	.sleb128 4
	.byte	0x25
	.byte	0x3f
	.byte	0x1a
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL24-.LVL19
	.uleb128 .LVL26-.LVL19
	.uleb128 0x8
	.byte	0x74
	.sleb128 0
	.byte	0x71
	.sleb128 0
	.byte	0x25
	.byte	0x3f
	.byte	0x1a
	.byte	0x9f
	.byte	0
.LVUS22:
	.uleb128 .LVU79
	.uleb128 .LVU88
.LLST22:
	.byte	0x8
	.4byte	.LVL21
	.uleb128 .LVL23-.LVL21
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS24:
	.uleb128 0
	.uleb128 .LVU115
	.uleb128 .LVU125
	.uleb128 .LVU126
	.uleb128 .LVU126
	.uleb128 .LVU127
	.uleb128 .LVU127
	.uleb128 0
.LLST24:
	.byte	0x6
	.4byte	.LVL29
	.byte	0x4
	.uleb128 .LVL29-.LVL29
	.uleb128 .LVL30-.LVL29
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL32-.LVL29
	.uleb128 .LVL33-.LVL29
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL33-.LVL29
	.uleb128 .LVL34-.LVL29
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
	.uleb128 .LVL34-.LVL29
	.uleb128 .LFE1-.LVL29
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS25:
	.uleb128 .LVU131
	.uleb128 .LVU134
	.uleb128 .LVU134
	.uleb128 .LVU149
	.uleb128 .LVU149
	.uleb128 .LVU152
	.uleb128 .LVU152
	.uleb128 0
.LLST25:
	.byte	0x6
	.4byte	.LVL35
	.byte	0x4
	.uleb128 .LVL35-.LVL35
	.uleb128 .LVL36-.LVL35
	.uleb128 0x2
	.byte	0x4c
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL36-.LVL35
	.uleb128 .LVL40-.LVL35
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL40-.LVL35
	.uleb128 .LVL41-.LVL35
	.uleb128 0x3
	.byte	0x7c
	.sleb128 4
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL41-.LVL35
	.uleb128 .LFE2-.LVL35
	.uleb128 0x1
	.byte	0x5c
	.byte	0
.LVUS27:
	.uleb128 .LVU137
	.uleb128 .LVU140
	.uleb128 .LVU140
	.uleb128 .LVU143
	.uleb128 .LVU143
	.uleb128 .LVU149
	.uleb128 .LVU149
	.uleb128 0
.LLST27:
	.byte	0x6
	.4byte	.LVL37
	.byte	0x4
	.uleb128 .LVL37-.LVL37
	.uleb128 .LVL38-.LVL37
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL38-.LVL37
	.uleb128 .LVL39-.LVL37
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL39-.LVL37
	.uleb128 .LVL40-.LVL37
	.uleb128 0x8
	.byte	0x70
	.sleb128 0
	.byte	0x7c
	.sleb128 0
	.byte	0x25
	.byte	0x3f
	.byte	0x1a
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL40-.LVL37
	.uleb128 .LFE2-.LVL37
	.uleb128 0x8
	.byte	0x70
	.sleb128 0
	.byte	0x7c
	.sleb128 4
	.byte	0x25
	.byte	0x3f
	.byte	0x1a
	.byte	0x9f
	.byte	0
.LVUS29:
	.uleb128 .LVU141
	.uleb128 .LVU150
.LLST29:
	.byte	0x8
	.4byte	.LVL39
	.uleb128 .LVL41-.LVL39
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS59:
	.uleb128 .LVU371
	.uleb128 .LVU383
	.uleb128 .LVU383
	.uleb128 0
.LLST59:
	.byte	0x6
	.4byte	.LVL90
	.byte	0x4
	.uleb128 .LVL90-.LVL90
	.uleb128 .LVL93-.LVL90
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL93-.LVL90
	.uleb128 .LFE6-.LVL90
	.uleb128 0x5
	.byte	0x3
	.4byte	last_ticks
	.byte	0
.LVUS60:
	.uleb128 .LVU374
	.uleb128 .LVU381
.LLST60:
	.byte	0x8
	.4byte	.LVL91
	.uleb128 .LVL92-.LVL91
	.uleb128 0x6
	.byte	0x74
	.sleb128 0
	.byte	0x70
	.sleb128 0
	.byte	0x1c
	.byte	0x9f
	.byte	0
.Ldebug_loc3:
	.section	.debug_aranges,"",%progbits
	.4byte	0x4c
	.2byte	0x2
	.4byte	.Ldebug_info0
	.byte	0x4
	.byte	0
	.2byte	0
	.2byte	0
	.4byte	.LFB4
	.4byte	.LFE4-.LFB4
	.4byte	.LFB1
	.4byte	.LFE1-.LFB1
	.4byte	.LFB2
	.4byte	.LFE2-.LFB2
	.4byte	.LFB5
	.4byte	.LFE5-.LFB5
	.4byte	.LFB6
	.4byte	.LFE6-.LFB6
	.4byte	.LFB7
	.4byte	.LFE7-.LFB7
	.4byte	.LFB8
	.4byte	.LFE8-.LFB8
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
.LLRL4:
	.byte	0x5
	.4byte	.LBB34
	.byte	0x4
	.uleb128 .LBB34-.LBB34
	.uleb128 .LBE34-.LBB34
	.byte	0x4
	.uleb128 .LBB35-.LBB34
	.uleb128 .LBE35-.LBB34
	.byte	0
.LLRL7:
	.byte	0x5
	.4byte	.LBB38
	.byte	0x4
	.uleb128 .LBB38-.LBB38
	.uleb128 .LBE38-.LBB38
	.byte	0x4
	.uleb128 .LBB41-.LBB38
	.uleb128 .LBE41-.LBB38
	.byte	0
.LLRL9:
	.byte	0x5
	.4byte	.LBB42
	.byte	0x4
	.uleb128 .LBB42-.LBB42
	.uleb128 .LBE42-.LBB42
	.byte	0x4
	.uleb128 .LBB54-.LBB42
	.uleb128 .LBE54-.LBB42
	.byte	0
.LLRL11:
	.byte	0x5
	.4byte	.LBB44
	.byte	0x4
	.uleb128 .LBB44-.LBB44
	.uleb128 .LBE44-.LBB44
	.byte	0x4
	.uleb128 .LBB51-.LBB44
	.uleb128 .LBE51-.LBB44
	.byte	0x4
	.uleb128 .LBB52-.LBB44
	.uleb128 .LBE52-.LBB44
	.byte	0
.LLRL13:
	.byte	0x5
	.4byte	.LBB45
	.byte	0x4
	.uleb128 .LBB45-.LBB45
	.uleb128 .LBE45-.LBB45
	.byte	0x4
	.uleb128 .LBB49-.LBB45
	.uleb128 .LBE49-.LBB45
	.byte	0x4
	.uleb128 .LBB50-.LBB45
	.uleb128 .LBE50-.LBB45
	.byte	0
.LLRL15:
	.byte	0x5
	.4byte	.LBB57
	.byte	0x4
	.uleb128 .LBB57-.LBB57
	.uleb128 .LBE57-.LBB57
	.byte	0x4
	.uleb128 .LBB60-.LBB57
	.uleb128 .LBE60-.LBB57
	.byte	0
.LLRL16:
	.byte	0x5
	.4byte	.LBB61
	.byte	0x4
	.uleb128 .LBB61-.LBB61
	.uleb128 .LBE61-.LBB61
	.byte	0x4
	.uleb128 .LBB73-.LBB61
	.uleb128 .LBE73-.LBB61
	.byte	0
.LLRL19:
	.byte	0x5
	.4byte	.LBB63
	.byte	0x4
	.uleb128 .LBB63-.LBB63
	.uleb128 .LBE63-.LBB63
	.byte	0x4
	.uleb128 .LBB70-.LBB63
	.uleb128 .LBE70-.LBB63
	.byte	0x4
	.uleb128 .LBB71-.LBB63
	.uleb128 .LBE71-.LBB63
	.byte	0
.LLRL21:
	.byte	0x5
	.4byte	.LBB64
	.byte	0x4
	.uleb128 .LBB64-.LBB64
	.uleb128 .LBE64-.LBB64
	.byte	0x4
	.uleb128 .LBB68-.LBB64
	.uleb128 .LBE68-.LBB64
	.byte	0x4
	.uleb128 .LBB69-.LBB64
	.uleb128 .LBE69-.LBB64
	.byte	0
.LLRL23:
	.byte	0x5
	.4byte	.LBB76
	.byte	0x4
	.uleb128 .LBB76-.LBB76
	.uleb128 .LBE76-.LBB76
	.byte	0x4
	.uleb128 .LBB79-.LBB76
	.uleb128 .LBE79-.LBB76
	.byte	0
.LLRL26:
	.byte	0x5
	.4byte	.LBB87
	.byte	0x4
	.uleb128 .LBB87-.LBB87
	.uleb128 .LBE87-.LBB87
	.byte	0x4
	.uleb128 .LBB94-.LBB87
	.uleb128 .LBE94-.LBB87
	.byte	0x4
	.uleb128 .LBB95-.LBB87
	.uleb128 .LBE95-.LBB87
	.byte	0
.LLRL28:
	.byte	0x5
	.4byte	.LBB88
	.byte	0x4
	.uleb128 .LBB88-.LBB88
	.uleb128 .LBE88-.LBB88
	.byte	0x4
	.uleb128 .LBB92-.LBB88
	.uleb128 .LBE92-.LBB88
	.byte	0x4
	.uleb128 .LBB93-.LBB88
	.uleb128 .LBE93-.LBB88
	.byte	0
.LLRL32:
	.byte	0x5
	.4byte	.LBB137
	.byte	0x4
	.uleb128 .LBB137-.LBB137
	.uleb128 .LBE137-.LBB137
	.byte	0x4
	.uleb128 .LBB140-.LBB137
	.uleb128 .LBE140-.LBB137
	.byte	0
.LLRL33:
	.byte	0x5
	.4byte	.LBB141
	.byte	0x4
	.uleb128 .LBB141-.LBB141
	.uleb128 .LBE141-.LBB141
	.byte	0x4
	.uleb128 .LBB153-.LBB141
	.uleb128 .LBE153-.LBB141
	.byte	0
.LLRL36:
	.byte	0x5
	.4byte	.LBB143
	.byte	0x4
	.uleb128 .LBB143-.LBB143
	.uleb128 .LBE143-.LBB143
	.byte	0x4
	.uleb128 .LBB150-.LBB143
	.uleb128 .LBE150-.LBB143
	.byte	0x4
	.uleb128 .LBB151-.LBB143
	.uleb128 .LBE151-.LBB143
	.byte	0
.LLRL38:
	.byte	0x5
	.4byte	.LBB144
	.byte	0x4
	.uleb128 .LBB144-.LBB144
	.uleb128 .LBE144-.LBB144
	.byte	0x4
	.uleb128 .LBB148-.LBB144
	.uleb128 .LBE148-.LBB144
	.byte	0x4
	.uleb128 .LBB149-.LBB144
	.uleb128 .LBE149-.LBB144
	.byte	0
.LLRL40:
	.byte	0x5
	.4byte	.LBB156
	.byte	0x4
	.uleb128 .LBB156-.LBB156
	.uleb128 .LBE156-.LBB156
	.byte	0x4
	.uleb128 .LBB159-.LBB156
	.uleb128 .LBE159-.LBB156
	.byte	0
.LLRL41:
	.byte	0x5
	.4byte	.LBB160
	.byte	0x4
	.uleb128 .LBB160-.LBB160
	.uleb128 .LBE160-.LBB160
	.byte	0x4
	.uleb128 .LBB179-.LBB160
	.uleb128 .LBE179-.LBB160
	.byte	0
.LLRL43:
	.byte	0x5
	.4byte	.LBB162
	.byte	0x4
	.uleb128 .LBB162-.LBB162
	.uleb128 .LBE162-.LBB162
	.byte	0x4
	.uleb128 .LBB169-.LBB162
	.uleb128 .LBE169-.LBB162
	.byte	0x4
	.uleb128 .LBB170-.LBB162
	.uleb128 .LBE170-.LBB162
	.byte	0
.LLRL45:
	.byte	0x5
	.4byte	.LBB163
	.byte	0x4
	.uleb128 .LBB163-.LBB163
	.uleb128 .LBE163-.LBB163
	.byte	0x4
	.uleb128 .LBB167-.LBB163
	.uleb128 .LBE167-.LBB163
	.byte	0x4
	.uleb128 .LBB168-.LBB163
	.uleb128 .LBE168-.LBB163
	.byte	0
.LLRL47:
	.byte	0x5
	.4byte	.LBB172
	.byte	0x4
	.uleb128 .LBB172-.LBB172
	.uleb128 .LBE172-.LBB172
	.byte	0x4
	.uleb128 .LBB180-.LBB172
	.uleb128 .LBE180-.LBB172
	.byte	0
.LLRL48:
	.byte	0x5
	.4byte	.LBB174
	.byte	0x4
	.uleb128 .LBB174-.LBB174
	.uleb128 .LBE174-.LBB174
	.byte	0x4
	.uleb128 .LBB177-.LBB174
	.uleb128 .LBE177-.LBB174
	.byte	0
.LLRL49:
	.byte	0x5
	.4byte	.LBB183
	.byte	0x4
	.uleb128 .LBB183-.LBB183
	.uleb128 .LBE183-.LBB183
	.byte	0x4
	.uleb128 .LBB186-.LBB183
	.uleb128 .LBE186-.LBB183
	.byte	0
.LLRL51:
	.byte	0x5
	.4byte	.LBB189
	.byte	0x4
	.uleb128 .LBB189-.LBB189
	.uleb128 .LBE189-.LBB189
	.byte	0x4
	.uleb128 .LBB196-.LBB189
	.uleb128 .LBE196-.LBB189
	.byte	0x4
	.uleb128 .LBB197-.LBB189
	.uleb128 .LBE197-.LBB189
	.byte	0
.LLRL53:
	.byte	0x5
	.4byte	.LBB190
	.byte	0x4
	.uleb128 .LBB190-.LBB190
	.uleb128 .LBE190-.LBB190
	.byte	0x4
	.uleb128 .LBB194-.LBB190
	.uleb128 .LBE194-.LBB190
	.byte	0x4
	.uleb128 .LBB195-.LBB190
	.uleb128 .LBE195-.LBB190
	.byte	0
.LLRL55:
	.byte	0x5
	.4byte	.LBB200
	.byte	0x4
	.uleb128 .LBB200-.LBB200
	.uleb128 .LBE200-.LBB200
	.byte	0x4
	.uleb128 .LBB203-.LBB200
	.uleb128 .LBE203-.LBB200
	.byte	0
.LLRL56:
	.byte	0x5
	.4byte	.LBB204
	.byte	0x4
	.uleb128 .LBB204-.LBB204
	.uleb128 .LBE204-.LBB204
	.byte	0x4
	.uleb128 .LBB211-.LBB204
	.uleb128 .LBE211-.LBB204
	.byte	0
.LLRL58:
	.byte	0x5
	.4byte	.LBB206
	.byte	0x4
	.uleb128 .LBB206-.LBB206
	.uleb128 .LBE206-.LBB206
	.byte	0x4
	.uleb128 .LBB209-.LBB206
	.uleb128 .LBE209-.LBB206
	.byte	0
.LLRL62:
	.byte	0x5
	.4byte	.LBB216
	.byte	0x4
	.uleb128 .LBB216-.LBB216
	.uleb128 .LBE216-.LBB216
	.byte	0x4
	.uleb128 .LBB220-.LBB216
	.uleb128 .LBE220-.LBB216
	.byte	0x4
	.uleb128 .LBB221-.LBB216
	.uleb128 .LBE221-.LBB216
	.byte	0
.LLRL65:
	.byte	0x5
	.4byte	.LBB222
	.byte	0x4
	.uleb128 .LBB222-.LBB222
	.uleb128 .LBE222-.LBB222
	.byte	0x4
	.uleb128 .LBB225-.LBB222
	.uleb128 .LBE225-.LBB222
	.byte	0
.LLRL72:
	.byte	0x7
	.4byte	.LFB4
	.uleb128 .LFE4-.LFB4
	.byte	0x7
	.4byte	.LFB1
	.uleb128 .LFE1-.LFB1
	.byte	0x7
	.4byte	.LFB2
	.uleb128 .LFE2-.LFB2
	.byte	0x7
	.4byte	.LFB5
	.uleb128 .LFE5-.LFB5
	.byte	0x7
	.4byte	.LFB6
	.uleb128 .LFE6-.LFB6
	.byte	0x7
	.4byte	.LFB7
	.uleb128 .LFE7-.LFB7
	.byte	0x7
	.4byte	.LFB8
	.uleb128 .LFE8-.LFB8
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"",%progbits
.Ldebug_line0:
	.section	.debug_str,"MS",%progbits,1
.LASF33:
	.ascii	"platform.c\000"
.LASF27:
	.ascii	"shift\000"
.LASF37:
	.ascii	"wait_clear\000"
.LASF10:
	.ascii	"uintptr_t\000"
.LASF16:
	.ascii	"kind\000"
.LASF21:
	.ascii	"start\000"
.LASF22:
	.ascii	"ticks\000"
.LASF28:
	.ascii	"digit\000"
.LASF31:
	.ascii	"char\000"
.LASF17:
	.ascii	"status\000"
.LASF6:
	.ascii	"unsigned char\000"
.LASF35:
	.ascii	"millis\000"
.LASF8:
	.ascii	"long unsigned int\000"
.LASF7:
	.ascii	"short unsigned int\000"
.LASF30:
	.ascii	"serial_puts\000"
.LASF12:
	.ascii	"remainder_ticks\000"
.LASF32:
	.ascii	"GNU C11 13.2.1 20231009 -mcpu=cortex-a8 -mfloat-abi"
	.ascii	"=soft -mno-unaligned-access -mthumb -march=armv7-a+"
	.ascii	"sec -g -O2 -std=gnu11 -ffreestanding -fno-builtin -"
	.ascii	"fno-tree-loop-distribute-patterns -fno-stack-protec"
	.ascii	"tor -fno-pie -fcommon -ffunction-sections -fdata-se"
	.ascii	"ctions -fno-unwind-tables -fno-asynchronous-unwind-"
	.ascii	"tables\000"
.LASF24:
	.ascii	"sctlr\000"
.LASF11:
	.ascii	"last_ticks\000"
.LASF19:
	.ascii	"fault_report\000"
.LASF1:
	.ascii	"unsigned int\000"
.LASF18:
	.ascii	"address\000"
.LASF0:
	.ascii	"long long unsigned int\000"
.LASF13:
	.ascii	"milliseconds\000"
.LASF5:
	.ascii	"long long int\000"
.LASF25:
	.ascii	"mask\000"
.LASF36:
	.ascii	"require_clear\000"
.LASF29:
	.ascii	"serial_hex\000"
.LASF3:
	.ascii	"short int\000"
.LASF20:
	.ascii	"tim_delay\000"
.LASF15:
	.ascii	"boot_sctlr_before\000"
.LASF26:
	.ascii	"tries\000"
.LASF9:
	.ascii	"uint32_t\000"
.LASF4:
	.ascii	"long int\000"
.LASF34:
	.ascii	"/home/herbert/Documentos/OCLM2/.bbb_thumb_i3u3iwpc/"
	.ascii	"origem\000"
.LASF2:
	.ascii	"signed char\000"
.LASF14:
	.ascii	"net_stage\000"
.LASF38:
	.ascii	"serial_char\000"
.LASF23:
	.ascii	"platform_init\000"
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
