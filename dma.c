#include <stddef.h>
#include <stdint.h>
#include "regs.h"

void dma_to_cram(const void *pal, size_t len)
{
	unsigned char lo, md, hi;

	WRITE(VDP_DMA_LEN_LO, (len >> 1) & 0xFF);
	WRITE(VDP_DMA_LEN_HI, (len >> 9) & 0xFF);

	lo = ((uintptr_t)pal) >> 1;
	md = ((uintptr_t)pal) >> 9;
	hi = ((uintptr_t)pal) >> 17;

	WRITE(VDP_DMA_SRC_LO, lo);
	WRITE(VDP_DMA_SRC_MD, md);
	WRITE(VDP_DMA_SRC_HI, hi);

	VDP_ADDRESS = VDP_ADDR_CRAM_WRITE | VDP_ADDR_DMA;
}
