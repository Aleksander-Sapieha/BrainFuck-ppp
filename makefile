all:
	@mkdir -p build
	@g++ -std=c++26 -o build/bfppp src/bfppp.cpp -lstdc++exp

install: all
	@install -m 755 build/bfppp /usr/local/bin/bfppp
	@mkdir -p /usr/local/lib/brainfuck-ppp
	@cp src/stdlib/*.bfppp /usr/local/lib/brainfuck-ppp/

clean:
	@rm -rf build
