BrainFuck-ppp
=============

BrainFuck-ppp is an interpreter for Brainfuck with functions, imports, and
additional input/output operations.

Build and run
-------------

The Makefile requires make and g++ with support for -std=c++26:

    make
    ./build/bfppp test.bfppp

The example emits terminal control sequences and prints "test" and "test2".
If no filename is provided, the interpreter reads program.bfppp from the
current directory. The command-line interpreter appends a newline after
executing the program.

If your compiler does not yet accept -std=c++26, the current source can also
be built with C++20:

    mkdir -p build
    g++ -std=c++20 -o build/bfppp src/bfppp.cpp

Run make install to install the interpreter and standard library under
/usr/local, or set PREFIX to choose another installation prefix. Run make
test to check imports, and make clean to remove the build directory.

Language
--------

Execution starts with 30,000 zeroed 8-bit cells and the pointer at the first
cell. The tape grows as needed in either direction. Cell arithmetic wraps
between 0 and 255.

    > <    Move the pointer right or left.
    + -    Increment or decrement the current cell.
    .      Write the current cell as a byte to standard output.
    ,      Read one byte from standard input into the current cell.
    [ ]    Repeat the enclosed code while the current cell is nonzero.
    #      Ignore the rest of the line.
    @      Set the current cell to zero.
    $      Write the current cell as an unsigned decimal number.
    =x     Set the current cell to the byte value of the next character, x.
    "text" Write text to standard output, up to the next unescaped quote.
    ?name{arguments}  Call a function with the given arguments.
    !path  Import another source file.
    %name{parameters}(body)  Define a function with the given parameters and body.

For example, =A. writes A, and +++$ writes 3. String literals support the
escapes \a, \b, \f, \n, \r, \t, \v, \\, \', and \". Octal escapes consume up
to three digits (for example, \033); hexadecimal escapes begin with \x and
consume all following hexadecimal digits (for example, \x1b). These escapes
write byte values. Characters not recognized as commands are ignored, but
command characters in ordinary text are still executed. Loop matching counts
brackets even inside comments, strings, or other constructs, so keep brackets
balanced within loop bodies.

Functions
---------

Define a function with %name{parameters}(body), and call it with
?name{arguments}. Parameters and arguments are comma-separated; use empty
braces when there are none. For example:

    %printChar{value}(=value.)
    ?printChar{A}

This writes A. Functions share the caller's tape and pointer. Parameters are
replaced by argument text throughout the body before it executes, including
inside strings and other names; they are not variables. Commas in arguments
cannot be escaped or nested. Missing arguments replace their parameters with
empty text, and extra arguments are ignored. Calls to undefined functions do
nothing; if a name is defined more than once, the first definition is used.

Imports
-------

Use !path followed by whitespace or the end of the file to execute another
source file in the same interpreter:

    !stdlib/io.bfppp
    ?printStr{Hello World}

Relative paths are first resolved from the directory of the importing file,
then tried as given from the current working directory. When the path contains
no dot, the interpreter also tries .bfppp and .bfpp extensions relative to the
importing file. Import errors are written to standard error. Imported files
share the tape and function definitions with the importing program.

If no local file is found, the interpreter searches the bundled or installed
standard library. Both !stdlib/io.bfppp and !io.bfppp refer to its io module;
the extensions may also be omitted. The build-tree lookup uses the executable's
location on Linux. An installed interpreter looks in ../lib/brainfuck-ppp
relative to its executable, then /usr/local/lib/brainfuck-ppp.

The bundled src/stdlib/io.bfppp defines printChar, inputChar, and printStr functions, along with many more.

License
-------

MIT; see LICENSE.
