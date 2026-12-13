.PHONY: all run clean
all: bin/symmetry
bin/symmetry: bin/symmetry.o
	$(LD) $< -o $@
bin/symmetry.o: symmetry.s | bin
	$(AS) --64 -g $< -o $@
bin:
	mkdir -p $@
run: bin/symmetry
	./bin/symmetry
clean:
	$(RM) bin/symmetry bin/symmetry.o
