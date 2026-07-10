CFLAG=-std=c11 -g -fno-common

spaceship: main.o
	$(CC) -o spaceship main.o $(LDFLAGS)

test: spaceship
	./test.sh

clean:
	rm -f spaceship *.o *~ tmp*

.PHONY: test clean
