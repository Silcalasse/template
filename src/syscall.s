    .text
    .globl SYSCALL
    .type SYSCALL, @function

SYSCALL:
    # C ABI:
    # rdi = id
    # rsi = arg0
    # rdx = arg1
    # rcx = arg2
    # r8  = arg3
    # r9  = arg4
    # [rsp+8] = arg5

    movq %rdi, %rax
    movq %rsi, %rdi
    movq %rdx, %rsi
    movq %rcx, %rdx
    movq %r8,  %r10
    movq %r9,  %r8
    movq 8(%rsp), %r9

    syscall

    ret

    .size SYSCALL, .-SYSCALL
    .section .note.GNU-stack,"",@progbits

