# Compiler and flags
CC = clang
# Added -Iinclude to tell the compiler where to look for header files.
# Added -fPIE to make the executable position-independent.
CFLAGS = -g -fPIE -Iinclude

# Main target for the executable
EXECUTABLE = tokenizer
# Directory for the final executable
BINDIR = bin

# Directory for object files
OBJDIR = lib

# Source files are now located in the src directory.
SRCS = $(wildcard src/*.c)

# Object files are now prefixed with the object directory.
# This pattern substitution takes all src/file.c and makes them lib/file.o
OBJS = $(patsubst src/%.c,$(OBJDIR)/%.o,$(SRCS))

# Tell make where to find the source and header files
VPATH = src:include

# Main target to build the executable
all: $(BINDIR)/$(EXECUTABLE)

# Rule to link the object files into the final executable
$(BINDIR)/$(EXECUTABLE): $(OBJS)
	@mkdir -p $(BINDIR)
	$(CC) $(CFLAGS) $(OBJS) -o $@

# Pattern rule to compile .c files from src into .o files in lib
$(OBJDIR)/%.o: %.c
	@mkdir -p $(OBJDIR)
	$(CC) $(CFLAGS) -c $< -o $@

# Rule to run the executable
run: $(BINDIR)/$(EXECUTABLE)
	$(BINDIR)/$(EXECUTABLE)

# Rule to clean up the generated files and directories
clean:
	rm -rf $(OBJDIR) $(BINDIR)

.PHONY: all run clean