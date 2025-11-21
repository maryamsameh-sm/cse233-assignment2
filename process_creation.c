#include <stdio.h>
#include <unistd.h>
#include <sys/types.h>

int main() {
    pid_t pid = fork();

    if (pid == 0) {
        printf("This is the child process. My PID is %d, Parent PID is %d\n", getpid(), getppid());
    } else if (pid > 0) {
        printf("This is the parent process. My PID is %d, Child PID is %d\n", getpid(), pid);
    } else {
        printf("Fork failed!\n");
    }
    return 0;
}

