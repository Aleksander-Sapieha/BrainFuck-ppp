PREFIX ?= /usr/local
DESTDIR ?=

all:
	@mkdir -p build
	@g++ -std=c++26 -o build/bfppp src/bfppp.cpp -lstdc++exp

install: all
	@install -d "$(DESTDIR)$(PREFIX)/bin" "$(DESTDIR)$(PREFIX)/lib/brainfuck-ppp"
	@install -m 755 build/bfppp "$(DESTDIR)$(PREFIX)/bin/bfppp"
	@install -m 644 src/stdlib/*.bfppp "$(DESTDIR)$(PREFIX)/lib/brainfuck-ppp/"

test: all
	@sh tests/imports.sh

clean:
	@rm -rf build
