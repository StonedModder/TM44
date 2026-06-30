ifdef PS5_PAYLOAD_SDK
    include $(PS5_PAYLOAD_SDK)/toolchain/prospero.mk
else
    $(error PS5_PAYLOAD_SDK is undefined)
endif

ELF := TM44.elf

CFLAGS := -Os -Wall -Werror

all: $(ELF)

$(ELF): main.c
	$(CC) $(CFLAGS) -o $@ $^ -lkernel_sys -lSceSystemService
	$(STRIP) --strip-all $@

clean:
	rm -f $(ELF)

.PHONY: all clean
