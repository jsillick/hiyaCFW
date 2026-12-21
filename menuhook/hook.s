@ SPDX-License-Identifier: GPL-3.0-or-later
@ Modern Wi-Fi for cartridges started from the DSi Menu (ARM7 of launcher v512). In place of the Menu's call that
@ prepares a DS cartridge: note it in a free register of the power management (main RAM does not survive this
@ reset) and reboot. hiyaCFW sees the note and starts the cartridge with TWiLight Menu++'s cartridge launcher.
	.arm
	.section .text.hook
	.global hook
hook:
	ldrb	r12, [sl, #0x12]	@ Unit code of the header
	cmp	r12, #0			@ DS
	bne	PREPARE_DS
	mov	r0, #0x71		@ Free register
	mov	r1, #0x57		@ 'W'
	bl	PM_WRITE
	mov	r0, #0x70		@ Boot flag: warm boot
	mov	r1, #1
	bl	PM_WRITE
	mov	r0, #0x11		@ Reset
	mov	r1, #1
	bl	PM_WRITE
1:	b	1b
