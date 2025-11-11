#include <stdio.h>

int main() {
    int x = 0,i;
    int history = 0;
    for ( i = 0; i < 1000000; i++) {
        if (((i / 5) % 2 == 0 && i % 3 == 0) || (history % 2 == 0)){
            asm("nop");
            x++;
        }
        history = (history << 1) | ((x % 2 == 0) ? 1 : 0);
    }
    printf("x = %d\n", x);
    return 0;
}
