#make file for xor cipher dynamic library
LIBRARY_NAME = libxor_cipher.so
LIBRARY_SOURCES = xor_decrypt.c xor_encrypt.c
LIBRARY_OBJECTS = out/gen/xor_decrypt.o out/gen/xor_encrypt.o
XOR_CIPHER_DIR = ./modules/xor_cipher
LIBRARY_HEADERS = xor_cipher.h
LIBRARY_CFLAGS = -I$(XOR_CIPHER_DIR)/inc 
CC = gcc
.PHONY: lib 
lib: $(LIBRARY_OBJECTS)
	mkdir -p out/lib
	$(CC) -shared -o out/lib/$(LIBRARY_NAME) $(LIBRARY_OBJECTS) $(LIBRARY_CFLAGS)
out/gen/xor_decrypt.o: $(XOR_CIPHER_DIR)/src/xor_decrypt.c
	mkdir -p out/gen
	$(CC) -fpic -c $^ $(LIBRARY_CFLAGS) -o $@
out/gen/xor_encrypt.o: $(XOR_CIPHER_DIR)/src/xor_encrypt.c
	mkdir -p out/gen
	$(CC) -fpic -c $^ $(LIBRARY_CFLAGS) -o $@

