.extern entry

.section .vector_table
.long 0xFFFFF0
.long entry
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq
.long irq

.section .header
.ascii "SEGA MEGA DRIVE "
.ascii "(C)SEGA 2026.FEB"
.ascii "zid and nikolar "
.ascii "ゲーム       "
.ascii "project         "
.ascii "zid and nikolar "
.ascii "gaem project    "
.ascii "                "
.ascii "GM 00031337-69"
.byte '&', 'J' /* checksum */
.byte 'J', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
.long ROM_START
.long ROM_END
.long 0xFF0000
.long 0xFFFFFF
.ascii "            " /* sram */
.ascii "            " /* modem */
.ascii "          "
.ascii "          "
.ascii "          "
.ascii "          "
.ascii "  E"
.ascii "             "
