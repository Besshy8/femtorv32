#include <stdio.h>
#include <ctype.h>
#include <stdint.h>

static int skip_spaces(void) {
    int c;
    while ((c = getchar()) != EOF) {
        if (!isspace(c)) return c;
    }
    return EOF;
}

static int scan_int(int first_c, int *out) {
    int x = 0;
    int c = first_c;
    if (!isdigit(c)) return 0;

    while (isdigit(c)) {
        x = x * 10 + (c - '0');
        c = getchar();
    }
    if (c != EOF) ungetc(c, stdin);
    *out = x;
    return 1;
}

static int scan_op_or_eof(char *out_op) {
    int c = skip_spaces();
    if (c == EOF) return 0;
    if (c == '+' || c == '-' || c == '*') { *out_op = (char)c; return 1; }
    ungetc(c, stdin);
    return 0;
}

int main(void) {
    int c = skip_spaces();
    if (c == EOF) return 0;

    int x0 = 0;
    if (!scan_int(c, &x0)) return 0;

    // PUSH xx (01xx)
    printf("01%02x\n", (uint8_t)x0);

    for (;;) {
        char op;
        if (!scan_op_or_eof(&op)) break;

        int c2 = skip_spaces();
        if (c2 == EOF) break;

        int x = 0;
        if (!scan_int(c2, &x)) break;

        if (op == '-') {
            // PUSH XX (01xx)
            printf("01%02x\n", (uint8_t)x);
            // SUB (04)
            printf("0400\n");
        } else if(op == '+') {
            // PUSH XX (01xx)
            printf("01%02x\n", (uint8_t)x);
            // ADD (03)
            printf("0300\n");
        } else if(op == '*') {
            // PUSH XX (01xx)
            printf("01%02x\n", (uint8_t)x);
            // MUL (05)
            printf("0500\n");
        }
    }

    // OUT (0200)
    printf("0200\n");
    return 0;
}