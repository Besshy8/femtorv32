#include <stdio.h>
#include <ctype.h>
#include <stdint.h>
#include <stdlib.h>
#include <assert.h>

static void parse_expr(void);
static void parse_term(void);
static void parse_factor(void);

static int cur = ' ';

static void next_char(void) {
    cur = getchar(); // stdinから1文字読む
}

static void skip_spaces(void) {
    while (cur == ' ' || cur == '\t' || cur == '\r') {
        next_char();
    }
}

static int read_number(void) {
    skip_spaces();

    if (!isdigit(cur)) {
        fprintf(stderr, "number expected\n");
        exit(1);
    }

    int x = 0;
    while (isdigit(cur)) {
        x = x * 10 + (cur - '0');
        next_char(); // curを1進める
    }
    return x;
}

static void emit_push(int x) {
    printf("01%02x\n", (uint8_t)x);
}

static void emit_add(void) {
    printf("0300\n");
}

static void emit_sub(void) {
    printf("0400\n");
}

static void emit_mul(void) {
    printf("0500\n");
}

static void emit_out(void) {
    printf("0200\n");
}


// factor = '(' expr ')' | number
static void parse_factor(void) {
    if (cur == '(') {
        next_char(); // skip '('
        parse_expr();
        assert(cur == ')'); // ')'が来なければエラー
        next_char(); // skip ')'
    } else {
        int x = read_number();
        emit_push(x);
    }
}

// term = factor ('*' factor)* (*が続く限り処理を続ける)
// e.g 3*4
static void parse_term(void) {
    parse_factor();

    skip_spaces();
    while (cur == '*') {
        next_char();             
        parse_factor();
        emit_mul();   // MUL
        skip_spaces();
    }
}

// expr = term (('+'|'-') term)* 
static void parse_expr(void) {
    parse_term();

    skip_spaces();
    while (cur == '+' || cur == '-') {
        int op = cur;
        next_char();             
        parse_term();

        if (op == '+') { // 後置記法
            emit_add();
        } else {
            emit_sub();
        }
        skip_spaces();
    }
}

int main(void) {
    next_char();     // 最初の1文字を読む
    skip_spaces();

    if (cur == EOF) return 0;

    parse_expr();

    skip_spaces();
    if (cur != EOF && cur != '\n') {
        fprintf(stderr, "unexpected character: %c\n", cur);
        return 1;
    }

    emit_out(); // 0200
    return 0;
}