#make file for ceaser cipher static library
LIBRARY_NAME = libcaesar_cipher.a
LIBRARY_SOURCES = caesar_decrypt.c caesar_encrypt.c
LIBRARY_OBJECTS = out/gen/caesar_decrypt.o out/gen/caesar_encrypt.o
CEASER_CIPHER_DIR = ./modules/caesar_cipher
LIBRARY_HEADERS = caesar_cipher.h
LIBRARY_CFLAGS = -I$(CEASER_CIPHER_DIR)/inc 
AR = ar
CC = gcc
.PHONY: lib clean
lib: $(LIBRARY_OBJECTS)
	mkdir -p out/lib
	$(AR) -cr out/lib/$(LIBRARY_NAME) $(LIBRARY_OBJECTS)
out/gen/caesar_decrypt.o: $(CEASER_CIPHER_DIR)/src/caesar_decrypt.c
	mkdir -p out/gen
	$(CC) -c $^ $(LIBRARY_CFLAGS) -o $@
out/gen/caesar_encrypt.o: $(CEASER_CIPHER_DIR)/src/caesar_encrypt.c
	mkdir -p out/gen
	$(CC) -c $^ $(LIBRARY_CFLAGS) -o $@

