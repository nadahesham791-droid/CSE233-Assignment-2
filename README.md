CSE233 Lab 5 - Process Management, Linker, and Loader
This repository contains the solutions for CSE233 Operating Systems – Lab 5 (Assignment 2).
The project includes some simple C programs that demonstrate process creation using fork(), compiling and linking multiple C files, and checking shared libraries using ldd. It also includes a Makefile to make compiling and running the programs easier.
Requirements
To run the programs, you need a Linux environment such as Ubuntu or WSL.
Make sure you have the following tools installed:
GCC
GNU Make
ldd
To install the required tools on Ubuntu, run:
sudo apt update
sudo apt install build-essential
Download and Compile
Clone the repository and open its folder:
git clone https://github.com/nadahesham791-droid/CSE233-Assignment-2.git
cd CSE233-Assignment-2
Compile the programs using:
make
Running the Programs
You can run all programs using:
make run
Or run each program separately:
# Exercise 1: Process creation using fork()
./process_creation

# Exercise 5: Linking multiple C files
./output_program

# Exercise 6: Run the program
./simple_program

# Check the shared libraries
ldd simple_program
Testing the Makefile
In Exercise 5, you can test how the Makefile works by changing something in file1.c and running:
make output_program
The Makefile will compile the modified file again and link the program.
This helps demonstrate how make avoids recompiling files that have not changed.
Cleaning the Files
To remove the generated object files and executable programs, run:
make clean
Project Files
.
├── process_creation.c   # Program using fork()
├── file1.c              # Contains the hello() function
├── file2.c              # Calls the hello() function
├── simple_program.c     # Simple program used with ldd
├── Makefile             # Commands for building and running
├── answers.txt          # Answers to the lab questions
├── screenshots/         # Screenshots of the results
├── .gitignore
├── LICENSE
└── README.md
Lab Answers
The answers.txt file contains the answers and explanations for the lab exercises, including:
What the Linker and Loader do.
How the C programs work.
How the Makefile is used.
Linux process commands such as sleep 300 &, jobs, ps, and kill.
The screenshots folder contains screenshots showing the compilation and execution results.
License
This project is available under the MIT License. See the LICENSE file for more details.
