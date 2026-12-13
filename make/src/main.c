#include <errno.h>
#include <inttypes.h>
#include <stdio.h>
#include <stdlib.h>

extern void invert_ascii(unsigned char *text, size_t length);

int main(int argc, char **argv) {
    if (argc < 2 || argc > 3 || argv[1][0] < '0' || argv[1][0] > '9') {
        fputs("Usage: lab CAPACITY [FILE]\n", stderr);
        return 2;
    }
    char *end;
    errno = 0;
    uintmax_t value = strtoumax(argv[1], &end, 10);
    if (errno || *end || value > SIZE_MAX) {
        fputs("Invalid capacity\n", stderr);
        return 2;
    }
    size_t capacity = (size_t)value;
    FILE *in = argc == 3 ? fopen(argv[2], "rb") : stdin;
    if (!in) {
        perror("Input");
        return 1;
    }
    unsigned char *text = malloc(capacity ? capacity : 1);
    int status = 1;
    if (!text) {
        fputs("Allocation failed\n", stderr);
        goto done;
    }
    size_t n = 0;
    int ch;
    while ((ch = fgetc(in)) != EOF) {
        if (in == stdin && ch == '\n') break;
        if (ch > 127 || n == capacity) {
            fputs("Non-ASCII input or capacity exceeded\n", stderr);
            goto done;
        }
        text[n++] = (unsigned char)ch;
    }
    if (ferror(in)) {
        perror("Read");
        goto done;
    }
#if TRACE
    fprintf(stderr, "capacity=%zu length=%zu\n", capacity, n);
#endif
    fputs("Input: ", stdout);
    fwrite(text, 1, n, stdout);
    invert_ascii(text, n);
    fputs("\nOutput: ", stdout);
    fwrite(text, 1, n, stdout);
    putchar('\n');
    status = (fflush(stdout) == EOF || ferror(stdout)) ? 1 : 0;
done:
    free(text);
    if (in != stdin) fclose(in);
    return status;
}
