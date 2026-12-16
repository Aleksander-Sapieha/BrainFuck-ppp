mkdir -p .dump
objdump -D build/bfppp.o > .dump/bfppp-disassembly.cpp-objdump
objdump -S build/bfppp.o > .dump/bfppp-source.cpp-objdump
objdump -t build/bfppp.o > .dump/bfppp-symbols.cpp-objdump
objdump -h build/bfppp.o > .dump/bfppp-header.cpp-objdump
objdump -r build/bfppp.o > .dump/bfppp-relocs.cpp-objdump
objdump -s build/bfppp.o > .dump/bfppp-contents.cpp-objdump
objdump -x build/bfppp.o > .dump/bfppp-allh.cpp-objdump