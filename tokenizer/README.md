## Project: Scheme Tokenizer

This project implements a tokenizer for the Scheme programming language, written in C. It reads Scheme code from standard input and produces a list of tokens, which can then be used for further processing, such as parsing and evaluation.

The tokenizer is designed to follow an "Ahead-of-Time" (AOT) approach, where the entire input stream is first read into a single buffer. The tokenization process then traverses this buffer, and all generated tokens are stored in a **dynamic array**, which is then returned for further use by the main program. This approach optimizes for performance by minimizing repeated memory reallocations and `ungetc()` calls.

### Folder Structure

```
.
??? src/                    # Main .c source files (e.g., main.c, tokenizer.c)
??? include/                # Header files (.h) for shared functions and data structures
??? Makefile                # Makefile for building the project
??? README.md               # This file
??? tests/                  # Test cases and test scripts
??? CHANGELOG.md            # Records of changes and updates
??? bin/                    # Contains the final executable file
??? data/                   # For any data files or datasets
??? docs/                   # Project documentation and design specifications
??? lib/                    # Contains compiled object files (.o)
```

### Building the Project

To compile the project, navigate to the project's root directory and run `make`. This will create the necessary object files in the `lib` folder and the final executable in the `bin` folder.

```bash
make
```

### Running the Program

The tokenizer is designed to read from standard input (`stdin`). You can run the program in two ways:

1.  **Using `make run`:** The `Makefile` includes a convenience target to run the executable directly.

    ```bash
    make run
    ```

2.  **Piping a file:** To process a Scheme file, you can use input redirection. This is the standard method for testing the tokenizer.

    ```bash
    ./bin/tokenizer < tests/tokenizer-test.input.XX
    ```

-----

### Testing

To properly test your Scheme tokenizer, you will perform a two-step process to verify both its functionality and memory management.

#### 1\. Testing Functional Correctness

This step ensures that your program produces the correct output for a given input. The build system is set up to handle this process by using input redirection and the `diff` command.

**Steps:**

1.  **Create a test file pair:** In your `tests/` directory, create two files for each test case.

      * **`tokenizer-test.input.XX`:** Contains the Scheme code to be tokenized.
      * **`tokenizer-test.output.XX`:** Contains the expected, correct tokenized output.

2.  **Run the test command:** Execute the following command from your project's root directory.

    ```bash
    ./bin/tokenizer < tests/tokenizer-test.input.XX | diff - tests/tokenizer-test.output.XX
    ```

If your program's output **matches** the expected output, the `diff` command will produce **no output**, indicating the test passed. If there is a **mismatch**, `diff` will show the differences, highlighting a bug in your tokenizer.

#### 2\. Testing Memory Management

This step ensures your program has no memory leaks or errors. The provided `valgrind.sh` script is a convenient way to run your program through `Valgrind`, a powerful tool for memory analysis.

**Steps:**

1.  **Run the `valgrind.sh` script:** Execute the script from the command line, passing the input file as an argument.

    ```bash
    ./valgrind.sh tests/tokenizer-test.input.XX
    ```

The full report will be saved to `valgrind_output.log` and a summary will be printed to your terminal. A successful run with no memory errors or leaks will show a `LEAK SUMMARY` that reports **"0 bytes lost"**. Any other result indicates a problem that needs to be fixed.