MEMORY
{
	ROM : ORIGIN = 0, LENGTH = 128K
	RAM : ORIGIN = 0xFF0000, LENGTH = 64K
}

SECTIONS
{
	. = 0;
	ROM_START = .;
	RAM_START = 0xFF0000;

	.rom :
	{
		header.o (.vector_table);
		header.o (.header);
		header.o (.text*);
		* (.text*);
		* (.rodata*);
		. = ALIGN(0x100);
	} >ROM

	DATA_START = .;

	.data :
	{
		* (.data*);
	} >RAM

	DATA_LEN_WORDS = SIZEOF(.data) / 2 - 1;

	ROM_END = ALIGN(0x1000) - 0xFF0001;

	.bss :
	{
		BSS_START = .;
		* (.bss);
	} >RAM
	BSS_LEN_WORDS = SIZEOF(.bss) / 2 - 1;

	/DISCARD/ : { * (.*); }
}
