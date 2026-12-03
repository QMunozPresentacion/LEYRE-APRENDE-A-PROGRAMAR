gatos: main.c ui.c usuarios.c gatos.c config.h ui.h usuarios.h gatos.h
	gcc -std=c11 -Wall -Wextra -O0 -g -fno-stack-protector -no-pie main.c ui.c usuarios.c gatos.c -o gatos

clean:
	rm -f gatos
