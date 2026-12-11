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
	.file	"mdio_min.c"
@ GNU C11 (15:13.2.rel1-2) version 13.2.1 20231009 (arm-none-eabi)
@	compiled by GNU C version 13.2.0, GMP version 6.3.0, MPFR version 4.2.1, MPC version 1.3.1, isl version isl-0.26-GMP

@ GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
@ options passed: -mcpu=cortex-a8 -mfloat-abi=soft -mno-unaligned-access -mthumb -march=armv7-a+sec -g -O2 -std=gnu11 -ffreestanding -fno-builtin -fno-tree-loop-distribute-patterns -fno-stack-protector -fno-pie -fcommon -ffunction-sections -fdata-sections -fno-unwind-tables -fno-asynchronous-unwind-tables
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 1 "mdio_min.c"
	.section	.rodata.mdio_wait_idle.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"MDIO TIMEOUT: CONTROL=0x%x USERACCESS=0x%x\015\012\000"
	.section	.text.mdio_wait_idle,"ax",%progbits
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	mdio_wait_idle, %function
mdio_wait_idle:
.LVL0:
.LFB0:
	.loc 1 54 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 55 5 view .LVU1
@ mdio_min.c:54: {
	.loc 1 54 1 is_stmt 0 view .LVU2
	push	{r3, r4, r5, r6, r7, lr}	@
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	.cfi_offset 4, -20
	.cfi_offset 5, -16
	.cfi_offset 6, -12
	.cfi_offset 7, -8
	.cfi_offset 14, -4
@ mdio_min.c:54: {
	.loc 1 54 1 view .LVU3
	mov	r7, r0	@ base, tmp131
@ mdio_min.c:55:     uint32_t start = millis();
	.loc 1 55 22 view .LVU4
	bl	millis		@
.LVL1:
@ mdio_min.c:57:     while (HWREG(base + MDIO_USERACCESS0) & MDIO_USERACCESS0_GO) {
	.loc 1 57 11 view .LVU5
	movw	r4, #16960	@ ivtmp_26,
@ mdio_min.c:57:     while (HWREG(base + MDIO_USERACCESS0) & MDIO_USERACCESS0_GO) {
	.loc 1 57 46 view .LVU6
	add	r6, r7, #128	@ _23, base,
@ mdio_min.c:57:     while (HWREG(base + MDIO_USERACCESS0) & MDIO_USERACCESS0_GO) {
	.loc 1 57 11 view .LVU7
	movt	r4, 15	@ ivtmp_26,
@ mdio_min.c:55:     uint32_t start = millis();
	.loc 1 55 22 view .LVU8
	mov	r5, r0	@ start, tmp132
.LVL2:
	.loc 1 56 5 is_stmt 1 view .LVU9
	.loc 1 57 5 view .LVU10
@ mdio_min.c:57:     while (HWREG(base + MDIO_USERACCESS0) & MDIO_USERACCESS0_GO) {
	.loc 1 57 11 is_stmt 0 view .LVU11
	b	.L2		@
.LVL3:
.L5:
@ mdio_min.c:58:         if ((uint32_t)(millis() - start) >= 25U || --spins == 0) {
	.loc 1 58 24 view .LVU12
	bl	millis		@
.LVL4:
@ mdio_min.c:58:         if ((uint32_t)(millis() - start) >= 25U || --spins == 0) {
	.loc 1 58 33 discriminator 1 view .LVU13
	subs	r0, r0, r5	@ tmp128, tmp133, start
@ mdio_min.c:58:         if ((uint32_t)(millis() - start) >= 25U || --spins == 0) {
	.loc 1 58 12 discriminator 1 view .LVU14
	cmp	r0, #24	@ tmp128,
	bhi	.L3		@,
@ mdio_min.c:58:         if ((uint32_t)(millis() - start) >= 25U || --spins == 0) {
	.loc 1 58 49 discriminator 1 view .LVU15
	subs	r4, r4, #1	@ ivtmp_26, ivtmp_26,
	beq	.L3		@,
.L2:
	.loc 1 58 9 is_stmt 1 view .LVU16
	.loc 1 57 12 view .LVU17
@ mdio_min.c:57:     while (HWREG(base + MDIO_USERACCESS0) & MDIO_USERACCESS0_GO) {
	.loc 1 57 13 is_stmt 0 view .LVU18
	ldr	r3, [r6]	@ _10, *_23
@ mdio_min.c:57:     while (HWREG(base + MDIO_USERACCESS0) & MDIO_USERACCESS0_GO) {
	.loc 1 57 12 view .LVU19
	cmp	r3, #0	@ _10,
	blt	.L5		@,
@ mdio_min.c:64:     return TRUE;
	.loc 1 64 12 view .LVU20
	movs	r0, #1	@ <retval>,
@ mdio_min.c:65: }
	.loc 1 65 1 view .LVU21
	pop	{r3, r4, r5, r6, r7, pc}	@
.LVL5:
.L3:
	.loc 1 59 13 is_stmt 1 view .LVU22
	ldr	r1, [r7, #4]	@ _5, *_4
	movw	r0, #:lower16:.LC0	@,
	ldr	r2, [r7, #128]	@ _7, *_23
	movt	r0, #:upper16:.LC0	@,
	bl	ConsolePrintf		@
.LVL6:
	.loc 1 61 13 view .LVU23
@ mdio_min.c:61:             return FALSE;
	.loc 1 61 20 is_stmt 0 view .LVU24
	movs	r0, #0	@ <retval>,
@ mdio_min.c:65: }
	.loc 1 65 1 view .LVU25
	pop	{r3, r4, r5, r6, r7, pc}	@
	.loc 1 65 1 view .LVU26
	.cfi_endproc
.LFE0:
	.size	mdio_wait_idle, .-mdio_wait_idle
	.section	.text.MDIOPhyRegRead,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	MDIOPhyRegRead
	.syntax unified
	.thumb
	.thumb_func
	.type	MDIOPhyRegRead, %function
MDIOPhyRegRead:
.LVL7:
.LFB1:
	.loc 1 96 1 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 97 5 view .LVU28
@ mdio_min.c:96: {
	.loc 1 96 1 is_stmt 0 view .LVU29
	push	{r3, r4, r5, r6, r7, lr}	@
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	.cfi_offset 4, -20
	.cfi_offset 5, -16
	.cfi_offset 6, -12
	.cfi_offset 7, -8
	.cfi_offset 14, -4
@ mdio_min.c:96: {
	.loc 1 96 1 view .LVU30
	mov	r6, r3	@ dataPtr, tmp146
@ mdio_min.c:97:     *dataPtr = 0xffffU;
	.loc 1 97 14 view .LVU31
	movw	r3, #65535	@ tmp134,
.LVL8:
	.loc 1 97 14 view .LVU32
	strh	r3, [r6]	@ movhi	@ tmp134, *dataPtr_18(D)
	.loc 1 98 5 is_stmt 1 view .LVU33
@ mdio_min.c:96: {
	.loc 1 96 1 is_stmt 0 view .LVU34
	mov	r5, r0	@ baseAddr, tmp143
	mov	r7, r1	@ phyAddr, tmp144
	mov	r4, r2	@ regNum, tmp145
@ mdio_min.c:98:     if (!mdio_wait_idle(baseAddr)) return FALSE;
	.loc 1 98 10 view .LVU35
	bl	mdio_wait_idle		@
.LVL9:
@ mdio_min.c:98:     if (!mdio_wait_idle(baseAddr)) return FALSE;
	.loc 1 98 8 discriminator 1 view .LVU36
	cbnz	r0, .L10	@ tmp147,
.L12:
@ mdio_min.c:98:     if (!mdio_wait_idle(baseAddr)) return FALSE;
	.loc 1 98 43 discriminator 1 view .LVU37
	movs	r0, #0	@ <retval>,
@ mdio_min.c:116: }
	.loc 1 116 1 view .LVU38
	pop	{r3, r4, r5, r6, r7, pc}	@
.LVL10:
.L10:
	.loc 1 100 5 is_stmt 1 view .LVU39
@ mdio_min.c:102:                               |((regNum & PHY_REG_MASK) << PHY_REG_SHIFT)
	.loc 1 102 52 is_stmt 0 view .LVU40
	lsls	r2, r4, #21	@ tmp135, regNum,
@ mdio_min.c:103:                               |((phyAddr & PHY_ADDR_MASK) << PHY_ADDR_SHIFT));
	.loc 1 103 53 view .LVU41
	lsls	r1, r7, #16	@ tmp137, phyAddr,
@ mdio_min.c:102:                               |((regNum & PHY_REG_MASK) << PHY_REG_SHIFT)
	.loc 1 102 52 view .LVU42
	and	r2, r2, #65011712	@ tmp136, tmp135,
@ mdio_min.c:103:                               |((phyAddr & PHY_ADDR_MASK) << PHY_ADDR_SHIFT));
	.loc 1 103 53 view .LVU43
	and	r1, r1, #2031616	@ tmp138, tmp137,
@ mdio_min.c:103:                               |((phyAddr & PHY_ADDR_MASK) << PHY_ADDR_SHIFT));
	.loc 1 103 31 view .LVU44
	orrs	r2, r2, r1	@, tmp139, tmp136, tmp138
@ mdio_min.c:105:     if (!mdio_wait_idle(baseAddr)) return FALSE;
	.loc 1 105 10 view .LVU45
	mov	r0, r5	@, baseAddr
@ mdio_min.c:103:                               |((phyAddr & PHY_ADDR_MASK) << PHY_ADDR_SHIFT));
	.loc 1 103 31 view .LVU46
	orr	r2, r2, #-2147483648	@ _9, tmp139,
@ mdio_min.c:101:                            = (MDIO_USERACCESS0_READ | MDIO_USERACCESS0_GO
	.loc 1 101 28 view .LVU47
	str	r2, [r5, #128]	@ _9, *_8
	.loc 1 105 5 is_stmt 1 view .LVU48
@ mdio_min.c:105:     if (!mdio_wait_idle(baseAddr)) return FALSE;
	.loc 1 105 10 is_stmt 0 view .LVU49
	bl	mdio_wait_idle		@
.LVL11:
@ mdio_min.c:105:     if (!mdio_wait_idle(baseAddr)) return FALSE;
	.loc 1 105 8 discriminator 1 view .LVU50
	cmp	r0, #0	@ tmp148
	beq	.L12	@
	.loc 1 108 5 is_stmt 1 view .LVU51
@ mdio_min.c:108:     if((HWREG(baseAddr + MDIO_USERACCESS0)) & MDIO_USERACCESS0_ACK)
	.loc 1 108 10 is_stmt 0 view .LVU52
	ldr	r3, [r5, #128]	@ _11, *_8
@ mdio_min.c:108:     if((HWREG(baseAddr + MDIO_USERACCESS0)) & MDIO_USERACCESS0_ACK)
	.loc 1 108 7 view .LVU53
	lsls	r3, r3, #2	@, _11,
	bpl	.L12		@,
	.loc 1 110 9 is_stmt 1 view .LVU54
@ mdio_min.c:110:         *dataPtr = (unsigned short)((HWREG(baseAddr + MDIO_USERACCESS0))
	.loc 1 110 39 is_stmt 0 view .LVU55
	ldr	r3, [r5, #128]	@ _13, *_8
@ mdio_min.c:112:         return TRUE;
	.loc 1 112 16 view .LVU56
	movs	r0, #1	@ <retval>,
@ mdio_min.c:110:         *dataPtr = (unsigned short)((HWREG(baseAddr + MDIO_USERACCESS0))
	.loc 1 110 20 view .LVU57
	uxth	r3, r3	@ _14, _13
@ mdio_min.c:110:         *dataPtr = (unsigned short)((HWREG(baseAddr + MDIO_USERACCESS0))
	.loc 1 110 18 view .LVU58
	strh	r3, [r6]	@ movhi	@ _14, *dataPtr_18(D)
	.loc 1 112 9 is_stmt 1 view .LVU59
@ mdio_min.c:116: }
	.loc 1 116 1 is_stmt 0 view .LVU60
	pop	{r3, r4, r5, r6, r7, pc}	@
	.loc 1 116 1 view .LVU61
	.cfi_endproc
.LFE1:
	.size	MDIOPhyRegRead, .-MDIOPhyRegRead
	.section	.text.minimal_mdio_write,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	minimal_mdio_write
	.syntax unified
	.thumb
	.thumb_func
	.type	minimal_mdio_write, %function
minimal_mdio_write:
.LVL12:
.LFB2:
	.loc 1 131 1 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 132 5 view .LVU63
@ mdio_min.c:131: {
	.loc 1 131 1 is_stmt 0 view .LVU64
	push	{r3, r4, r5, r6, r7, lr}	@
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	.cfi_offset 4, -20
	.cfi_offset 5, -16
	.cfi_offset 6, -12
	.cfi_offset 7, -8
	.cfi_offset 14, -4
@ mdio_min.c:131: {
	.loc 1 131 1 view .LVU65
	mov	r5, r0	@ baseAddr, tmp136
	mov	r6, r1	@ phyAddr, tmp137
	mov	r4, r2	@ regNum, tmp138
	mov	r7, r3	@ value, tmp139
@ mdio_min.c:132:     if (!mdio_wait_idle(baseAddr)) return FALSE;
	.loc 1 132 10 view .LVU66
	bl	mdio_wait_idle		@
.LVL13:
@ mdio_min.c:132:     if (!mdio_wait_idle(baseAddr)) return FALSE;
	.loc 1 132 8 discriminator 1 view .LVU67
	cbnz	r0, .L23	@ tmp140,
@ mdio_min.c:137: }
	.loc 1 137 1 view .LVU68
	pop	{r3, r4, r5, r6, r7, pc}	@
.LVL14:
.L23:
.LBB4:
.LBI4:
	.loc 1 129 14 is_stmt 1 view .LVU69
.LBB5:
	.loc 1 133 5 view .LVU70
@ mdio_min.c:134:         | ((regNum & PHY_REG_MASK) << PHY_REG_SHIFT)
	.loc 1 134 31 is_stmt 0 view .LVU71
	lsls	r2, r4, #21	@ tmp129, regNum,
@ mdio_min.c:135:         | ((phyAddr & PHY_ADDR_MASK) << PHY_ADDR_SHIFT) | value;
	.loc 1 135 32 view .LVU72
	lsls	r1, r6, #16	@ tmp132, phyAddr,
@ mdio_min.c:134:         | ((regNum & PHY_REG_MASK) << PHY_REG_SHIFT)
	.loc 1 134 31 view .LVU73
	and	r2, r2, #65011712	@ tmp130, tmp129,
@ mdio_min.c:135:         | ((phyAddr & PHY_ADDR_MASK) << PHY_ADDR_SHIFT) | value;
	.loc 1 135 32 view .LVU74
	and	r1, r1, #2031616	@ tmp133, tmp132,
@ mdio_min.c:135:         | ((phyAddr & PHY_ADDR_MASK) << PHY_ADDR_SHIFT) | value;
	.loc 1 135 42 view .LVU75
	orr	r3, r2, r7	@ tmp131, tmp130, value
@ mdio_min.c:136:     return mdio_wait_idle(baseAddr);
	.loc 1 136 12 view .LVU76
	mov	r0, r5	@, baseAddr
@ mdio_min.c:135:         | ((phyAddr & PHY_ADDR_MASK) << PHY_ADDR_SHIFT) | value;
	.loc 1 135 42 view .LVU77
	orrs	r3, r3, r1	@, tmp134, tmp131, tmp133
	orr	r3, r3, #-1073741824	@ _21, tmp134,
@ mdio_min.c:133:     HWREG(baseAddr + MDIO_USERACCESS0) = MDIO_USERACCESS0_WRITE | MDIO_USERACCESS0_GO
	.loc 1 133 55 view .LVU78
	str	r3, [r5, #128]	@ _21, *_20
	.loc 1 136 5 is_stmt 1 view .LVU79
.LBE5:
.LBE4:
@ mdio_min.c:137: }
	.loc 1 137 1 is_stmt 0 view .LVU80
	pop	{r3, r4, r5, r6, r7, lr}	@
	.cfi_restore 14
	.cfi_restore 7
	.cfi_restore 6
	.cfi_restore 5
	.cfi_restore 4
	.cfi_restore 3
	.cfi_def_cfa_offset 0
.LVL15:
.LBB7:
.LBB6:
@ mdio_min.c:136:     return mdio_wait_idle(baseAddr);
	.loc 1 136 12 view .LVU81
	b	mdio_wait_idle		@
.LVL16:
	.loc 1 136 12 view .LVU82
.LBE6:
.LBE7:
	.cfi_endproc
.LFE2:
	.size	minimal_mdio_write, .-minimal_mdio_write
	.section	.text.MDIOPhyRegWrite,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	MDIOPhyRegWrite
	.syntax unified
	.thumb
	.thumb_func
	.type	MDIOPhyRegWrite, %function
MDIOPhyRegWrite:
.LVL17:
.LFB3:
	.loc 1 140 1 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 141 5 view .LVU84
@ mdio_min.c:140: {
	.loc 1 140 1 is_stmt 0 view .LVU85
	push	{r3, r4, r5, r6, r7, lr}	@
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	.cfi_offset 4, -20
	.cfi_offset 5, -16
	.cfi_offset 6, -12
	.cfi_offset 7, -8
	.cfi_offset 14, -4
@ mdio_min.c:140: {
	.loc 1 140 1 view .LVU86
	mov	r5, r0	@ baseAddr, tmp135
.LVL18:
	.loc 1 140 1 view .LVU87
	mov	r4, r1	@ phyAddr, tmp136
.LVL19:
	.loc 1 140 1 view .LVU88
	mov	r6, r2	@ regNum, tmp137
.LVL20:
	.loc 1 140 1 view .LVU89
	mov	r7, r3	@ value, tmp138
.LVL21:
.LBB12:
.LBI12:
	.loc 1 129 14 is_stmt 1 view .LVU90
.LBB13:
	.loc 1 132 5 view .LVU91
@ mdio_min.c:132:     if (!mdio_wait_idle(baseAddr)) return FALSE;
	.loc 1 132 10 is_stmt 0 view .LVU92
	bl	mdio_wait_idle		@
.LVL22:
@ mdio_min.c:132:     if (!mdio_wait_idle(baseAddr)) return FALSE;
	.loc 1 132 8 discriminator 1 view .LVU93
	cbnz	r0, .L27	@ tmp139,
.LBE13:
.LBE12:
@ mdio_min.c:142: }
	.loc 1 142 1 view .LVU94
	pop	{r3, r4, r5, r6, r7, pc}	@
.LVL23:
.L27:
.LBB20:
.LBB18:
.LBB14:
.LBI14:
	.loc 1 129 14 is_stmt 1 view .LVU95
.LBB15:
	.loc 1 133 5 view .LVU96
@ mdio_min.c:135:         | ((phyAddr & PHY_ADDR_MASK) << PHY_ADDR_SHIFT) | value;
	.loc 1 135 32 is_stmt 0 view .LVU97
	lsls	r1, r4, #16	@ tmp129, phyAddr,
@ mdio_min.c:134:         | ((regNum & PHY_REG_MASK) << PHY_REG_SHIFT)
	.loc 1 134 31 view .LVU98
	lsls	r2, r6, #21	@ tmp132, regNum,
@ mdio_min.c:135:         | ((phyAddr & PHY_ADDR_MASK) << PHY_ADDR_SHIFT) | value;
	.loc 1 135 32 view .LVU99
	and	r1, r1, #2031616	@ tmp130, tmp129,
@ mdio_min.c:134:         | ((regNum & PHY_REG_MASK) << PHY_REG_SHIFT)
	.loc 1 134 31 view .LVU100
	and	r2, r2, #65011712	@ tmp133, tmp132,
@ mdio_min.c:135:         | ((phyAddr & PHY_ADDR_MASK) << PHY_ADDR_SHIFT) | value;
	.loc 1 135 42 view .LVU101
	orr	r3, r1, r7	@ tmp131, tmp130, value
@ mdio_min.c:136:     return mdio_wait_idle(baseAddr);
	.loc 1 136 12 view .LVU102
	mov	r0, r5	@, baseAddr
@ mdio_min.c:135:         | ((phyAddr & PHY_ADDR_MASK) << PHY_ADDR_SHIFT) | value;
	.loc 1 135 42 view .LVU103
	orrs	r3, r3, r2	@, tmp134, tmp131, tmp133
	orr	r3, r3, #-1073741824	@ _19, tmp134,
@ mdio_min.c:133:     HWREG(baseAddr + MDIO_USERACCESS0) = MDIO_USERACCESS0_WRITE | MDIO_USERACCESS0_GO
	.loc 1 133 55 view .LVU104
	str	r3, [r5, #128]	@ _19, *_18
	.loc 1 136 5 is_stmt 1 view .LVU105
.LBE15:
.LBE14:
.LBE18:
.LBE20:
@ mdio_min.c:142: }
	.loc 1 142 1 is_stmt 0 view .LVU106
	pop	{r3, r4, r5, r6, r7, lr}	@
	.cfi_restore 14
	.cfi_restore 7
	.cfi_restore 6
	.cfi_restore 5
	.cfi_restore 4
	.cfi_restore 3
	.cfi_def_cfa_offset 0
.LVL24:
.LBB21:
.LBB19:
.LBB17:
.LBB16:
@ mdio_min.c:136:     return mdio_wait_idle(baseAddr);
	.loc 1 136 12 view .LVU107
	b	mdio_wait_idle		@
.LVL25:
	.loc 1 136 12 view .LVU108
.LBE16:
.LBE17:
.LBE19:
.LBE21:
	.cfi_endproc
.LFE3:
	.size	MDIOPhyRegWrite, .-MDIOPhyRegWrite
	.section	.text.MDIOPhyAliveStatusGet,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	MDIOPhyAliveStatusGet
	.syntax unified
	.thumb
	.thumb_func
	.type	MDIOPhyAliveStatusGet, %function
MDIOPhyAliveStatusGet:
.LVL26:
.LFB4:
	.loc 1 154 1 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.loc 1 155 5 view .LVU110
@ mdio_min.c:155:     return (HWREG(baseAddr + MDIO_ALIVE));
	.loc 1 155 14 is_stmt 0 view .LVU111
	ldr	r0, [r0, #8]	@ <retval>, *_2
.LVL27:
@ mdio_min.c:156: }
	.loc 1 156 1 view .LVU112
	bx	lr	@
	.cfi_endproc
.LFE4:
	.size	MDIOPhyAliveStatusGet, .-MDIOPhyAliveStatusGet
	.section	.text.MDIOPhyLinkStatusGet,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	MDIOPhyLinkStatusGet
	.syntax unified
	.thumb
	.thumb_func
	.type	MDIOPhyLinkStatusGet, %function
MDIOPhyLinkStatusGet:
.LVL28:
.LFB5:
	.loc 1 169 1 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.loc 1 170 5 view .LVU114
@ mdio_min.c:170:     return (HWREG(baseAddr + MDIO_LINK));
	.loc 1 170 14 is_stmt 0 view .LVU115
	ldr	r0, [r0, #12]	@ <retval>, *_2
.LVL29:
@ mdio_min.c:171: }
	.loc 1 171 1 view .LVU116
	bx	lr	@
	.cfi_endproc
.LFE5:
	.size	MDIOPhyLinkStatusGet, .-MDIOPhyLinkStatusGet
	.global	__aeabi_uidiv
	.section	.text.MDIOInit,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	MDIOInit
	.syntax unified
	.thumb
	.thumb_func
	.type	MDIOInit, %function
MDIOInit:
.LVL30:
.LFB6:
	.loc 1 185 1 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 186 4 view .LVU118
@ mdio_min.c:185: {
	.loc 1 185 1 is_stmt 0 view .LVU119
	mov	r3, r1	@ tmp132, mdioInputFreq
.LVL31:
	.loc 1 188 4 is_stmt 1 view .LVU120
@ mdio_min.c:186:    unsigned int clkDiv = (mdioInputFreq/mdioOutputFreq) - 1;
	.loc 1 186 40 is_stmt 0 view .LVU121
	mov	r1, r2	@, tmp133
.LVL32:
@ mdio_min.c:185: {
	.loc 1 185 1 view .LVU122
	push	{r4, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 4, -8
	.cfi_offset 14, -4
@ mdio_min.c:185: {
	.loc 1 185 1 view .LVU123
	mov	r4, r0	@ tmp131, baseAddr
@ mdio_min.c:186:    unsigned int clkDiv = (mdioInputFreq/mdioOutputFreq) - 1;
	.loc 1 186 40 view .LVU124
	mov	r0, r3	@, tmp132
.LVL33:
	.loc 1 186 40 view .LVU125
	bl	__aeabi_uidiv		@
.LVL34:
@ mdio_min.c:186:    unsigned int clkDiv = (mdioInputFreq/mdioOutputFreq) - 1;
	.loc 1 186 17 view .LVU126
	subs	r3, r0, #1	@ clkDiv, tmp134,
@ mdio_min.c:188:    HWREG(baseAddr + MDIO_CONTROL) = ((clkDiv & MDIO_CONTROL_CLKDIV)
	.loc 1 188 64 view .LVU127
	uxth	r3, r3	@ tmp128, clkDiv
@ mdio_min.c:190:                                      | MDIO_CONTROL_FAULTENB);
	.loc 1 190 38 view .LVU128
	orr	r3, r3, #1073741824	@ _5, tmp128,
	orr	r3, r3, #262144	@ _5, _5,
@ mdio_min.c:188:    HWREG(baseAddr + MDIO_CONTROL) = ((clkDiv & MDIO_CONTROL_CLKDIV)
	.loc 1 188 53 view .LVU129
	str	r3, [r4, #4]	@ _5, *_4
@ mdio_min.c:191: }
	.loc 1 191 1 view .LVU130
	pop	{r4, pc}	@
	.loc 1 191 1 view .LVU131
	.cfi_endproc
.LFE6:
	.size	MDIOInit, .-MDIOInit
	.section	.text.MDIOContextSave,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	MDIOContextSave
	.syntax unified
	.thumb
	.thumb_func
	.type	MDIOContextSave, %function
MDIOContextSave:
.LVL35:
.LFB7:
	.loc 1 204 1 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.loc 1 205 5 view .LVU133
@ mdio_min.c:205:     contextPtr->mdioCtrl = HWREG(baseAddr + MDIO_CONTROL);
	.loc 1 205 29 is_stmt 0 view .LVU134
	ldr	r3, [r0, #4]	@ _3, *_2
@ mdio_min.c:205:     contextPtr->mdioCtrl = HWREG(baseAddr + MDIO_CONTROL);
	.loc 1 205 26 view .LVU135
	str	r3, [r1]	@ _3, contextPtr_6(D)->mdioCtrl
@ mdio_min.c:206: }
	.loc 1 206 1 view .LVU136
	bx	lr	@
	.cfi_endproc
.LFE7:
	.size	MDIOContextSave, .-MDIOContextSave
	.section	.text.MDIOContextRestore,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	MDIOContextRestore
	.syntax unified
	.thumb
	.thumb_func
	.type	MDIOContextRestore, %function
MDIOContextRestore:
.LVL36:
.LFB8:
	.loc 1 220 1 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.loc 1 221 5 view .LVU138
@ mdio_min.c:221:     HWREG(baseAddr + MDIO_CONTROL) = contextPtr->mdioCtrl;
	.loc 1 221 66 is_stmt 0 view .LVU139
	ldr	r3, [r1]	@ _3, contextPtr_6(D)->mdioCtrl
@ mdio_min.c:221:     HWREG(baseAddr + MDIO_CONTROL) = contextPtr->mdioCtrl;
	.loc 1 221 54 view .LVU140
	str	r3, [r0, #4]	@ _3, *_2
@ mdio_min.c:222: }
	.loc 1 222 1 view .LVU141
	bx	lr	@
	.cfi_endproc
.LFE8:
	.size	MDIOContextRestore, .-MDIOContextRestore
	.text
.Letext0:
	.file 2 "./drivers_C/include/mdio.h"
	.file 3 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdint.h"
	.file 4 "platform.h"
	.section	.debug_info,"",%progbits
.Ldebug_info0:
	.4byte	0x50c
	.2byte	0x5
	.byte	0x1
	.byte	0x4
	.4byte	.Ldebug_abbrev0
	.uleb128 0x10
	.4byte	.LASF31
	.byte	0x1d
	.4byte	.LASF32
	.4byte	.LASF33
	.4byte	.LLRL36
	.4byte	0
	.4byte	.Ldebug_line0
	.uleb128 0x3
	.byte	0x4
	.byte	0x7
	.4byte	.LASF0
	.uleb128 0x3
	.byte	0x8
	.byte	0x7
	.4byte	.LASF1
	.uleb128 0x3
	.byte	0x2
	.byte	0x7
	.4byte	.LASF2
	.uleb128 0x3
	.byte	0x1
	.byte	0x8
	.4byte	.LASF3
	.uleb128 0x11
	.4byte	.LASF34
	.byte	0x4
	.byte	0x2
	.byte	0x37
	.byte	0x10
	.4byte	0x5d
	.uleb128 0x12
	.4byte	.LASF35
	.byte	0x2
	.byte	0x38
	.byte	0x12
	.4byte	0x26
	.byte	0
	.byte	0
	.uleb128 0xd
	.4byte	.LASF8
	.byte	0x2
	.byte	0x39
	.byte	0x2
	.4byte	0x42
	.uleb128 0x3
	.byte	0x1
	.byte	0x6
	.4byte	.LASF4
	.uleb128 0x3
	.byte	0x2
	.byte	0x5
	.4byte	.LASF5
	.uleb128 0x3
	.byte	0x4
	.byte	0x5
	.4byte	.LASF6
	.uleb128 0x3
	.byte	0x8
	.byte	0x5
	.4byte	.LASF7
	.uleb128 0x13
	.4byte	0x34
	.uleb128 0xd
	.4byte	.LASF9
	.byte	0x3
	.byte	0x34
	.byte	0x1b
	.4byte	0x96
	.uleb128 0x3
	.byte	0x4
	.byte	0x7
	.4byte	.LASF10
	.uleb128 0x14
	.byte	0x4
	.byte	0x5
	.ascii	"int\000"
	.uleb128 0x15
	.4byte	.LASF36
	.byte	0x4
	.byte	0x7
	.byte	0x6
	.4byte	0xb7
	.uleb128 0x16
	.4byte	0xb7
	.uleb128 0x17
	.byte	0
	.uleb128 0x9
	.4byte	0xbc
	.uleb128 0x3
	.byte	0x1
	.byte	0x8
	.4byte	.LASF11
	.uleb128 0x18
	.4byte	.LASF37
	.byte	0x4
	.byte	0x9
	.byte	0xa
	.4byte	0x8a
	.uleb128 0x5
	.4byte	.LASF14
	.byte	0xdb
	.4byte	.LFB8
	.4byte	.LFE8-.LFB8
	.uleb128 0x1
	.byte	0x9c
	.4byte	0xfe
	.uleb128 0x6
	.4byte	.LASF12
	.byte	0xdb
	.byte	0x26
	.4byte	0x26
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x6
	.4byte	.LASF13
	.byte	0xdb
	.byte	0x3d
	.4byte	0xfe
	.uleb128 0x1
	.byte	0x51
	.byte	0
	.uleb128 0x9
	.4byte	0x5d
	.uleb128 0x5
	.4byte	.LASF15
	.byte	0xcb
	.4byte	.LFB7
	.4byte	.LFE7-.LFB7
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x132
	.uleb128 0x6
	.4byte	.LASF12
	.byte	0xcb
	.byte	0x23
	.4byte	0x26
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x6
	.4byte	.LASF13
	.byte	0xcb
	.byte	0x3a
	.4byte	0xfe
	.uleb128 0x1
	.byte	0x51
	.byte	0
	.uleb128 0x5
	.4byte	.LASF16
	.byte	0xb7
	.4byte	.LFB6
	.4byte	.LFE6-.LFB6
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x19c
	.uleb128 0x2
	.4byte	.LASF12
	.byte	0xb7
	.byte	0x1c
	.4byte	0x26
	.4byte	.LLST32
	.4byte	.LVUS32
	.uleb128 0x2
	.4byte	.LASF17
	.byte	0xb7
	.byte	0x33
	.4byte	0x26
	.4byte	.LLST33
	.4byte	.LVUS33
	.uleb128 0x2
	.4byte	.LASF18
	.byte	0xb8
	.byte	0x1c
	.4byte	0x26
	.4byte	.LLST34
	.4byte	.LVUS34
	.uleb128 0xa
	.4byte	.LASF28
	.byte	0xba
	.byte	0x11
	.4byte	0x26
	.4byte	.LLST35
	.4byte	.LVUS35
	.uleb128 0xb
	.4byte	.LVL34
	.4byte	0x506
	.byte	0
	.uleb128 0xc
	.4byte	.LASF19
	.byte	0xa8
	.4byte	0x26
	.4byte	.LFB5
	.4byte	.LFE5-.LFB5
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x1c8
	.uleb128 0x2
	.4byte	.LASF12
	.byte	0xa8
	.byte	0x30
	.4byte	0x26
	.4byte	.LLST31
	.4byte	.LVUS31
	.byte	0
	.uleb128 0xc
	.4byte	.LASF20
	.byte	0x99
	.4byte	0x26
	.4byte	.LFB4
	.4byte	.LFE4-.LFB4
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x1f4
	.uleb128 0x2
	.4byte	.LASF12
	.byte	0x99
	.byte	0x31
	.4byte	0x26
	.4byte	.LLST30
	.4byte	.LVUS30
	.byte	0
	.uleb128 0x5
	.4byte	.LASF21
	.byte	0x8a
	.4byte	.LFB3
	.4byte	.LFE3-.LFB3
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x30a
	.uleb128 0x2
	.4byte	.LASF12
	.byte	0x8a
	.byte	0x23
	.4byte	0x26
	.4byte	.LLST16
	.4byte	.LVUS16
	.uleb128 0x2
	.4byte	.LASF22
	.byte	0x8a
	.byte	0x3a
	.4byte	0x26
	.4byte	.LLST17
	.4byte	.LVUS17
	.uleb128 0x2
	.4byte	.LASF23
	.byte	0x8b
	.byte	0x23
	.4byte	0x26
	.4byte	.LLST18
	.4byte	.LVUS18
	.uleb128 0x2
	.4byte	.LASF24
	.byte	0x8b
	.byte	0x3a
	.4byte	0x34
	.4byte	.LLST19
	.4byte	.LVUS19
	.uleb128 0x19
	.4byte	0x30a
	.4byte	.LBI12
	.byte	.LVU90
	.4byte	.LLRL20
	.byte	0x1
	.byte	0x8d
	.byte	0xb
	.uleb128 0x1
	.4byte	0x33c
	.4byte	.LLST21
	.4byte	.LVUS21
	.uleb128 0x1
	.4byte	0x331
	.4byte	.LLST22
	.4byte	.LVUS22
	.uleb128 0x1
	.4byte	0x326
	.4byte	.LLST23
	.4byte	.LVUS23
	.uleb128 0x1
	.4byte	0x31b
	.4byte	.LLST24
	.4byte	.LVUS24
	.uleb128 0xe
	.4byte	0x30a
	.4byte	.LBI14
	.byte	.LVU95
	.4byte	.LLRL25
	.byte	0x81
	.4byte	0x2f8
	.uleb128 0x1
	.4byte	0x33c
	.4byte	.LLST26
	.4byte	.LVUS26
	.uleb128 0x1
	.4byte	0x331
	.4byte	.LLST27
	.4byte	.LVUS27
	.uleb128 0x1
	.4byte	0x326
	.4byte	.LLST28
	.4byte	.LVUS28
	.uleb128 0x1
	.4byte	0x31b
	.4byte	.LLST29
	.4byte	.LVUS29
	.uleb128 0xf
	.4byte	.LVL25
	.4byte	0x3d6
	.uleb128 0x4
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x9
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0
	.byte	0
	.byte	0
	.uleb128 0x7
	.4byte	.LVL22
	.4byte	0x3d6
	.uleb128 0x4
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x75
	.sleb128 0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x1a
	.4byte	.LASF38
	.byte	0x1
	.byte	0x81
	.byte	0xe
	.4byte	0x26
	.byte	0x1
	.4byte	0x348
	.uleb128 0x8
	.4byte	.LASF12
	.byte	0x81
	.byte	0x2e
	.4byte	0x26
	.uleb128 0x8
	.4byte	.LASF22
	.byte	0x81
	.byte	0x45
	.4byte	0x26
	.uleb128 0x8
	.4byte	.LASF23
	.byte	0x82
	.byte	0x2e
	.4byte	0x26
	.uleb128 0x8
	.4byte	.LASF24
	.byte	0x82
	.byte	0x45
	.4byte	0x34
	.byte	0
	.uleb128 0xc
	.4byte	.LASF25
	.byte	0x5e
	.4byte	0x26
	.4byte	.LFB1
	.4byte	.LFE1-.LFB1
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x3d1
	.uleb128 0x2
	.4byte	.LASF12
	.byte	0x5e
	.byte	0x2a
	.4byte	0x26
	.4byte	.LLST3
	.4byte	.LVUS3
	.uleb128 0x2
	.4byte	.LASF22
	.byte	0x5e
	.byte	0x41
	.4byte	0x26
	.4byte	.LLST4
	.4byte	.LVUS4
	.uleb128 0x2
	.4byte	.LASF23
	.byte	0x5f
	.byte	0x2a
	.4byte	0x26
	.4byte	.LLST5
	.4byte	.LVUS5
	.uleb128 0x2
	.4byte	.LASF26
	.byte	0x5f
	.byte	0x4b
	.4byte	0x3d1
	.4byte	.LLST6
	.4byte	.LVUS6
	.uleb128 0x1b
	.4byte	.LVL9
	.4byte	0x3d6
	.4byte	0x3c0
	.uleb128 0x4
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x75
	.sleb128 0
	.byte	0
	.uleb128 0x7
	.4byte	.LVL11
	.4byte	0x3d6
	.uleb128 0x4
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x75
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0x9
	.4byte	0x85
	.uleb128 0x1c
	.4byte	.LASF39
	.byte	0x1
	.byte	0x35
	.byte	0x15
	.4byte	0x26
	.4byte	.LFB0
	.4byte	.LFE0-.LFB0
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x44f
	.uleb128 0x2
	.4byte	.LASF27
	.byte	0x35
	.byte	0x31
	.4byte	0x26
	.4byte	.LLST0
	.4byte	.LVUS0
	.uleb128 0xa
	.4byte	.LASF29
	.byte	0x37
	.byte	0xe
	.4byte	0x8a
	.4byte	.LLST1
	.4byte	.LVUS1
	.uleb128 0xa
	.4byte	.LASF30
	.byte	0x38
	.byte	0x12
	.4byte	0x26
	.4byte	.LLST2
	.4byte	.LVUS2
	.uleb128 0xb
	.4byte	.LVL1
	.4byte	0xc3
	.uleb128 0xb
	.4byte	.LVL4
	.4byte	0xc3
	.uleb128 0x7
	.4byte	.LVL6
	.4byte	0xa4
	.uleb128 0x4
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC0
	.byte	0
	.byte	0
	.uleb128 0x1d
	.4byte	0x30a
	.4byte	.LFB2
	.4byte	.LFE2-.LFB2
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x506
	.uleb128 0x1
	.4byte	0x31b
	.4byte	.LLST7
	.4byte	.LVUS7
	.uleb128 0x1
	.4byte	0x326
	.4byte	.LLST8
	.4byte	.LVUS8
	.uleb128 0x1
	.4byte	0x331
	.4byte	.LLST9
	.4byte	.LVUS9
	.uleb128 0x1
	.4byte	0x33c
	.4byte	.LLST10
	.4byte	.LVUS10
	.uleb128 0xe
	.4byte	0x30a
	.4byte	.LBI4
	.byte	.LVU69
	.4byte	.LLRL11
	.byte	0x81
	.4byte	0x4f5
	.uleb128 0x1
	.4byte	0x33c
	.4byte	.LLST12
	.4byte	.LVUS12
	.uleb128 0x1
	.4byte	0x331
	.4byte	.LLST13
	.4byte	.LVUS13
	.uleb128 0x1
	.4byte	0x326
	.4byte	.LLST14
	.4byte	.LVUS14
	.uleb128 0x1
	.4byte	0x31b
	.4byte	.LLST15
	.4byte	.LVUS15
	.uleb128 0xf
	.4byte	.LVL16
	.4byte	0x3d6
	.uleb128 0x4
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x9
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0
	.byte	0
	.byte	0
	.uleb128 0x7
	.4byte	.LVL13
	.4byte	0x3d6
	.uleb128 0x4
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x75
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0x1e
	.4byte	.LASF40
	.4byte	.LASF40
	.byte	0
	.section	.debug_abbrev,"",%progbits
.Ldebug_abbrev0:
	.uleb128 0x1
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
	.uleb128 0x2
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
	.uleb128 0x3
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
	.uleb128 0x4
	.uleb128 0x49
	.byte	0
	.uleb128 0x2
	.uleb128 0x18
	.uleb128 0x7e
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x5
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
	.uleb128 0x6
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
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x8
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
	.byte	0
	.byte	0
	.uleb128 0x9
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 4
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xa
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
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x48
	.byte	0
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xc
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
	.sleb128 14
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
	.uleb128 0xd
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
	.uleb128 0xe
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
	.uleb128 0x21
	.sleb128 14
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xf
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x82
	.uleb128 0x19
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x10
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
	.uleb128 0x11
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
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x12
	.uleb128 0xd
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
	.uleb128 0x38
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x13
	.uleb128 0x35
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x14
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
	.uleb128 0x15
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
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x16
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x17
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x18
	.uleb128 0x2e
	.byte	0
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
	.uleb128 0x3c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x19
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
	.uleb128 0xb
	.uleb128 0x59
	.uleb128 0xb
	.uleb128 0x57
	.uleb128 0xb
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
	.uleb128 0x1b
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
	.uleb128 0x1c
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
	.uleb128 0x1d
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
	.uleb128 0x1e
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x6e
	.uleb128 0xe
	.uleb128 0x3
	.uleb128 0xe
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
.LVUS32:
	.uleb128 0
	.uleb128 .LVU125
	.uleb128 .LVU125
	.uleb128 0
.LLST32:
	.byte	0x6
	.4byte	.LVL30
	.byte	0x4
	.uleb128 .LVL30-.LVL30
	.uleb128 .LVL33-.LVL30
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL33-.LVL30
	.uleb128 .LFE6-.LVL30
	.uleb128 0x1
	.byte	0x54
	.byte	0
.LVUS33:
	.uleb128 0
	.uleb128 .LVU122
	.uleb128 .LVU122
	.uleb128 .LVU126
	.uleb128 .LVU126
	.uleb128 0
.LLST33:
	.byte	0x6
	.4byte	.LVL30
	.byte	0x4
	.uleb128 .LVL30-.LVL30
	.uleb128 .LVL32-.LVL30
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL32-.LVL30
	.uleb128 .LVL34-1-.LVL30
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL34-1-.LVL30
	.uleb128 .LFE6-.LVL30
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x1
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS34:
	.uleb128 0
	.uleb128 .LVU126
	.uleb128 .LVU126
	.uleb128 0
.LLST34:
	.byte	0x6
	.4byte	.LVL30
	.byte	0x4
	.uleb128 .LVL30-.LVL30
	.uleb128 .LVL34-1-.LVL30
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL34-1-.LVL30
	.uleb128 .LFE6-.LVL30
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x2
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS35:
	.uleb128 .LVU120
	.uleb128 .LVU122
	.uleb128 .LVU122
	.uleb128 .LVU126
	.uleb128 .LVU126
	.uleb128 0
.LLST35:
	.byte	0x6
	.4byte	.LVL31
	.byte	0x4
	.uleb128 .LVL31-.LVL31
	.uleb128 .LVL32-.LVL31
	.uleb128 0xe
	.byte	0x71
	.sleb128 0
	.byte	0xa8
	.uleb128 0x26
	.byte	0x72
	.sleb128 0
	.byte	0xa8
	.uleb128 0x26
	.byte	0x1b
	.byte	0xa8
	.uleb128 0
	.byte	0x31
	.byte	0x1c
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL32-.LVL31
	.uleb128 .LVL34-1-.LVL31
	.uleb128 0xe
	.byte	0x73
	.sleb128 0
	.byte	0xa8
	.uleb128 0x26
	.byte	0x72
	.sleb128 0
	.byte	0xa8
	.uleb128 0x26
	.byte	0x1b
	.byte	0xa8
	.uleb128 0
	.byte	0x31
	.byte	0x1c
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL34-1-.LVL31
	.uleb128 .LFE6-.LVL31
	.uleb128 0x1c
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x1
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x2
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0
	.byte	0xa8
	.uleb128 0x26
	.byte	0x1b
	.byte	0xa8
	.uleb128 0
	.byte	0x31
	.byte	0x1c
	.byte	0x9f
	.byte	0
.LVUS31:
	.uleb128 0
	.uleb128 .LVU116
	.uleb128 .LVU116
	.uleb128 0
.LLST31:
	.byte	0x6
	.4byte	.LVL28
	.byte	0x4
	.uleb128 .LVL28-.LVL28
	.uleb128 .LVL29-.LVL28
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL29-.LVL28
	.uleb128 .LFE5-.LVL28
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS30:
	.uleb128 0
	.uleb128 .LVU112
	.uleb128 .LVU112
	.uleb128 0
.LLST30:
	.byte	0x6
	.4byte	.LVL26
	.byte	0x4
	.uleb128 .LVL26-.LVL26
	.uleb128 .LVL27-.LVL26
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL27-.LVL26
	.uleb128 .LFE4-.LVL26
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS16:
	.uleb128 0
	.uleb128 .LVU93
	.uleb128 .LVU93
	.uleb128 .LVU107
	.uleb128 .LVU107
	.uleb128 .LVU108
	.uleb128 .LVU108
	.uleb128 0
.LLST16:
	.byte	0x6
	.4byte	.LVL17
	.byte	0x4
	.uleb128 .LVL17-.LVL17
	.uleb128 .LVL22-1-.LVL17
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL22-1-.LVL17
	.uleb128 .LVL24-.LVL17
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL24-.LVL17
	.uleb128 .LVL25-1-.LVL17
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL25-1-.LVL17
	.uleb128 .LFE3-.LVL17
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS17:
	.uleb128 0
	.uleb128 .LVU93
	.uleb128 .LVU93
	.uleb128 .LVU107
	.uleb128 .LVU107
	.uleb128 0
.LLST17:
	.byte	0x6
	.4byte	.LVL17
	.byte	0x4
	.uleb128 .LVL17-.LVL17
	.uleb128 .LVL22-1-.LVL17
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL22-1-.LVL17
	.uleb128 .LVL24-.LVL17
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL24-.LVL17
	.uleb128 .LFE3-.LVL17
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x1
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS18:
	.uleb128 0
	.uleb128 .LVU93
	.uleb128 .LVU93
	.uleb128 .LVU107
	.uleb128 .LVU107
	.uleb128 0
.LLST18:
	.byte	0x6
	.4byte	.LVL17
	.byte	0x4
	.uleb128 .LVL17-.LVL17
	.uleb128 .LVL22-1-.LVL17
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL22-1-.LVL17
	.uleb128 .LVL24-.LVL17
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL24-.LVL17
	.uleb128 .LFE3-.LVL17
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x2
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS19:
	.uleb128 0
	.uleb128 .LVU93
	.uleb128 .LVU93
	.uleb128 .LVU95
	.uleb128 .LVU95
	.uleb128 0
.LLST19:
	.byte	0x6
	.4byte	.LVL17
	.byte	0x4
	.uleb128 .LVL17-.LVL17
	.uleb128 .LVL22-1-.LVL17
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL22-1-.LVL17
	.uleb128 .LVL23-.LVL17
	.uleb128 0x1
	.byte	0x57
	.byte	0x4
	.uleb128 .LVL23-.LVL17
	.uleb128 .LFE3-.LVL17
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x3
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x34
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS21:
	.uleb128 .LVU90
	.uleb128 .LVU107
	.uleb128 .LVU107
	.uleb128 0
.LLST21:
	.byte	0x6
	.4byte	.LVL21
	.byte	0x4
	.uleb128 .LVL21-.LVL21
	.uleb128 .LVL24-.LVL21
	.uleb128 0x1
	.byte	0x57
	.byte	0x4
	.uleb128 .LVL24-.LVL21
	.uleb128 .LFE3-.LVL21
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x3
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x34
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS22:
	.uleb128 .LVU89
	.uleb128 .LVU93
	.uleb128 .LVU93
	.uleb128 .LVU107
	.uleb128 .LVU107
	.uleb128 0
.LLST22:
	.byte	0x6
	.4byte	.LVL20
	.byte	0x4
	.uleb128 .LVL20-.LVL20
	.uleb128 .LVL22-1-.LVL20
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL22-1-.LVL20
	.uleb128 .LVL24-.LVL20
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL24-.LVL20
	.uleb128 .LFE3-.LVL20
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x2
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS23:
	.uleb128 .LVU88
	.uleb128 .LVU93
	.uleb128 .LVU93
	.uleb128 .LVU107
	.uleb128 .LVU107
	.uleb128 0
.LLST23:
	.byte	0x6
	.4byte	.LVL19
	.byte	0x4
	.uleb128 .LVL19-.LVL19
	.uleb128 .LVL22-1-.LVL19
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL22-1-.LVL19
	.uleb128 .LVL24-.LVL19
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL24-.LVL19
	.uleb128 .LFE3-.LVL19
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x1
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS24:
	.uleb128 .LVU87
	.uleb128 .LVU93
	.uleb128 .LVU93
	.uleb128 .LVU107
	.uleb128 .LVU107
	.uleb128 .LVU108
	.uleb128 .LVU108
	.uleb128 0
.LLST24:
	.byte	0x6
	.4byte	.LVL18
	.byte	0x4
	.uleb128 .LVL18-.LVL18
	.uleb128 .LVL22-1-.LVL18
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL22-1-.LVL18
	.uleb128 .LVL24-.LVL18
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL24-.LVL18
	.uleb128 .LVL25-1-.LVL18
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL25-1-.LVL18
	.uleb128 .LFE3-.LVL18
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS26:
	.uleb128 .LVU95
	.uleb128 .LVU107
	.uleb128 .LVU107
	.uleb128 0
.LLST26:
	.byte	0x6
	.4byte	.LVL23
	.byte	0x4
	.uleb128 .LVL23-.LVL23
	.uleb128 .LVL24-.LVL23
	.uleb128 0x1
	.byte	0x57
	.byte	0x4
	.uleb128 .LVL24-.LVL23
	.uleb128 .LFE3-.LVL23
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x3
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x34
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS27:
	.uleb128 .LVU95
	.uleb128 .LVU107
	.uleb128 .LVU107
	.uleb128 0
.LLST27:
	.byte	0x6
	.4byte	.LVL23
	.byte	0x4
	.uleb128 .LVL23-.LVL23
	.uleb128 .LVL24-.LVL23
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL24-.LVL23
	.uleb128 .LFE3-.LVL23
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x2
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS28:
	.uleb128 .LVU95
	.uleb128 .LVU107
	.uleb128 .LVU107
	.uleb128 0
.LLST28:
	.byte	0x6
	.4byte	.LVL23
	.byte	0x4
	.uleb128 .LVL23-.LVL23
	.uleb128 .LVL24-.LVL23
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL24-.LVL23
	.uleb128 .LFE3-.LVL23
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x1
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS29:
	.uleb128 .LVU95
	.uleb128 .LVU107
	.uleb128 .LVU107
	.uleb128 .LVU108
	.uleb128 .LVU108
	.uleb128 0
.LLST29:
	.byte	0x6
	.4byte	.LVL23
	.byte	0x4
	.uleb128 .LVL23-.LVL23
	.uleb128 .LVL24-.LVL23
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL24-.LVL23
	.uleb128 .LVL25-1-.LVL23
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL25-1-.LVL23
	.uleb128 .LFE3-.LVL23
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS3:
	.uleb128 0
	.uleb128 .LVU36
	.uleb128 .LVU36
	.uleb128 0
.LLST3:
	.byte	0x6
	.4byte	.LVL7
	.byte	0x4
	.uleb128 .LVL7-.LVL7
	.uleb128 .LVL9-1-.LVL7
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL9-1-.LVL7
	.uleb128 .LFE1-.LVL7
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS4:
	.uleb128 0
	.uleb128 .LVU36
	.uleb128 .LVU36
	.uleb128 0
.LLST4:
	.byte	0x6
	.4byte	.LVL7
	.byte	0x4
	.uleb128 .LVL7-.LVL7
	.uleb128 .LVL9-1-.LVL7
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL9-1-.LVL7
	.uleb128 .LFE1-.LVL7
	.uleb128 0x1
	.byte	0x57
	.byte	0
.LVUS5:
	.uleb128 0
	.uleb128 .LVU36
	.uleb128 .LVU36
	.uleb128 0
.LLST5:
	.byte	0x6
	.4byte	.LVL7
	.byte	0x4
	.uleb128 .LVL7-.LVL7
	.uleb128 .LVL9-1-.LVL7
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL9-1-.LVL7
	.uleb128 .LFE1-.LVL7
	.uleb128 0x1
	.byte	0x54
	.byte	0
.LVUS6:
	.uleb128 0
	.uleb128 .LVU32
	.uleb128 .LVU32
	.uleb128 0
.LLST6:
	.byte	0x6
	.4byte	.LVL7
	.byte	0x4
	.uleb128 .LVL7-.LVL7
	.uleb128 .LVL8-.LVL7
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL8-.LVL7
	.uleb128 .LFE1-.LVL7
	.uleb128 0x1
	.byte	0x56
	.byte	0
.LVUS0:
	.uleb128 0
	.uleb128 .LVU5
	.uleb128 .LVU5
	.uleb128 0
.LLST0:
	.byte	0x6
	.4byte	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL1-1-.LVL0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL1-1-.LVL0
	.uleb128 .LFE0-.LVL0
	.uleb128 0x1
	.byte	0x57
	.byte	0
.LVUS1:
	.uleb128 .LVU9
	.uleb128 .LVU12
	.uleb128 .LVU12
	.uleb128 0
.LLST1:
	.byte	0x6
	.4byte	.LVL2
	.byte	0x4
	.uleb128 .LVL2-.LVL2
	.uleb128 .LVL3-.LVL2
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL3-.LVL2
	.uleb128 .LFE0-.LVL2
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS2:
	.uleb128 .LVU10
	.uleb128 .LVU12
.LLST2:
	.byte	0x8
	.4byte	.LVL2
	.uleb128 .LVL3-.LVL2
	.uleb128 0x6
	.byte	0xc
	.4byte	0xf4240
	.byte	0x9f
	.byte	0
.LVUS7:
	.uleb128 0
	.uleb128 .LVU67
	.uleb128 .LVU67
	.uleb128 .LVU81
	.uleb128 .LVU81
	.uleb128 .LVU82
	.uleb128 .LVU82
	.uleb128 0
.LLST7:
	.byte	0x6
	.4byte	.LVL12
	.byte	0x4
	.uleb128 .LVL12-.LVL12
	.uleb128 .LVL13-1-.LVL12
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL13-1-.LVL12
	.uleb128 .LVL15-.LVL12
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL15-.LVL12
	.uleb128 .LVL16-1-.LVL12
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL16-1-.LVL12
	.uleb128 .LFE2-.LVL12
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS8:
	.uleb128 0
	.uleb128 .LVU67
	.uleb128 .LVU67
	.uleb128 .LVU81
	.uleb128 .LVU81
	.uleb128 0
.LLST8:
	.byte	0x6
	.4byte	.LVL12
	.byte	0x4
	.uleb128 .LVL12-.LVL12
	.uleb128 .LVL13-1-.LVL12
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL13-1-.LVL12
	.uleb128 .LVL15-.LVL12
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL15-.LVL12
	.uleb128 .LFE2-.LVL12
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x1
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS9:
	.uleb128 0
	.uleb128 .LVU67
	.uleb128 .LVU67
	.uleb128 .LVU81
	.uleb128 .LVU81
	.uleb128 0
.LLST9:
	.byte	0x6
	.4byte	.LVL12
	.byte	0x4
	.uleb128 .LVL12-.LVL12
	.uleb128 .LVL13-1-.LVL12
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL13-1-.LVL12
	.uleb128 .LVL15-.LVL12
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL15-.LVL12
	.uleb128 .LFE2-.LVL12
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x2
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS10:
	.uleb128 0
	.uleb128 .LVU67
	.uleb128 .LVU67
	.uleb128 .LVU69
	.uleb128 .LVU69
	.uleb128 0
.LLST10:
	.byte	0x6
	.4byte	.LVL12
	.byte	0x4
	.uleb128 .LVL12-.LVL12
	.uleb128 .LVL13-1-.LVL12
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL13-1-.LVL12
	.uleb128 .LVL14-.LVL12
	.uleb128 0x1
	.byte	0x57
	.byte	0x4
	.uleb128 .LVL14-.LVL12
	.uleb128 .LFE2-.LVL12
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x3
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x34
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS12:
	.uleb128 .LVU69
	.uleb128 .LVU81
	.uleb128 .LVU81
	.uleb128 0
.LLST12:
	.byte	0x6
	.4byte	.LVL14
	.byte	0x4
	.uleb128 .LVL14-.LVL14
	.uleb128 .LVL15-.LVL14
	.uleb128 0x1
	.byte	0x57
	.byte	0x4
	.uleb128 .LVL15-.LVL14
	.uleb128 .LFE2-.LVL14
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x3
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x34
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS13:
	.uleb128 .LVU69
	.uleb128 .LVU81
	.uleb128 .LVU81
	.uleb128 0
.LLST13:
	.byte	0x6
	.4byte	.LVL14
	.byte	0x4
	.uleb128 .LVL14-.LVL14
	.uleb128 .LVL15-.LVL14
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL15-.LVL14
	.uleb128 .LFE2-.LVL14
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x2
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS14:
	.uleb128 .LVU69
	.uleb128 .LVU81
	.uleb128 .LVU81
	.uleb128 0
.LLST14:
	.byte	0x6
	.4byte	.LVL14
	.byte	0x4
	.uleb128 .LVL14-.LVL14
	.uleb128 .LVL15-.LVL14
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL15-.LVL14
	.uleb128 .LFE2-.LVL14
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x1
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.LVUS15:
	.uleb128 .LVU69
	.uleb128 .LVU81
	.uleb128 .LVU81
	.uleb128 .LVU82
	.uleb128 .LVU82
	.uleb128 0
.LLST15:
	.byte	0x6
	.4byte	.LVL14
	.byte	0x4
	.uleb128 .LVL14-.LVL14
	.uleb128 .LVL15-.LVL14
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL15-.LVL14
	.uleb128 .LVL16-1-.LVL14
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL16-1-.LVL14
	.uleb128 .LFE2-.LVL14
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0
.Ldebug_loc3:
	.section	.debug_aranges,"",%progbits
	.4byte	0x5c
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
.LLRL11:
	.byte	0x5
	.4byte	.LBB4
	.byte	0x4
	.uleb128 .LBB4-.LBB4
	.uleb128 .LBE4-.LBB4
	.byte	0x4
	.uleb128 .LBB7-.LBB4
	.uleb128 .LBE7-.LBB4
	.byte	0
.LLRL20:
	.byte	0x5
	.4byte	.LBB12
	.byte	0x4
	.uleb128 .LBB12-.LBB12
	.uleb128 .LBE12-.LBB12
	.byte	0x4
	.uleb128 .LBB20-.LBB12
	.uleb128 .LBE20-.LBB12
	.byte	0x4
	.uleb128 .LBB21-.LBB12
	.uleb128 .LBE21-.LBB12
	.byte	0
.LLRL25:
	.byte	0x5
	.4byte	.LBB14
	.byte	0x4
	.uleb128 .LBB14-.LBB14
	.uleb128 .LBE14-.LBB14
	.byte	0x4
	.uleb128 .LBB17-.LBB14
	.uleb128 .LBE17-.LBB14
	.byte	0
.LLRL36:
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
.LASF14:
	.ascii	"MDIOContextRestore\000"
.LASF39:
	.ascii	"mdio_wait_idle\000"
.LASF37:
	.ascii	"millis\000"
.LASF32:
	.ascii	"mdio_min.c\000"
.LASF20:
	.ascii	"MDIOPhyAliveStatusGet\000"
.LASF29:
	.ascii	"start\000"
.LASF34:
	.ascii	"mdioContext\000"
.LASF23:
	.ascii	"regNum\000"
.LASF17:
	.ascii	"mdioInputFreq\000"
.LASF36:
	.ascii	"ConsolePrintf\000"
.LASF16:
	.ascii	"MDIOInit\000"
.LASF40:
	.ascii	"__aeabi_uidiv\000"
.LASF3:
	.ascii	"unsigned char\000"
.LASF25:
	.ascii	"MDIOPhyRegRead\000"
.LASF8:
	.ascii	"MDIOCONTEXT\000"
.LASF26:
	.ascii	"dataPtr\000"
.LASF10:
	.ascii	"long unsigned int\000"
.LASF2:
	.ascii	"short unsigned int\000"
.LASF35:
	.ascii	"mdioCtrl\000"
.LASF28:
	.ascii	"clkDiv\000"
.LASF31:
	.ascii	"GNU C11 13.2.1 20231009 -mcpu=cortex-a8 -mfloat-abi"
	.ascii	"=soft -mno-unaligned-access -mthumb -march=armv7-a+"
	.ascii	"sec -g -O2 -std=gnu11 -ffreestanding -fno-builtin -"
	.ascii	"fno-tree-loop-distribute-patterns -fno-stack-protec"
	.ascii	"tor -fno-pie -fcommon -ffunction-sections -fdata-se"
	.ascii	"ctions -fno-unwind-tables -fno-asynchronous-unwind-"
	.ascii	"tables\000"
.LASF19:
	.ascii	"MDIOPhyLinkStatusGet\000"
.LASF38:
	.ascii	"minimal_mdio_write\000"
.LASF22:
	.ascii	"phyAddr\000"
.LASF27:
	.ascii	"base\000"
.LASF0:
	.ascii	"unsigned int\000"
.LASF1:
	.ascii	"long long unsigned int\000"
.LASF21:
	.ascii	"MDIOPhyRegWrite\000"
.LASF18:
	.ascii	"mdioOutputFreq\000"
.LASF12:
	.ascii	"baseAddr\000"
.LASF7:
	.ascii	"long long int\000"
.LASF15:
	.ascii	"MDIOContextSave\000"
.LASF11:
	.ascii	"char\000"
.LASF13:
	.ascii	"contextPtr\000"
.LASF24:
	.ascii	"value\000"
.LASF5:
	.ascii	"short int\000"
.LASF9:
	.ascii	"uint32_t\000"
.LASF6:
	.ascii	"long int\000"
.LASF33:
	.ascii	"/home/herbert/Documentos/OCLM2/.bbb_thumb_i3u3iwpc/"
	.ascii	"origem\000"
.LASF4:
	.ascii	"signed char\000"
.LASF30:
	.ascii	"spins\000"
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
