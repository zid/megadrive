PHDRS
{
	ROM PT_LOAD;
	RAM PT_LOAD;
}

SECTIONS
{
	. = 0;
	ROM_START = .;

	.rom :
	{
		header.o (.vector_table);
		header.o (.header);
		* (.text);
		* (.rodata);
		* (.data);
		. = ALIGN(0x1000);
	} :ROM

	ROM_END = ALIGN(0x1000) - 1;

	. = 0xFF0000;
	.bss :
	{
		* (.bss);
	} :RAM

	/DISCARD/ : { * (.*); }
}
