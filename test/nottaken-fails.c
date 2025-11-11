#include <stdio.h>

int main() {
    int x = 0,i;
    for (i = 0; i < 1000000; i++) {
        if (i < 999999)  // taken almost every time
           { asm("nop");
             x++;
             
            }
    }
    printf("x = %d\n", x);
    return 0;
}
