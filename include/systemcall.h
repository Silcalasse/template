#ifndef SYSTEMCALL_H
#define SYSTEMCALL_H

#define M_SYSCALL(id, arg0, arg1, arg2, arg3, arg4, arg5, ...) SYSCALL((long) id, (long) arg0, (long) arg1, (long) arg2, (long) arg3, (long) arg4, (long) arg5)
#define syscall(id, ...) M_SYSCALL(id, __VA_ARGS__, 0, 0, 0, 0, 0, 0)

extern long SYSCALL(long id, long arg0, long arg1, long arg2,
                    long arg3, long arg4, long arg5);

#endif
