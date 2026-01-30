#include <windows.h>
#include <stdlib.h>

int WINAPI WinMain(HINSTANCE hInst, HINSTANCE hPrev, LPSTR lpCmdLine, int nShowCmd)
{
    // Lock the workstation
    LockWorkStation();

    // Default delay of 200 milliseconds
    int delay = 2000;
    if (lpCmdLine && *lpCmdLine) {
        int v = atoi(lpCmdLine);
        if (v >= 0) {
            delay = v;
        }
    }

    if (delay > 0) {
        Sleep(delay);
    }

    // Turn off the monitor
    SendMessageTimeout(HWND_BROADCAST, WM_SYSCOMMAND, SC_MONITORPOWER, 2,
                   SMTO_ABORTIFHUNG, 100, NULL);
    
    ExitProcess(0);

    return 0;
}
