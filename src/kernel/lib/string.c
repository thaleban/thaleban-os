#include <lib/string.h>

void *memcpy(void *restrict dest, const void *restrict src, size_t n)
{
        void *d = dest;

        /* Not a C loop: at -O2 GCC can turn one into a call to memcpy itself.
         */
        __asm__ volatile("cld; rep movsb"
                         : "+D"(d), "+S"(src), "+c"(n)
                         :
                         : "memory", "cc");
        return dest;
}
