#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main() {
    pid_t pid_mpstat, pid_ps;

    // First child process for mpstat
    pid_mpstat = fork();

    if (pid_mpstat < 0) {
        perror("Failed to fork for mpstat");
        exit(1);
    }

    if (pid_mpstat == 0) {
        // Child process 1: run mpstat
        printf("Running mpstat in child process with PID: %d\n", getpid());
        char *args_mpstat[] = {"/usr/bin/mpstat", NULL};
        execv(args_mpstat[0],args_mpstat);
        printf("execv failed for mpstat");
        exit(2);
    }

    // Second child process for ps
    pid_ps = fork();

    if (pid_ps < 0) {
        perror("Failed to fork for ps");
        exit(EXIT_FAILURE);
    }

    if (pid_ps == 0) {
        printf("Running ps in child process with PID: %d\n", getpid());
        // Child process 2: run ps
        char *args_ps[] = {"/bin/ps", NULL};
        execv(args_ps[0], args_ps);
        printf("execv failed for ps");
        exit(EXIT_FAILURE);
    }

    // Parent waits for both children
    waitpid(pid_mpstat, NULL, 0);
    waitpid(pid_ps, NULL, 0);

    printf("Both worker processes have finished.\n");

    return 0;
}
