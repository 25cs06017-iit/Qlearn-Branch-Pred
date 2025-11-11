#include <stdio.h>

int main() {
    int x = 0,i;
    for (i = 0; i < 1000000; i++) {
        if (i == 500000)  // taken only once
        {   asm("nop");
            x++;}
    }
    printf("x = %d\n", x);
    return 0;
}
