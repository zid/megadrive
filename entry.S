.global entry
.extern main

.section .text

entry:
	movel #DATA_START, %a0
	movel #RAM_START, %a1
	movel #DATA_LEN_WORDS, %d0

1:
	movew %a0@+, %a1@+
	dbra %d0, 1b

	movel #BSS_LEN_WORDS, %d0
	movel #BSS_START, %a0
2:
	movew #0, %a0@+
	dbra %d0, 2b

	bra main
