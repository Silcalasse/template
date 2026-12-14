CC := gcc
CXX := g++

CPPFLAGS := -Iinclude
LDFLAGS :=

C_SRC := main.o
CXX_SRC := cool.o
ASM_SRC := syscall.o
TARGET := app #Make sure the second line of .gitignore matches the contents of TARGET

SRCDIR := src/
BUILDDIR := build/

all: $(TARGET)

#ASM
$(addprefix $(BUILDDIR), $(ASM_SRC)): $(BUILDDIR)%.o: $(SRCDIR)%.s
	@echo "Compiling $<"
	mkdir -p $(dir $@)
	$(CC) -c $< -o $@

#CXX
$(addprefix $(BUILDDIR), $(CXX_SRC)): $(BUILDDIR)%.o: $(SRCDIR)%.cpp
	@echo "Compiling $<"
	mkdir -p $(dir $@)
	$(CXX) $(CPPFLAGS) $(CFLAGS) -c $< -o $@

#C
$(addprefix $(BUILDDIR), $(C_SRC)): $(BUILDDIR)%.o: $(SRCDIR)%.c
	@echo "Compiling $<"
	mkdir -p $(dir $@)
	$(CC) $(CPPFLAGS) $(CFLAGS) -c $< -o $@

$(TARGET): $(addprefix $(BUILDDIR), $(C_SRC)) $(addprefix $(BUILDDIR), $(CXX_SRC)) $(addprefix $(BUILDDIR), $(ASM_SRC))
	$(CC) $^ -o $@ $(LDFLAGS)


clean:
	rm -f $(TARGET)
	rm -rf build/ 

.PHONY: all clean


