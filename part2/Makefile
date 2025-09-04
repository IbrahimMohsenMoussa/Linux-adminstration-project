ROOT_DIR = .
APP_DIR = application
MODULES_DIR = modules
CAESAR_CIPHER_DIR = $(MODULES_DIR)/caesar_cipher
XOR_CIPHER_DIR = $(MODULES_DIR)/xor_cipher
app_src = $(APP_DIR)/app.c
app_objects = out/gen/app.o
libraries = out/lib/caesar_cipher.a out/lib/xor_cipher.so
libxor=out/lib/xor_cipher.so
libcaesar=out/lib/caesar_cipher.a
CC = gcc
CFLAGS = -g -I$(CAESAR_CIPHER_DIR)/inc -I$(XOR_CIPHER_DIR)/inc
.PHONY: all clean
all: $(app_objects) $(libraries)
	$(CC) $(app_objects) -L./out/lib -Wl,-rpath=./out/lib -lcaesar_cipher -lxor_cipher $(CFLAGS) -o output
out/lib/caesar_cipher.a: $(CAESAR_CIPHER_DIR)/caesar_cipher.mk
	make -f $<
out/lib/xor_cipher.so: $(XOR_CIPHER_DIR)/xor_cipher.mk
	make -f $<
out/gen/app.o: $(app_src)
	mkdir -p out/gen
	$(CC) -c  $(CFLAGS)  $(app_src) -o $(app_objects)	
clean:
	rm -rf out 
	rm -f output