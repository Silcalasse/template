#include <cool.h>
#include <systemcall.h>
#include <stdio.h>

class Cool {
	public:
	Cool();
};

Cool::Cool() {
	puts("Hello2");
}

void function1(void) {
	Cool cool;
}


