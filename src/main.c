#include <systemcall.h>

extern void function1(void);

void main(void) {
	syscall(1, 0, "Hello\n", 6);
	function1();
}
