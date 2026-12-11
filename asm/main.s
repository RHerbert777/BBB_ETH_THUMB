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
	.file	"main.c"
@ GNU C11 (15:13.2.rel1-2) version 13.2.1 20231009 (arm-none-eabi)
@	compiled by GNU C version 13.2.0, GMP version 6.3.0, MPFR version 4.2.1, MPC version 1.3.1, isl version isl-0.26-GMP

@ GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
@ options passed: -mcpu=cortex-a8 -mfloat-abi=soft -mno-unaligned-access -mthumb -march=armv7-a+sec -g -O2 -std=gnu11 -ffreestanding -fno-builtin -fno-tree-loop-distribute-patterns -fno-stack-protector -fno-pie -fcommon -ffunction-sections -fdata-sections -fno-unwind-tables -fno-asynchronous-unwind-tables
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 1 "main.c"
	.section	.rodata.udp_echo.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"UDP erro numerico=%d\015\012\000"
	.section	.text.udp_echo,"ax",%progbits
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	udp_echo, %function
udp_echo:
.LVL0:
.LFB0:
	.loc 1 17 1 view -0
	.cfi_startproc
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 18 5 view .LVU1
	.loc 1 19 5 view .LVU2
	.loc 1 20 5 view .LVU3
	.loc 1 21 5 view .LVU4
