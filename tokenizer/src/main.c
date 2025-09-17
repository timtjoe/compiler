#include <stdio.h>
#include <stdlib.h>

/**
 * @brief This is a placeholder main function to test the build system.
 * * It expects a single command-line argument which is a filename.
 * It attempts to open the file and prints a success or failure message.
 * This is used to verify that the build and run commands are working correctly.
 */
int main(int argc, char* argv[]) {
    // Check if the correct number of command-line arguments are provided.
    // The first argument is the program name, the second should be the filename.
    if (argc != 2) {
        printf("Usage: %s <filename>\n", argv[0]);
        return 1;
    }

    const char* filename = argv[1];
    FILE* file = fopen(filename, "r");

    if (file == NULL) {
        perror("Error opening file");
        return 1;
    }

    printf("Successfully opened file: %s\n", filename);

    fclose(file);
    return 0;
}
