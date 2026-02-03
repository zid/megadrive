#define VDP_CONTROL (*(volatile unsigned short *)0xC00004)
#define VDP_ADDRESS (*(volatile unsigned int *)0xC00004)
#define VDP_DATA (*(volatile unsigned short *)0xC00000)

#define VDP_ADDR_CRAM_WRITE 0xC0000000
#define VDP_ADDR_DMA 0x80

#define VDP_MODE1 0x0
#define VDP_MODE2 0x1
#define VDP_BGCOL 0x8
#define VDP_INCR  0xF

#define VDP_DMA_LEN_LO 0x13
#define VDP_DMA_LEN_HI 0x14

#define VDP_DMA_SRC_LO 0x15
#define VDP_DMA_SRC_MD 0x16
#define VDP_DMA_SRC_HI 0x17


#define VDPREG(r, v) (1<<15 | (r)<<8 | (v))
#define WRITE(r, v) (VDP_CONTROL = VDPREG((r), (v)))