@ main.c:17: {
	.loc 1 17 1 is_stmt 0 view .LVU5
	push	{r3, r4, r5, r6, r7, r8, r9, lr}	@
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	.cfi_offset 4, -28
	.cfi_offset 5, -24
	.cfi_offset 6, -20
	.cfi_offset 7, -16
	.cfi_offset 8, -12
	.cfi_offset 9, -8
	.cfi_offset 14, -4
@ main.c:21:     net_stage = 110;
	.loc 1 21 15 view .LVU6
	movw	r5, #:lower16:net_stage	@ tmp167,
	movt	r5, #:upper16:net_stage	@ tmp167,
	movs	r0, #110	@ tmp135,
.LVL1:
@ main.c:17: {
	.loc 1 17 1 view .LVU7
	ldrh	r9, [sp, #32]	@ port, port
@ main.c:21:     net_stage = 110;
	.loc 1 21 15 view .LVU8
	str	r0, [r5]	@ tmp135, net_stage
	.loc 1 22 5 is_stmt 1 view .LVU9
@ main.c:22:     if (p == 0) return;
	.loc 1 22 8 is_stmt 0 view .LVU10
	cmp	r2, #0	@ p
	beq	.L1	@
	.loc 1 23 5 is_stmt 1 view .LVU11
	mov	r7, r1	@ pcb, tmp168
@ main.c:24:     if (p->tot_len == 0 || p->tot_len > UDP_MAX_PAYLOAD) {
	.loc 1 24 10 is_stmt 0 view .LVU12
	ldrh	r1, [r2, #8]	@ _3, p_18(D)->tot_len
.LVL2:
@ main.c:23:     ++udp_received;
	.loc 1 23 5 view .LVU13
	movw	ip, #:lower16:udp_received	@ tmp136,
	movt	ip, #:upper16:udp_received	@ tmp136,
	mov	r8, r3	@ address, tmp170
@ main.c:24:     if (p->tot_len == 0 || p->tot_len > UDP_MAX_PAYLOAD) {
	.loc 1 24 8 view .LVU14
	subs	r3, r1, #1	@ tmp143, _3,
.LVL3:
@ main.c:23:     ++udp_received;
	.loc 1 23 5 view .LVU15
	ldr	r6, [ip]	@ udp_received, udp_received
@ main.c:24:     if (p->tot_len == 0 || p->tot_len > UDP_MAX_PAYLOAD) {
	.loc 1 24 8 view .LVU16
	cmp	r3, #512	@ tmp143,
	mov	r4, r2	@ p, tmp169
@ main.c:23:     ++udp_received;
	.loc 1 23 5 view .LVU17
	add	r6, r6, #1	@ tmp138, udp_received,
	str	r6, [ip]	@ tmp138, udp_received
	.loc 1 24 5 is_stmt 1 view .LVU18
@ main.c:24:     if (p->tot_len == 0 || p->tot_len > UDP_MAX_PAYLOAD) {
	.loc 1 24 8 is_stmt 0 view .LVU19
	bcs	.L11		@,
	.loc 1 29 5 is_stmt 1 view .LVU20
@ main.c:29:     reply = pbuf_alloc(PBUF_TRANSPORT, p->tot_len, PBUF_RAM);
	.loc 1 29 13 is_stmt 0 view .LVU21
	movs	r2, #0	@,
.LVL4:
	.loc 1 29 13 view .LVU22
	mov	r0, r2	@,
	bl	pbuf_alloc		@
.LVL5:
	.loc 1 30 5 is_stmt 1 view .LVU23
@ main.c:30:     if (reply == 0) {
	.loc 1 30 8 is_stmt 0 view .LVU24
	mov	r6, r0	@ reply, tmp171
	cbz	r0, .L11	@ reply,
	.loc 1 35 5 is_stmt 1 view .LVU25
@ main.c:35:     status = pbuf_copy(reply, p);
	.loc 1 35 14 is_stmt 0 view .LVU26
	mov	r1, r4	@, p
	bl	pbuf_copy		@
.LVL6:
	.loc 1 36 5 is_stmt 1 view .LVU27
@ main.c:36:     if (status == ERR_OK) {
	.loc 1 36 8 is_stmt 0 view .LVU28
	mov	r1, r0	@ status, tmp172
	cbnz	r0, .L5	@ status,
	.loc 1 37 9 is_stmt 1 view .LVU29
@ main.c:38:         status = udp_sendto(pcb, reply, address, port);
	.loc 1 38 18 is_stmt 0 view .LVU30
	mov	r0, r7	@, pcb
.LVL7:
	.loc 1 38 18 view .LVU31
	mov	r1, r6	@, reply
.LVL8:
	.loc 1 38 18 view .LVU32
	mov	r3, r9	@, port
	mov	r2, r8	@, address
@ main.c:37:         net_stage = 120;
	.loc 1 37 19 view .LVU33
	movs	r7, #120	@ tmp154,
.LVL9:
	.loc 1 37 19 view .LVU34
	str	r7, [r5]	@ tmp154, net_stage
	.loc 1 38 9 is_stmt 1 view .LVU35
@ main.c:38:         status = udp_sendto(pcb, reply, address, port);
	.loc 1 38 18 is_stmt 0 view .LVU36
	bl	udp_sendto		@
.LVL10:
	.loc 1 40 5 is_stmt 1 view .LVU37
@ main.c:40:     if (status == ERR_OK) ++udp_replied;
	.loc 1 40 8 is_stmt 0 view .LVU38
	mov	r1, r0	@ status, tmp173
	cbz	r0, .L13	@ status,
.L5:
.LVL11:
	.loc 1 42 9 is_stmt 1 view .LVU39
	movw	r3, #:lower16:udp_errors	@ tmp160,
	movt	r3, #:upper16:udp_errors	@ tmp160,
@ main.c:43:         ConsolePrintf("UDP erro numerico=%d\r\n", (int)status);
	.loc 1 43 9 is_stmt 0 view .LVU40
	movw	r0, #:lower16:.LC0	@,
	movt	r0, #:upper16:.LC0	@,
@ main.c:42:         ++udp_errors;
	.loc 1 42 9 view .LVU41
	ldr	r2, [r3]	@ udp_errors, udp_errors
	adds	r2, r2, #1	@ tmp162, udp_errors,
	str	r2, [r3]	@ tmp162, udp_errors
	.loc 1 43 9 is_stmt 1 view .LVU42
	bl	ConsolePrintf		@
.LVL12:
.L6:
	.loc 1 45 5 view .LVU43
	mov	r0, r6	@, reply
	bl	pbuf_free		@
.LVL13:
	.loc 1 46 5 view .LVU44
	mov	r0, r4	@, p
	bl	pbuf_free		@
.LVL14:
	.loc 1 47 5 view .LVU45
@ main.c:47:     net_stage = 100;
	.loc 1 47 15 is_stmt 0 view .LVU46
	movs	r3, #100	@ tmp166,
	str	r3, [r5]	@ tmp166, net_stage
.LVL15:
.L1:
@ main.c:48: }
	.loc 1 48 1 view .LVU47
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}	@
.LVL16:
.L11:
	.loc 1 31 9 is_stmt 1 view .LVU48
	movw	r3, #:lower16:udp_errors	@ tmp148,
	movt	r3, #:upper16:udp_errors	@ tmp148,
@ main.c:32:         pbuf_free(p);
	.loc 1 32 9 is_stmt 0 view .LVU49
	mov	r0, r4	@, p
@ main.c:31:         ++udp_errors;
	.loc 1 31 9 view .LVU50
	ldr	r2, [r3]	@ udp_errors, udp_errors
	adds	r2, r2, #1	@ tmp150, udp_errors,
	str	r2, [r3]	@ tmp150, udp_errors
	.loc 1 32 9 is_stmt 1 view .LVU51
@ main.c:48: }
	.loc 1 48 1 is_stmt 0 view .LVU52
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}	@
	.cfi_remember_state
	.cfi_restore 14
	.cfi_restore 9
	.cfi_restore 8
	.cfi_restore 7
	.cfi_restore 6
	.cfi_restore 5
	.cfi_restore 4
	.cfi_restore 3
	.cfi_def_cfa_offset 0
.LVL17:
@ main.c:32:         pbuf_free(p);
	.loc 1 32 9 view .LVU53
	b	pbuf_free		@
.LVL18:
.L13:
	.cfi_restore_state
	.loc 1 40 22 is_stmt 1 discriminator 1 view .LVU54
	movw	r3, #:lower16:udp_replied	@ tmp156,
	movt	r3, #:upper16:udp_replied	@ tmp156,
	ldr	r2, [r3]	@ udp_replied, udp_replied
	adds	r2, r2, #1	@ tmp158, udp_replied,
	str	r2, [r3]	@ tmp158, udp_replied
	b	.L6		@
	.cfi_endproc
.LFE0:
	.size	udp_echo, .-udp_echo
	.section	.rodata.main.str1.4,"aMS",%progbits,1
	.align	2
.LC1:
	.ascii	"\015\012BBB MINIMO: ping + UDP echo, polling, build"
	.ascii	" 3\015\012\000"
	.align	2
.LC2:
	.ascii	"[1] Inicializando Ethernet/PHY/lwIP\015\012\000"
	.align	2
.LC3:
	.ascii	"ERRO: inicializacao Ethernet codigo=%d; veja diagno"
	.ascii	"stico PHY acima.\015\012\000"
	.align	2
.LC4:
	.ascii	"ERRO: udp_new sem memoria\015\012\000"
	.align	2
.LC5:
	.ascii	"ERRO: udp_bind=%d\015\012\000"
	.align	2
.LC6:
	.ascii	"[2] PRONTO: 192.168.1.2/24, UDP echo porta 49152\015"
	.ascii	"\012\000"
	.align	2
.LC7:
	.ascii	"Sem envio automatico. Aguardando ping e datagramas "
	.ascii	"do PC.\015\012\000"
	.align	2
.LC8:
	.ascii	"VIVO rx=%u tx=%u drop=%u busy=%u udp_rx=%u udp_tx=%"
	.ascii	"u udp_err=%u\015\012\000"
	.section	.text.startup.main,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
.LFB1:
	.loc 1 51 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 52 5 view .LVU56
	.loc 1 53 5 view .LVU57
	.loc 1 54 5 view .LVU58
	.loc 1 55 5 view .LVU59
	.loc 1 56 5 view .LVU60
	.loc 1 58 5 view .LVU61
@ main.c:51: {
	.loc 1 51 1 is_stmt 0 view .LVU62
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}	@
	.cfi_def_cfa_offset 36
	.cfi_offset 4, -36
	.cfi_offset 5, -32
	.cfi_offset 6, -28
	.cfi_offset 7, -24
	.cfi_offset 8, -20
	.cfi_offset 9, -16
	.cfi_offset 10, -12
	.cfi_offset 11, -8
	.cfi_offset 14, -4
@ main.c:59:     net_stage = 1;
	.loc 1 59 15 view .LVU63
	movw	r6, #:lower16:net_stage	@ tmp170,
	movt	r6, #:upper16:net_stage	@ tmp170,
@ main.c:51: {
	.loc 1 51 1 view .LVU64
	sub	sp, sp, #52	@,,
	.cfi_def_cfa_offset 88
@ main.c:58:     serial_puts("\r\nBBB MINIMO: ping + UDP echo, polling, build 3\r\n");
	.loc 1 58 5 view .LVU65
	movw	r0, #:lower16:.LC1	@,
	movt	r0, #:upper16:.LC1	@,
	bl	serial_puts		@
.LVL19:
	.loc 1 59 5 is_stmt 1 view .LVU66
@ main.c:59:     net_stage = 1;
	.loc 1 59 15 is_stmt 0 view .LVU67
	movs	r3, #1	@ tmp132,
	str	r3, [r6]	@ tmp132, net_stage
	.loc 1 60 5 is_stmt 1 view .LVU68
	bl	platform_init		@
.LVL20:
	.loc 1 61 5 view .LVU69
@ main.c:62:     serial_puts("[1] Inicializando Ethernet/PHY/lwIP\r\n");
	.loc 1 62 5 is_stmt 0 view .LVU70
	movw	r0, #:lower16:.LC2	@,
	movt	r0, #:upper16:.LC2	@,
@ main.c:61:     net_stage = 10;
	.loc 1 61 15 view .LVU71
	movs	r3, #10	@ tmp134,
	str	r3, [r6]	@ tmp134, net_stage
	.loc 1 62 5 is_stmt 1 view .LVU72
	bl	serial_puts		@
.LVL21:
	.loc 1 63 5 view .LVU73
@ main.c:63:     network_result = network_init();
	.loc 1 63 22 is_stmt 0 view .LVU74
	bl	network_init		@
.LVL22:
	.loc 1 64 5 is_stmt 1 view .LVU75
@ main.c:64:     if (network_result != 0) {
	.loc 1 64 8 is_stmt 0 view .LVU76
	mov	r4, r0	@ network_result, tmp175
	cbz	r0, .L15	@ network_result,
	.loc 1 65 9 is_stmt 1 view .LVU77
	movw	r0, #:lower16:.LC3	@,
.LVL23:
	.loc 1 65 9 is_stmt 0 view .LVU78
	mov	r1, r4	@, network_result
	movt	r0, #:upper16:.LC3	@,
	bl	ConsolePrintf		@
.LVL24:
.L16:
	.loc 1 66 9 is_stmt 1 view .LVU79
	.loc 1 66 19 view .LVU80
	.loc 1 66 9 view .LVU81
	.loc 1 66 9 view .LVU82
	.loc 1 66 19 view .LVU83
	.loc 1 66 9 view .LVU84
	b	.L16		@
.LVL25:
.L15:
	.loc 1 68 5 view .LVU85
@ main.c:68:     net_stage = 20;
	.loc 1 68 15 is_stmt 0 view .LVU86
	movs	r3, #20	@ tmp138,
	str	r3, [r6]	@ tmp138, net_stage
	.loc 1 69 5 is_stmt 1 view .LVU87
@ main.c:69:     pcb = udp_new();
	.loc 1 69 11 is_stmt 0 view .LVU88
	bl	udp_new		@
.LVL26:
	.loc 1 70 5 is_stmt 1 view .LVU89
@ main.c:70:     if (pcb == 0) {
	.loc 1 70 8 is_stmt 0 view .LVU90
	mov	r5, r0	@ pcb, tmp176
	cmp	r0, #0	@ pcb
	beq	.L25	@
	.loc 1 74 5 is_stmt 1 view .LVU91
@ main.c:75:     status = udp_bind(pcb, &any_address, UDP_PORT);
	.loc 1 75 14 is_stmt 0 view .LVU92
	mov	r2, #49152	@,
	add	r1, sp, #44	@,,
@ main.c:74:     any_address.addr = 0;
	.loc 1 74 22 view .LVU93
	str	r4, [sp, #44]	@ network_result, any_address.addr
	.loc 1 75 5 is_stmt 1 view .LVU94
@ main.c:75:     status = udp_bind(pcb, &any_address, UDP_PORT);
	.loc 1 75 14 is_stmt 0 view .LVU95
	bl	udp_bind		@
.LVL27:
	.loc 1 76 5 is_stmt 1 view .LVU96
@ main.c:76:     if (status != ERR_OK) {
	.loc 1 76 8 is_stmt 0 view .LVU97
	mov	r2, r0	@ tmp142, tmp177
	cmp	r0, #0	@ tmp142
	bne	.L26	@
	.loc 1 80 5 is_stmt 1 view .LVU98
	mov	r0, r5	@, pcb
.LVL28:
	.loc 1 80 5 is_stmt 0 view .LVU99
	movw	r1, #:lower16:udp_echo	@,
	movt	r1, #:upper16:udp_echo	@,
	movw	fp, #:lower16:udp_errors	@ tmp168,
	bl	udp_recv		@
.LVL29:
	.loc 1 81 5 is_stmt 1 view .LVU100
	movw	r0, #:lower16:.LC6	@,
	movt	r0, #:upper16:.LC6	@,
	movw	r10, #:lower16:udp_replied	@ tmp169,
	bl	serial_puts		@
.LVL30:
	.loc 1 82 5 view .LVU101
	movw	r0, #:lower16:.LC7	@,
	movt	r0, #:upper16:.LC7	@,
	movt	fp, #:upper16:udp_errors	@ tmp168,
	bl	serial_puts		@
.LVL31:
	.loc 1 83 5 view .LVU102
	movt	r10, #:upper16:udp_replied	@ tmp169,
@ main.c:83:     last_arp = last_status = millis();
	.loc 1 83 30 is_stmt 0 view .LVU103
	bl	millis		@
.LVL32:
.LBB2:
@ main.c:86:         net_stage = 100;
	.loc 1 86 19 view .LVU104
	mov	r9, #100	@ tmp148,
@ main.c:89:         if ((uint32_t)(now - last_arp) >= 5000U) {
	.loc 1 89 12 view .LVU105
	movw	r5, #4999	@ tmp150,
.LVL33:
	.loc 1 89 12 view .LVU106
	movw	r3, #:lower16:net_rx_frames	@ tmp173,
	movw	r2, #:lower16:net_tx_frames	@ tmp166,
	movt	r3, #:upper16:net_rx_frames	@ tmp173,
	movt	r2, #:upper16:net_tx_frames	@ tmp166,
	movw	r1, #:lower16:net_drops	@ tmp172,
	str	r3, [sp, #32]	@ tmp173, %sfp
	movt	r1, #:upper16:net_drops	@ tmp172,
	movw	r3, #:lower16:net_tx_busy	@ tmp171,
	str	r2, [sp, #16]	@ tmp166, %sfp
	movt	r3, #:upper16:net_tx_busy	@ tmp171,
	str	r1, [sp, #28]	@ tmp172, %sfp
	str	r3, [sp, #24]	@ tmp171, %sfp
	movw	r3, #:lower16:udp_received	@ tmp167,
	movt	r3, #:upper16:udp_received	@ tmp167,
	str	r3, [sp, #20]	@ tmp167, %sfp
@ main.c:96:             ConsolePrintf("VIVO rx=%u tx=%u drop=%u busy=%u udp_rx=%u udp_tx=%u udp_err=%u\r\n",
	.loc 1 96 13 view .LVU107
	movw	r3, #:lower16:.LC8	@ tmp174,
	movt	r3, #:upper16:.LC8	@ tmp174,
	str	r3, [sp, #36]	@ tmp174, %sfp
.LBE2:
@ main.c:83:     last_arp = last_status = millis();
	.loc 1 83 30 view .LVU108
	mov	r7, r0	@ last_arp, tmp178
.LVL34:
	.loc 1 83 30 view .LVU109
	mov	r8, r0	@ last_status, last_arp
.LVL35:
.L21:
	.loc 1 84 5 is_stmt 1 view .LVU110
.LBB3:
	.loc 1 85 9 view .LVU111
	.loc 1 86 9 view .LVU112
@ main.c:86:         net_stage = 100;
	.loc 1 86 19 is_stmt 0 view .LVU113
	str	r9, [r6]	@ tmp148, net_stage
	.loc 1 87 9 is_stmt 1 view .LVU114
	bl	network_poll		@
.LVL36:
	.loc 1 88 9 view .LVU115
@ main.c:88:         now = millis();
	.loc 1 88 15 is_stmt 0 view .LVU116
	bl	millis		@
.LVL37:
@ main.c:89:         if ((uint32_t)(now - last_arp) >= 5000U) {
	.loc 1 89 28 view .LVU117
	subs	r3, r0, r7	@ tmp149, now, last_arp
@ main.c:88:         now = millis();
	.loc 1 88 15 view .LVU118
	mov	r4, r0	@ now, tmp179
.LVL38:
	.loc 1 89 9 is_stmt 1 view .LVU119
@ main.c:89:         if ((uint32_t)(now - last_arp) >= 5000U) {
	.loc 1 89 12 is_stmt 0 view .LVU120
	cmp	r3, r5	@ tmp149, tmp150
	bhi	.L27		@,
.LVL39:
.L22:
	.loc 1 94 9 is_stmt 1 view .LVU121
@ main.c:94:         if ((uint32_t)(now - last_status) >= 5000U) {
	.loc 1 94 28 is_stmt 0 view .LVU122
	sub	r3, r4, r8	@ tmp153, now, last_status
@ main.c:94:         if ((uint32_t)(now - last_status) >= 5000U) {
	.loc 1 94 12 view .LVU123
	cmp	r3, r5	@ tmp153, tmp150
	bls	.L21		@,
	.loc 1 95 13 is_stmt 1 view .LVU124
.LVL40:
	.loc 1 96 13 view .LVU125
	ldr	r3, [sp, #32]	@ tmp173, %sfp
@ main.c:95:             last_status = now;
	.loc 1 95 25 is_stmt 0 view .LVU126
	mov	r8, r4	@ last_status, now
@ main.c:96:             ConsolePrintf("VIVO rx=%u tx=%u drop=%u busy=%u udp_rx=%u udp_tx=%u udp_err=%u\r\n",
	.loc 1 96 13 view .LVU127
	ldr	r0, [sp, #24]	@ tmp171, %sfp
	ldr	r1, [r3]	@ net_rx_frames.0_4, net_rx_frames
	ldr	r3, [sp, #16]	@ tmp166, %sfp
	ldr	r2, [r3]	@ net_tx_frames.1_5, net_tx_frames
	ldr	r3, [sp, #28]	@ tmp172, %sfp
	ldr	r3, [r3]	@ net_drops.2_6, net_drops
	ldr	r0, [r0]	@ net_tx_busy.3_7, net_tx_busy
	str	r0, [sp]	@ net_tx_busy.3_7,
	ldr	r0, [fp]	@ udp_errors, udp_errors
	str	r0, [sp, #12]	@ udp_errors,
	ldr	r0, [r10]	@ udp_replied, udp_replied
	str	r0, [sp, #8]	@ udp_replied,
	ldr	r0, [sp, #20]	@ tmp167, %sfp
	ldr	r0, [r0]	@ udp_received, udp_received
	str	r0, [sp, #4]	@ udp_received,
	ldr	r0, [sp, #36]	@, %sfp
	bl	ConsolePrintf		@
.LVL41:
	b	.L21		@
.LVL42:
.L26:
	.loc 1 96 13 view .LVU128
.LBE3:
	.loc 1 77 9 is_stmt 1 view .LVU129
	movw	r0, #:lower16:.LC5	@,
.LVL43:
	.loc 1 77 9 is_stmt 0 view .LVU130
	mov	r1, r2	@, tmp142
	movt	r0, #:upper16:.LC5	@,
	bl	ConsolePrintf		@
.LVL44:
.L20:
	.loc 1 78 9 is_stmt 1 view .LVU131
	.loc 1 78 19 view .LVU132
	.loc 1 78 9 view .LVU133
	.loc 1 78 9 view .LVU134
	.loc 1 78 19 view .LVU135
	.loc 1 78 9 view .LVU136
	b	.L20		@
.LVL45:
.L25:
	.loc 1 71 9 view .LVU137
	movw	r0, #:lower16:.LC4	@,
.LVL46:
	.loc 1 71 9 is_stmt 0 view .LVU138
	movt	r0, #:upper16:.LC4	@,
	bl	serial_puts		@
.LVL47:
.L18:
	.loc 1 72 9 is_stmt 1 view .LVU139
	.loc 1 72 19 view .LVU140
	.loc 1 72 9 view .LVU141
	.loc 1 72 9 view .LVU142
	.loc 1 72 19 view .LVU143
	.loc 1 72 9 view .LVU144
	b	.L18		@
.LVL48:
.L27:
.LBB4:
	.loc 1 90 13 view .LVU145
	.loc 1 91 13 view .LVU146
@ main.c:91:             net_stage = 130;
	.loc 1 91 23 is_stmt 0 view .LVU147
	movs	r3, #130	@ tmp152,
@ main.c:90:             last_arp = now;
	.loc 1 90 22 view .LVU148
	mov	r7, r4	@ last_arp, now
@ main.c:91:             net_stage = 130;
	.loc 1 91 23 view .LVU149
	str	r3, [r6]	@ tmp152, net_stage
	.loc 1 92 13 is_stmt 1 view .LVU150
	bl	network_arp_tick		@
.LVL49:
	.loc 1 92 13 is_stmt 0 view .LVU151
	b	.L22		@
.LBE4:
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.section	.bss.udp_errors,"aw",%nobits
	.align	2
	.type	udp_errors, %object
	.size	udp_errors, 4
udp_errors:
	.space	4
	.section	.bss.udp_replied,"aw",%nobits
	.align	2
	.type	udp_replied, %object
	.size	udp_replied, 4
udp_replied:
	.space	4
	.section	.bss.udp_received,"aw",%nobits
	.align	2
	.type	udp_received, %object
	.size	udp_received, 4
udp_received:
	.space	4
	.comm	net_stage,4,4
	.text
.Letext0:
	.file 2 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdint.h"
	.file 3 "platform.h"
	.file 4 "network.h"
	.file 5 "./lwip/ports/cpsw/include/arch/cc.h"
	.file 6 "./lwip/src/include/lwip/err.h"
	.file 7 "./lwip/src/include/lwip/pbuf.h"
	.file 8 "./lwip/src/include/ipv4/lwip/ip_addr.h"
	.file 9 "./lwip/src/include/lwip/udp.h"
	.section	.debug_info,"",%progbits
.Ldebug_info0:
	.4byte	0x74b
	.2byte	0x5
	.byte	0x1
	.byte	0x4
	.4byte	.Ldebug_abbrev0
	.uleb128 0x17
	.4byte	.LASF75
	.byte	0x1d
	.4byte	.LASF76
	.4byte	.LASF77
	.4byte	.LLRL14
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
	.uleb128 0x5
	.4byte	.LASF8
	.byte	0x2
	.byte	0x31
	.byte	0x1c
	.4byte	0x63
	.uleb128 0x6
	.byte	0x2
	.byte	0x7
	.4byte	.LASF7
	.uleb128 0x5
	.4byte	.LASF9
	.byte	0x2
	.byte	0x34
	.byte	0x1b
	.4byte	0x7b
	.uleb128 0x18
	.4byte	0x6a
	.uleb128 0x6
	.byte	0x4
	.byte	0x7
	.4byte	.LASF10
	.uleb128 0x19
	.byte	0x4
	.byte	0x5
	.ascii	"int\000"
	.uleb128 0xb
	.4byte	.LASF11
	.byte	0x3
	.byte	0x1a
	.4byte	0x76
	.uleb128 0xb
	.4byte	.LASF12
	.byte	0x4
	.byte	0x1a
	.4byte	0x76
	.uleb128 0xb
	.4byte	.LASF13
	.byte	0x4
	.byte	0x29
	.4byte	0x76
	.uleb128 0xb
	.4byte	.LASF14
	.byte	0x4
	.byte	0x38
	.4byte	0x76
	.uleb128 0xb
	.4byte	.LASF15
	.byte	0x4
	.byte	0x43
	.4byte	0x76
	.uleb128 0x5
	.4byte	.LASF16
	.byte	0x5
	.byte	0x23
	.byte	0x17
	.4byte	0x50
	.uleb128 0x5
	.4byte	.LASF17
	.byte	0x5
	.byte	0x24
	.byte	0x15
	.4byte	0x34
	.uleb128 0x5
	.4byte	.LASF18
	.byte	0x5
	.byte	0x25
	.byte	0x18
	.4byte	0x63
	.uleb128 0x5
	.4byte	.LASF19
	.byte	0x5
	.byte	0x27
	.byte	0x16
	.4byte	0x2d
	.uleb128 0x5
	.4byte	.LASF20
	.byte	0x6
	.byte	0x2f
	.byte	0xe
	.4byte	0xcc
	.uleb128 0x14
	.4byte	0x50
	.byte	0x32
	.4byte	0x11f
	.uleb128 0x7
	.4byte	.LASF21
	.byte	0
	.uleb128 0x7
	.4byte	.LASF22
	.byte	0x1
	.uleb128 0x7
	.4byte	.LASF23
	.byte	0x2
	.uleb128 0x7
	.4byte	.LASF24
	.byte	0x3
	.byte	0
	.uleb128 0x5
	.4byte	.LASF25
	.byte	0x7
	.byte	0x37
	.byte	0x3
	.4byte	0xfc
	.uleb128 0x14
	.4byte	0x50
	.byte	0x39
	.4byte	0x14e
	.uleb128 0x7
	.4byte	.LASF26
	.byte	0
	.uleb128 0x7
	.4byte	.LASF27
	.byte	0x1
	.uleb128 0x7
	.4byte	.LASF28
	.byte	0x2
	.uleb128 0x7
	.4byte	.LASF29
	.byte	0x3
	.byte	0
	.uleb128 0x5
	.4byte	.LASF30
	.byte	0x7
	.byte	0x3e
	.byte	0x3
	.4byte	0x12b
	.uleb128 0xf
	.4byte	.LASF36
	.byte	0x10
	.byte	0x7
	.byte	0x49
	.4byte	0x1c2
	.uleb128 0x3
	.4byte	.LASF31
	.byte	0x7
	.byte	0x4b
	.byte	0x10
	.4byte	0x1c2
	.byte	0
	.uleb128 0x3
	.4byte	.LASF32
	.byte	0x7
	.byte	0x4e
	.byte	0x9
	.4byte	0x1c7
	.byte	0x4
	.uleb128 0x3
	.4byte	.LASF33
	.byte	0x7
	.byte	0x57
	.byte	0x9
	.4byte	0xd8
	.byte	0x8
	.uleb128 0xd
	.ascii	"len\000"
	.byte	0x7
	.byte	0x5a
	.byte	0x9
	.4byte	0xd8
	.byte	0xa
	.uleb128 0x3
	.4byte	.LASF34
	.byte	0x7
	.byte	0x5d
	.byte	0x8
	.4byte	0xc0
	.byte	0xc
	.uleb128 0x3
	.4byte	.LASF35
	.byte	0x7
	.byte	0x60
	.byte	0x8
	.4byte	0xc0
	.byte	0xd
	.uleb128 0xd
	.ascii	"ref\000"
	.byte	0x7
	.byte	0x67
	.byte	0x9
	.4byte	0xd8
	.byte	0xe
	.byte	0
	.uleb128 0x8
	.4byte	0x15a
	.uleb128 0x1a
	.byte	0x4
	.uleb128 0xf
	.4byte	.LASF37
	.byte	0x4
	.byte	0x8
	.byte	0x2c
	.4byte	0x1e3
	.uleb128 0x3
	.4byte	.LASF38
	.byte	0x8
	.byte	0x2d
	.byte	0x9
	.4byte	0xe4
	.byte	0
	.byte	0
	.uleb128 0x5
	.4byte	.LASF39
	.byte	0x8
	.byte	0x40
	.byte	0x18
	.4byte	0x1c9
	.uleb128 0x8
	.4byte	0x1e3
	.uleb128 0x6
	.byte	0x1
	.byte	0x8
	.4byte	.LASF40
	.uleb128 0x1b
	.4byte	0x1f4
	.uleb128 0x5
	.4byte	.LASF41
	.byte	0x9
	.byte	0x57
	.byte	0x10
	.4byte	0x20c
	.uleb128 0x8
	.4byte	0x211
	.uleb128 0x1c
	.4byte	0x230
	.uleb128 0x2
	.4byte	0x1c7
	.uleb128 0x2
	.4byte	0x230
	.uleb128 0x2
	.4byte	0x1c2
	.uleb128 0x2
	.4byte	0x1ef
	.uleb128 0x2
	.4byte	0xd8
	.byte	0
	.uleb128 0x8
	.4byte	0x235
	.uleb128 0xf
	.4byte	.LASF42
	.byte	0x20
	.byte	0x9
	.byte	0x5b
	.4byte	0x2d1
	.uleb128 0x3
	.4byte	.LASF43
	.byte	0x9
	.byte	0x5d
	.byte	0xd
	.4byte	0x1e3
	.byte	0
	.uleb128 0x3
	.4byte	.LASF44
	.byte	0x9
	.byte	0x5d
	.byte	0x21
	.4byte	0x1e3
	.byte	0x4
	.uleb128 0x3
	.4byte	.LASF45
	.byte	0x9
	.byte	0x5d
	.byte	0x31
	.4byte	0xc0
	.byte	0x8
	.uleb128 0xd
	.ascii	"tos\000"
	.byte	0x9
	.byte	0x5d
	.byte	0x42
	.4byte	0xc0
	.byte	0x9
	.uleb128 0xd
	.ascii	"ttl\000"
	.byte	0x9
	.byte	0x5d
	.byte	0x4c
	.4byte	0xc0
	.byte	0xa
	.uleb128 0x3
	.4byte	.LASF31
	.byte	0x9
	.byte	0x61
	.byte	0x13
	.4byte	0x230
	.byte	0xc
	.uleb128 0x3
	.4byte	.LASF35
	.byte	0x9
	.byte	0x63
	.byte	0x8
	.4byte	0xc0
	.byte	0x10
	.uleb128 0x3
	.4byte	.LASF46
	.byte	0x9
	.byte	0x65
	.byte	0x9
	.4byte	0xd8
	.byte	0x12
	.uleb128 0x3
	.4byte	.LASF47
	.byte	0x9
	.byte	0x65
	.byte	0x15
	.4byte	0xd8
	.byte	0x14
	.uleb128 0x3
	.4byte	.LASF48
	.byte	0x9
	.byte	0x72
	.byte	0xf
	.4byte	0x200
	.byte	0x18
	.uleb128 0x3
	.4byte	.LASF49
	.byte	0x9
	.byte	0x74
	.byte	0x9
	.4byte	0x1c7
	.byte	0x1c
	.byte	0
	.uleb128 0x1d
	.4byte	0x89
	.byte	0x1
	.byte	0xc
	.byte	0x13
	.uleb128 0x5
	.byte	0x3
	.4byte	net_stage
	.uleb128 0xe
	.4byte	.LASF50
	.byte	0xd
	.byte	0x11
	.4byte	0x6a
	.uleb128 0x5
	.byte	0x3
	.4byte	udp_received
	.uleb128 0xe
	.4byte	.LASF51
	.byte	0xd
	.byte	0x1f
	.4byte	0x6a
	.uleb128 0x5
	.byte	0x3
	.4byte	udp_replied
	.uleb128 0xe
	.4byte	.LASF52
	.byte	0xd
	.byte	0x2c
	.4byte	0x6a
	.uleb128 0x5
	.byte	0x3
	.4byte	udp_errors
	.uleb128 0xc
	.4byte	.LASF53
	.byte	0x9
	.byte	0x87
	.byte	0x7
	.4byte	0xf0
	.4byte	0x337
	.uleb128 0x2
	.4byte	0x230
	.uleb128 0x2
	.4byte	0x1c2
	.uleb128 0x2
	.4byte	0x1ef
	.uleb128 0x2
	.4byte	0xd8
	.byte	0
	.uleb128 0xc
	.4byte	.LASF54
	.byte	0x7
	.byte	0x88
	.byte	0x7
	.4byte	0xf0
	.4byte	0x352
	.uleb128 0x2
	.4byte	0x1c2
	.uleb128 0x2
	.4byte	0x1c2
	.byte	0
	.uleb128 0xc
	.4byte	.LASF55
	.byte	0x7
	.byte	0x7a
	.byte	0xe
	.4byte	0x1c2
	.4byte	0x372
	.uleb128 0x2
	.4byte	0x11f
	.uleb128 0x2
	.4byte	0xd8
	.uleb128 0x2
	.4byte	0x14e
	.byte	0
	.uleb128 0xc
	.4byte	.LASF56
	.byte	0x7
	.byte	0x83
	.byte	0x6
	.4byte	0xc0
	.4byte	0x388
	.uleb128 0x2
	.4byte	0x1c2
	.byte	0
	.uleb128 0x10
	.4byte	.LASF57
	.byte	0x4
	.byte	0x7
	.uleb128 0x10
	.4byte	.LASF58
	.byte	0x4
	.byte	0x6
	.uleb128 0x11
	.4byte	.LASF60
	.byte	0x3
	.byte	0x9
	.byte	0xa
	.4byte	0x6a
	.uleb128 0x12
	.4byte	.LASF62
	.byte	0x9
	.byte	0x82
	.4byte	0x3bd
	.uleb128 0x2
	.4byte	0x230
	.uleb128 0x2
	.4byte	0x200
	.uleb128 0x2
	.4byte	0x1c7
	.byte	0
	.uleb128 0xc
	.4byte	.LASF59
	.byte	0x9
	.byte	0x7d
	.byte	0x7
	.4byte	0xf0
	.4byte	0x3dd
	.uleb128 0x2
	.4byte	0x230
	.uleb128 0x2
	.4byte	0x1ef
	.uleb128 0x2
	.4byte	0xd8
	.byte	0
	.uleb128 0x11
	.4byte	.LASF61
	.byte	0x9
	.byte	0x7b
	.byte	0x12
	.4byte	0x230
	.uleb128 0x12
	.4byte	.LASF63
	.byte	0x3
	.byte	0x7
	.4byte	0x3fb
	.uleb128 0x2
	.4byte	0x3fb
	.uleb128 0x1e
	.byte	0
	.uleb128 0x8
	.4byte	0x1f4
	.uleb128 0x11
	.4byte	.LASF64
	.byte	0x4
	.byte	0x5
	.byte	0x5
	.4byte	0x82
	.uleb128 0x10
	.4byte	.LASF65
	.byte	0x3
	.byte	0x8
	.uleb128 0x12
	.4byte	.LASF66
	.byte	0x3
	.byte	0x5
	.4byte	0x424
	.uleb128 0x2
	.4byte	0x424
	.byte	0
	.uleb128 0x8
	.4byte	0x1fb
	.uleb128 0x1f
	.4byte	.LASF78
	.byte	0x1
	.byte	0x32
	.byte	0x6
	.4byte	.LFB1
	.4byte	.LFE1-.LFB1
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x5ff
	.uleb128 0x15
	.ascii	"pcb\000"
	.byte	0x34
	.byte	0x15
	.4byte	0x230
	.4byte	.LLST7
	.4byte	.LVUS7
	.uleb128 0xe
	.4byte	.LASF67
	.byte	0x35
	.byte	0x14
	.4byte	0x1c9
	.uleb128 0x2
	.byte	0x91
	.sleb128 -44
	.uleb128 0xa
	.4byte	.LASF68
	.byte	0x36
	.byte	0xe
	.4byte	0x6a
	.4byte	.LLST8
	.4byte	.LVUS8
	.uleb128 0xa
	.4byte	.LASF69
	.byte	0x36
	.byte	0x18
	.4byte	0x6a
	.4byte	.LLST9
	.4byte	.LVUS9
	.uleb128 0xa
	.4byte	.LASF70
	.byte	0x37
	.byte	0xb
	.4byte	0xf0
	.4byte	.LLST10
	.4byte	.LVUS10
	.uleb128 0xa
	.4byte	.LASF71
	.byte	0x38
	.byte	0x9
	.4byte	0x82
	.4byte	.LLST11
	.4byte	.LVUS11
	.uleb128 0x20
	.4byte	.LLRL12
	.4byte	0x4f9
	.uleb128 0x15
	.ascii	"now\000"
	.byte	0x55
	.byte	0x12
	.4byte	0x6a
	.4byte	.LLST13
	.4byte	.LVUS13
	.uleb128 0x9
	.4byte	.LVL36
	.4byte	0x38f
	.uleb128 0x9
	.4byte	.LVL37
	.4byte	0x396
	.uleb128 0x4
	.4byte	.LVL41
	.4byte	0x3e9
	.4byte	0x4ef
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x3
	.byte	0x91
	.sleb128 -52
	.byte	0x6
	.byte	0
	.uleb128 0x9
	.4byte	.LVL49
	.4byte	0x388
	.byte	0
	.uleb128 0x4
	.4byte	.LVL19
	.4byte	0x413
	.4byte	0x510
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC1
	.byte	0
	.uleb128 0x9
	.4byte	.LVL20
	.4byte	0x40c
	.uleb128 0x4
	.4byte	.LVL21
	.4byte	0x413
	.4byte	0x530
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC2
	.byte	0
	.uleb128 0x9
	.4byte	.LVL22
	.4byte	0x400
	.uleb128 0x4
	.4byte	.LVL24
	.4byte	0x3e9
	.4byte	0x556
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC3
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
	.byte	0
	.uleb128 0x9
	.4byte	.LVL26
	.4byte	0x3dd
	.uleb128 0x4
	.4byte	.LVL27
	.4byte	0x3bd
	.4byte	0x580
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x75
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x91
	.sleb128 -44
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x3
	.byte	0xb
	.2byte	0xc000
	.byte	0
	.uleb128 0x4
	.4byte	.LVL29
	.4byte	0x3a2
	.4byte	0x59d
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x75
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x5
	.byte	0x3
	.4byte	udp_echo
	.byte	0
	.uleb128 0x4
	.4byte	.LVL30
	.4byte	0x413
	.4byte	0x5b4
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC6
	.byte	0
	.uleb128 0x4
	.4byte	.LVL31
	.4byte	0x413
	.4byte	0x5cb
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC7
	.byte	0
	.uleb128 0x9
	.4byte	.LVL32
	.4byte	0x396
	.uleb128 0x4
	.4byte	.LVL44
	.4byte	0x3e9
	.4byte	0x5eb
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC5
	.byte	0
	.uleb128 0x21
	.4byte	.LVL47
	.4byte	0x413
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC4
	.byte	0
	.byte	0
	.uleb128 0x22
	.4byte	.LASF79
	.byte	0x1
	.byte	0xf
	.byte	0xd
	.4byte	.LFB0
	.4byte	.LFE0-.LFB0
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x749
	.uleb128 0x13
	.ascii	"arg\000"
	.byte	0x1c
	.4byte	0x1c7
	.4byte	.LLST0
	.4byte	.LVUS0
	.uleb128 0x13
	.ascii	"pcb\000"
	.byte	0x31
	.4byte	0x230
	.4byte	.LLST1
	.4byte	.LVUS1
	.uleb128 0x13
	.ascii	"p\000"
	.byte	0x43
	.4byte	0x1c2
	.4byte	.LLST2
	.4byte	.LVUS2
	.uleb128 0x16
	.4byte	.LASF72
	.byte	0x26
	.4byte	0x749
	.4byte	.LLST3
	.4byte	.LVUS3
	.uleb128 0x16
	.4byte	.LASF73
	.byte	0x38
	.4byte	0x57
	.4byte	.LLST4
	.4byte	.LVUS4
	.uleb128 0xa
	.4byte	.LASF74
	.byte	0x12
	.byte	0x12
	.4byte	0x1c2
	.4byte	.LLST5
	.4byte	.LVUS5
	.uleb128 0xa
	.4byte	.LASF70
	.byte	0x13
	.byte	0xb
	.4byte	0xf0
	.4byte	.LLST6
	.4byte	.LVUS6
	.uleb128 0x4
	.4byte	.LVL5
	.4byte	0x352
	.4byte	0x6ab
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x1
	.byte	0x30
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x30
	.byte	0
	.uleb128 0x4
	.4byte	.LVL6
	.4byte	0x337
	.4byte	0x6c5
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
	.byte	0
	.uleb128 0x4
	.4byte	.LVL10
	.4byte	0x312
	.4byte	0x6f2
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x9
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x1
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x78
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x53
	.uleb128 0x2
	.byte	0x79
	.sleb128 0
	.byte	0
	.uleb128 0x4
	.4byte	.LVL12
	.4byte	0x3e9
	.4byte	0x709
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC0
	.byte	0
	.uleb128 0x4
	.4byte	.LVL13
	.4byte	0x372
	.4byte	0x71d
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.byte	0
	.uleb128 0x4
	.4byte	.LVL14
	.4byte	0x372
	.4byte	0x731
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
	.byte	0
	.uleb128 0x23
	.4byte	.LVL18
	.4byte	0x372
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x9
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x2
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0
	.byte	0
	.uleb128 0x8
	.4byte	0x1c9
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
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x3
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
	.uleb128 0x28
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x1c
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 4
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x9
	.uleb128 0x48
	.byte	0
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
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
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x21
	.sleb128 4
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
	.uleb128 0xc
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
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0xd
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
	.uleb128 0x38
	.uleb128 0xb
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
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0xf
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
	.uleb128 0x21
	.sleb128 8
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x10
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
	.uleb128 0x21
	.sleb128 6
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x11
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
	.uleb128 0x12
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
	.uleb128 0x13
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0x21
	.sleb128 15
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
	.uleb128 0x14
	.uleb128 0x4
	.byte	0x1
	.uleb128 0x3e
	.uleb128 0x21
	.sleb128 7
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 7
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 14
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x15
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
	.uleb128 0x16
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0x21
	.sleb128 16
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
	.uleb128 0x17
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
	.uleb128 0x18
	.uleb128 0x35
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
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
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x1b
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1c
	.uleb128 0x15
	.byte	0x1
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1d
	.uleb128 0x34
	.byte	0
	.uleb128 0x47
	.uleb128 0x13
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x1e
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x1f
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
	.uleb128 0x20
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x21
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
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
	.uleb128 0x23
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
	.byte	0
	.section	.debug_loclists,"",%progbits
	.4byte	.Ldebug_loc3-.Ldebug_loc2
.Ldebug_loc2:
	.2byte	0x5
	.byte	0x4
	.byte	0
	.4byte	0
.Ldebug_loc0:
.LVUS7:
	.uleb128 .LVU89
	.uleb128 .LVU96
	.uleb128 .LVU96
	.uleb128 .LVU106
	.uleb128 .LVU128
	.uleb128 .LVU137
	.uleb128 .LVU137
	.uleb128 .LVU138
	.uleb128 .LVU138
	.uleb128 .LVU145
.LLST7:
	.byte	0x6
	.4byte	.LVL26
	.byte	0x4
	.uleb128 .LVL26-.LVL26
	.uleb128 .LVL27-1-.LVL26
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL27-1-.LVL26
	.uleb128 .LVL33-.LVL26
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL42-.LVL26
	.uleb128 .LVL45-.LVL26
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL45-.LVL26
	.uleb128 .LVL46-.LVL26
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL46-.LVL26
	.uleb128 .LVL48-.LVL26
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS8:
	.uleb128 .LVU109
	.uleb128 .LVU110
	.uleb128 .LVU110
	.uleb128 .LVU128
	.uleb128 .LVU145
	.uleb128 .LVU146
	.uleb128 .LVU146
	.uleb128 .LVU151
	.uleb128 .LVU151
	.uleb128 0
.LLST8:
	.byte	0x6
	.4byte	.LVL34
	.byte	0x4
	.uleb128 .LVL34-.LVL34
	.uleb128 .LVL35-.LVL34
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL35-.LVL34
	.uleb128 .LVL42-.LVL34
	.uleb128 0x1
	.byte	0x57
	.byte	0x4
	.uleb128 .LVL48-.LVL34
	.uleb128 .LVL48-.LVL34
	.uleb128 0x1
	.byte	0x57
	.byte	0x4
	.uleb128 .LVL48-.LVL34
	.uleb128 .LVL49-1-.LVL34
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL49-1-.LVL34
	.uleb128 .LFE1-.LVL34
	.uleb128 0x1
	.byte	0x57
	.byte	0
.LVUS9:
	.uleb128 .LVU109
	.uleb128 .LVU110
	.uleb128 .LVU110
	.uleb128 .LVU125
	.uleb128 .LVU125
	.uleb128 .LVU128
	.uleb128 .LVU145
	.uleb128 0
.LLST9:
	.byte	0x6
	.4byte	.LVL34
	.byte	0x4
	.uleb128 .LVL34-.LVL34
	.uleb128 .LVL35-.LVL34
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL35-.LVL34
	.uleb128 .LVL40-.LVL34
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL40-.LVL34
	.uleb128 .LVL42-.LVL34
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL48-.LVL34
	.uleb128 .LFE1-.LVL34
	.uleb128 0x1
	.byte	0x58
	.byte	0
.LVUS10:
	.uleb128 .LVU96
	.uleb128 .LVU99
	.uleb128 .LVU99
	.uleb128 .LVU100
	.uleb128 .LVU128
	.uleb128 .LVU130
	.uleb128 .LVU130
	.uleb128 .LVU131
.LLST10:
	.byte	0x6
	.4byte	.LVL27
	.byte	0x4
	.uleb128 .LVL27-.LVL27
	.uleb128 .LVL28-.LVL27
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL28-.LVL27
	.uleb128 .LVL29-1-.LVL27
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL42-.LVL27
	.uleb128 .LVL43-.LVL27
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL43-.LVL27
	.uleb128 .LVL44-1-.LVL27
	.uleb128 0x1
	.byte	0x52
	.byte	0
.LVUS11:
	.uleb128 .LVU75
	.uleb128 .LVU78
	.uleb128 .LVU78
	.uleb128 .LVU85
	.uleb128 .LVU85
	.uleb128 .LVU89
	.uleb128 .LVU89
	.uleb128 .LVU110
	.uleb128 .LVU128
	.uleb128 .LVU145
.LLST11:
	.byte	0x6
	.4byte	.LVL22
	.byte	0x4
	.uleb128 .LVL22-.LVL22
	.uleb128 .LVL23-.LVL22
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL23-.LVL22
	.uleb128 .LVL25-.LVL22
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL25-.LVL22
	.uleb128 .LVL26-1-.LVL22
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL26-1-.LVL22
	.uleb128 .LVL35-.LVL22
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL42-.LVL22
	.uleb128 .LVL48-.LVL22
	.uleb128 0x1
	.byte	0x54
	.byte	0
.LVUS13:
	.uleb128 .LVU119
	.uleb128 .LVU121
	.uleb128 .LVU121
	.uleb128 .LVU128
	.uleb128 .LVU145
	.uleb128 .LVU151
	.uleb128 .LVU151
	.uleb128 0
.LLST13:
	.byte	0x6
	.4byte	.LVL38
	.byte	0x4
	.uleb128 .LVL38-.LVL38
	.uleb128 .LVL39-.LVL38
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL39-.LVL38
	.uleb128 .LVL42-.LVL38
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL48-.LVL38
	.uleb128 .LVL49-1-.LVL38
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL49-1-.LVL38
	.uleb128 .LFE1-.LVL38
	.uleb128 0x1
	.byte	0x54
	.byte	0
.LVUS0:
	.uleb128 0
	.uleb128 .LVU7
	.uleb128 .LVU7
	.uleb128 0
.LLST0:
	.byte	0x6
	.4byte	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL1-.LVL0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL1-.LVL0
	.uleb128 .LFE0-.LVL0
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
	.uleb128 .LVU13
	.uleb128 .LVU13
	.uleb128 .LVU34
	.uleb128 .LVU34
	.uleb128 .LVU37
	.uleb128 .LVU37
	.uleb128 .LVU48
	.uleb128 .LVU48
	.uleb128 .LVU53
	.uleb128 .LVU53
	.uleb128 0
.LLST1:
	.byte	0x6
	.4byte	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL2-.LVL0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL2-.LVL0
	.uleb128 .LVL9-.LVL0
	.uleb128 0x1
	.byte	0x57
	.byte	0x4
	.uleb128 .LVL9-.LVL0
	.uleb128 .LVL10-1-.LVL0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL10-1-.LVL0
	.uleb128 .LVL16-.LVL0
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
	.uleb128 .LVL16-.LVL0
	.uleb128 .LVL17-.LVL0
	.uleb128 0x1
	.byte	0x57
	.byte	0x4
	.uleb128 .LVL17-.LVL0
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
.LVUS2:
	.uleb128 0
	.uleb128 .LVU22
	.uleb128 .LVU22
	.uleb128 .LVU47
	.uleb128 .LVU47
	.uleb128 .LVU48
	.uleb128 .LVU48
	.uleb128 .LVU53
	.uleb128 .LVU53
	.uleb128 .LVU54
	.uleb128 .LVU54
	.uleb128 .LVU54
	.uleb128 .LVU54
	.uleb128 0
.LLST2:
	.byte	0x6
	.4byte	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL4-.LVL0
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL4-.LVL0
	.uleb128 .LVL15-.LVL0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL15-.LVL0
	.uleb128 .LVL16-.LVL0
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x2
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL16-.LVL0
	.uleb128 .LVL17-.LVL0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL17-.LVL0
	.uleb128 .LVL18-1-.LVL0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL18-1-.LVL0
	.uleb128 .LVL18-.LVL0
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x2
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL18-.LVL0
	.uleb128 .LFE0-.LVL0
	.uleb128 0x1
	.byte	0x54
	.byte	0
.LVUS3:
	.uleb128 0
	.uleb128 .LVU15
	.uleb128 .LVU15
	.uleb128 .LVU47
	.uleb128 .LVU47
	.uleb128 .LVU48
	.uleb128 .LVU48
	.uleb128 .LVU53
	.uleb128 .LVU53
	.uleb128 .LVU54
	.uleb128 .LVU54
	.uleb128 0
.LLST3:
	.byte	0x6
	.4byte	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL3-.LVL0
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL3-.LVL0
	.uleb128 .LVL15-.LVL0
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL15-.LVL0
	.uleb128 .LVL16-.LVL0
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x3
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL16-.LVL0
	.uleb128 .LVL17-.LVL0
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL17-.LVL0
	.uleb128 .LVL18-.LVL0
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x3
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL18-.LVL0
	.uleb128 .LFE0-.LVL0
	.uleb128 0x1
	.byte	0x58
	.byte	0
.LVUS4:
	.uleb128 0
	.uleb128 .LVU48
	.uleb128 .LVU48
	.uleb128 .LVU53
	.uleb128 .LVU53
	.uleb128 .LVU54
	.uleb128 .LVU54
	.uleb128 0
.LLST4:
	.byte	0x6
	.4byte	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL16-.LVL0
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.byte	0x4
	.uleb128 .LVL16-.LVL0
	.uleb128 .LVL17-.LVL0
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.byte	0x4
	.uleb128 .LVL17-.LVL0
	.uleb128 .LVL18-.LVL0
	.uleb128 0x2
	.byte	0x7d
	.sleb128 0
	.byte	0x4
	.uleb128 .LVL18-.LVL0
	.uleb128 .LFE0-.LVL0
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.byte	0
.LVUS5:
	.uleb128 .LVU23
	.uleb128 .LVU27
	.uleb128 .LVU27
	.uleb128 .LVU47
	.uleb128 .LVU54
	.uleb128 0
.LLST5:
	.byte	0x6
	.4byte	.LVL5
	.byte	0x4
	.uleb128 .LVL5-.LVL5
	.uleb128 .LVL6-1-.LVL5
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL6-1-.LVL5
	.uleb128 .LVL15-.LVL5
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL18-.LVL5
	.uleb128 .LFE0-.LVL5
	.uleb128 0x1
	.byte	0x56
	.byte	0
.LVUS6:
	.uleb128 .LVU27
	.uleb128 .LVU31
	.uleb128 .LVU31
	.uleb128 .LVU32
	.uleb128 .LVU37
	.uleb128 .LVU39
	.uleb128 .LVU54
	.uleb128 0
.LLST6:
	.byte	0x6
	.4byte	.LVL6
	.byte	0x4
	.uleb128 .LVL6-.LVL6
	.uleb128 .LVL7-.LVL6
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL7-.LVL6
	.uleb128 .LVL8-.LVL6
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL10-.LVL6
	.uleb128 .LVL11-.LVL6
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL18-.LVL6
	.uleb128 .LFE0-.LVL6
	.uleb128 0x1
	.byte	0x50
	.byte	0
.Ldebug_loc3:
	.section	.debug_aranges,"",%progbits
	.4byte	0x24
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
.LLRL12:
	.byte	0x5
	.4byte	.LBB2
	.byte	0x4
	.uleb128 .LBB2-.LBB2
	.uleb128 .LBE2-.LBB2
	.byte	0x4
	.uleb128 .LBB3-.LBB2
	.uleb128 .LBE3-.LBB2
	.byte	0x4
	.uleb128 .LBB4-.LBB2
	.uleb128 .LBE4-.LBB2
	.byte	0
.LLRL14:
	.byte	0x7
	.4byte	.LFB0
	.uleb128 .LFE0-.LFB0
	.byte	0x7
	.4byte	.LFB1
	.uleb128 .LFE1-.LFB1
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"",%progbits
.Ldebug_line0:
	.section	.debug_str,"MS",%progbits,1
.LASF12:
	.ascii	"net_rx_frames\000"
.LASF56:
	.ascii	"pbuf_free\000"
.LASF74:
	.ascii	"reply\000"
.LASF42:
	.ascii	"udp_pcb\000"
.LASF63:
	.ascii	"ConsolePrintf\000"
.LASF13:
	.ascii	"net_tx_frames\000"
.LASF68:
	.ascii	"last_arp\000"
.LASF3:
	.ascii	"short int\000"
.LASF44:
	.ascii	"remote_ip\000"
.LASF79:
	.ascii	"udp_echo\000"
.LASF78:
	.ascii	"main\000"
.LASF50:
	.ascii	"udp_received\000"
.LASF75:
	.ascii	"GNU C11 13.2.1 20231009 -mcpu=cortex-a8 -mfloat-abi"
	.ascii	"=soft -mno-unaligned-access -mthumb -march=armv7-a+"
	.ascii	"sec -g -O2 -std=gnu11 -ffreestanding -fno-builtin -"
	.ascii	"fno-tree-loop-distribute-patterns -fno-stack-protec"
	.ascii	"tor -fno-pie -fcommon -ffunction-sections -fdata-se"
	.ascii	"ctions -fno-unwind-tables -fno-asynchronous-unwind-"
	.ascii	"tables\000"
.LASF71:
	.ascii	"network_result\000"
.LASF59:
	.ascii	"udp_bind\000"
.LASF64:
	.ascii	"network_init\000"
.LASF52:
	.ascii	"udp_errors\000"
.LASF26:
	.ascii	"PBUF_RAM\000"
.LASF37:
	.ascii	"ip_addr\000"
.LASF24:
	.ascii	"PBUF_RAW\000"
.LASF11:
	.ascii	"net_stage\000"
.LASF57:
	.ascii	"network_arp_tick\000"
.LASF41:
	.ascii	"udp_recv_fn\000"
.LASF17:
	.ascii	"s8_t\000"
.LASF43:
	.ascii	"local_ip\000"
.LASF5:
	.ascii	"long long int\000"
.LASF40:
	.ascii	"char\000"
.LASF4:
	.ascii	"long int\000"
.LASF60:
	.ascii	"millis\000"
.LASF15:
	.ascii	"net_tx_busy\000"
.LASF72:
	.ascii	"address\000"
.LASF38:
	.ascii	"addr\000"
.LASF47:
	.ascii	"remote_port\000"
.LASF29:
	.ascii	"PBUF_POOL\000"
.LASF67:
	.ascii	"any_address\000"
.LASF6:
	.ascii	"unsigned char\000"
.LASF69:
	.ascii	"last_status\000"
.LASF2:
	.ascii	"signed char\000"
.LASF35:
	.ascii	"flags\000"
.LASF0:
	.ascii	"long long unsigned int\000"
.LASF9:
	.ascii	"uint32_t\000"
.LASF1:
	.ascii	"unsigned int\000"
.LASF8:
	.ascii	"uint16_t\000"
.LASF25:
	.ascii	"pbuf_layer\000"
.LASF66:
	.ascii	"serial_puts\000"
.LASF49:
	.ascii	"recv_arg\000"
.LASF54:
	.ascii	"pbuf_copy\000"
.LASF7:
	.ascii	"short unsigned int\000"
.LASF70:
	.ascii	"status\000"
.LASF20:
	.ascii	"err_t\000"
.LASF34:
	.ascii	"type\000"
.LASF55:
	.ascii	"pbuf_alloc\000"
.LASF14:
	.ascii	"net_drops\000"
.LASF73:
	.ascii	"port\000"
.LASF21:
	.ascii	"PBUF_TRANSPORT\000"
.LASF22:
	.ascii	"PBUF_IP\000"
.LASF53:
	.ascii	"udp_sendto\000"
.LASF76:
	.ascii	"main.c\000"
.LASF10:
	.ascii	"long unsigned int\000"
.LASF30:
	.ascii	"pbuf_type\000"
.LASF51:
	.ascii	"udp_replied\000"
.LASF77:
	.ascii	"/home/herbert/Documentos/OCLM2/.bbb_thumb_i3u3iwpc/"
	.ascii	"origem\000"
.LASF16:
	.ascii	"u8_t\000"
.LASF19:
	.ascii	"u32_t\000"
.LASF65:
	.ascii	"platform_init\000"
.LASF18:
	.ascii	"u16_t\000"
.LASF39:
	.ascii	"ip_addr_t\000"
.LASF45:
	.ascii	"so_options\000"
.LASF33:
	.ascii	"tot_len\000"
.LASF46:
	.ascii	"local_port\000"
.LASF58:
	.ascii	"network_poll\000"
.LASF61:
	.ascii	"udp_new\000"
.LASF48:
	.ascii	"recv\000"
.LASF28:
	.ascii	"PBUF_REF\000"
.LASF62:
	.ascii	"udp_recv\000"
.LASF27:
	.ascii	"PBUF_ROM\000"
.LASF32:
	.ascii	"payload\000"
.LASF31:
	.ascii	"next\000"
.LASF36:
	.ascii	"pbuf\000"
.LASF23:
	.ascii	"PBUF_LINK\000"
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
