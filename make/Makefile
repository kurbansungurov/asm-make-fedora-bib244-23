CC = gcc
AS = as
SRC ?= src
BIN ?= bin
APP ?= ascii
TRACE ?= 0
CFLAGS ?= -std=c17 -O2 -g -Wall -Wextra -Wpedantic
ASFLAGS ?= --64 -g
# Разные режимы хранят свои объектные и исполняемые файлы.
OUT := $(BIN)/trace-$(TRACE)
TARGET := $(OUT)/$(APP)
OBJECTS := $(patsubst $(SRC)/%.c,$(OUT)/%.o,$(wildcard $(SRC)/*.c)) \
           $(patsubst $(SRC)/%.s,$(OUT)/%.o,$(wildcard $(SRC)/*.s))

.PHONY: all run test clean
all: $(TARGET)
$(TARGET): $(OBJECTS)
	$(CC) $(LDFLAGS) $^ $(LDLIBS) -o $@
$(OUT)/%.o: $(SRC)/%.c Makefile | $(OUT)
	$(CC) $(CPPFLAGS) -DTRACE=$(TRACE) $(CFLAGS) -MMD -MP -c $< -o $@
$(OUT)/%.o: $(SRC)/%.s Makefile | $(OUT)
	$(AS) $(ASFLAGS) $< -o $@
$(OUT):
	mkdir -p $@
run: $(TARGET)
	$(TARGET) $(ARGS)
test: $(TARGET)
	sh tests/check.sh $(TARGET)
clean:
	$(RM) $(BIN)/trace-*/$(APP) $(BIN)/trace-*/*.o $(BIN)/trace-*/*.d
-include $(OBJECTS:.o=.d)
