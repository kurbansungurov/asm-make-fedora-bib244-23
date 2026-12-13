.PHONY: all asm ascii test clean
all: asm ascii
asm:
	$(MAKE) -C asm
ascii:
	$(MAKE) -C make
test: all
	test "$$(asm/bin/symmetry)" = 1
	$(MAKE) -C make test
clean:
	$(MAKE) -C asm clean
	$(MAKE) -C make clean
