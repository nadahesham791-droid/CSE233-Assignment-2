# CSE233 Lab 5 - Process Management, Linker, and Loader

A collection of C programs, build automation, and written explanations for **CSE233 Operating Systems (Lab 5 / Assignment 2)** demonstrating POSIX process creation with `fork()`, multi-file compilation and linking, dynamic library inspection with `ldd`, and automated building with GNU `make`.

## Installation

Make sure you are running a Linux/POSIX environment (such as Ubuntu or WSL) with `gcc`, `make`, and `ldd` installed.

Install GCC and Make on Ubuntu/Debian if needed:

```bash
sudo apt update
sudo apt install build-essential
```

Clone the repository and compile all C programs using the `Makefile`:

```bash
git clone https://github.com/nadahesham791-droid/CSE233-Assignment-2.git
cd CSE233-Assignment-2
make
```

## Usage

Run all compiled programs at once:

```bash
make run
```

Or run each program individually:

```bash
# Exercise 1: Demonstrate process creation with fork()
./process_creation

# Exercise 5: Demonstrate linking multiple object files (file1.o + file2.o)
./output_program

# Exercise 6: Run the simple program and inspect dynamically loaded libraries
./simple_program
ldd simple_program
```

Demonstrate incremental linking (Exercise 5):

```bash
# Modify file1.c, then run make to observe only file1.o recompiling and re-linking
make output_program
```

Clean compiled executables and object files:

```bash
make clean
```

See [answers.txt](./answers.txt) for full explanations of the Linker, Loader, every C program, Lab 5 shell process-management commands (`sleep 300 &`, `jobs`, `ps`, `kill`), and the `Makefile`. Terminal compilation and execution screenshots are stored in [screenshots/](./screenshots/).

## Project Structure

```text
.
├── process_creation.c   # Exercise 1: Process creation using fork() and getpid()
├── file1.c              # Exercise 5: Defines hello() for multi-file linking
├── file2.c              # Exercise 5: Declares and calls hello() from main()
├── simple_program.c     # Exercise 6: Simple executable inspected via ldd
├── Makefile             # Automates compiling, linking, running, and cleaning
├── answers.txt          # Theory (Linker & Loader) and code/Makefile explanations
├── screenshots/         # Screenshots of compiling and running each example
├── .gitignore           # Excludes compiled binaries and object files
├── LICENSE              # MIT Open Source License
└── README.md            # Project documentation
```

## Contributing

Pull requests are welcome. For major changes, please open an issue first to discuss what you would like to change.

Please make sure to update documentation and tests as appropriate.

## License

[MIT](https://choosealicense.com/licenses/mit/) — see the [LICENSE](./LICENSE) file for details.
