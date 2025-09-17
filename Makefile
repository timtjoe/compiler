# Master Makefile for the Scheme Interpreter Project

# List all subdirectories that contain their own Makefile.
# This makes it easy to add new components later.
SUBDIRS = tokenizer parser compiler

# The 'all' target builds every component of the project.
# The '-C' flag tells make to change into the specified directory
# before executing the 'all' target in that directory's Makefile.
all:
	@echo "Building all project components..."
	@for dir in $(SUBDIRS); do \
		$(MAKE) -C $$dir all; \
	done
	@echo "All components have been built successfully."

# The 'clean' target removes all generated files in all subdirectories.
clean:
	@echo "Cleaning all project components..."
	@for dir in $(SUBDIRS); do \
		$(MAKE) -C $$dir clean; \
	done
	@echo "All components have been cleaned."

# The 'run-tokenizer' target is a convenience for running the first component.
run-tokenizer:
	@$(MAKE) -C tokenizer run

# The '.PHONY' target ensures that 'all', 'clean', and 'run-tokenizer' are always executed
# as commands, even if files with the same names exist.
.PHONY: all clean run-tokenizer
