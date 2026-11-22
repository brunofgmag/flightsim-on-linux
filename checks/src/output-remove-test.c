#include <windows.h>
#include <stdio.h>
#include <string.h>

static char result_path[MAX_PATH];

static void sibling_path(char *path, const char *name)
{
    char *slash;

    GetModuleFileNameA(NULL, path, MAX_PATH);
    if ((slash = strrchr(path, '\\'))) strcpy(slash + 1, name);
}

static void write_file(const char *path, const char *text)
{
    FILE *file;

    if (!(file = fopen(path, "w"))) return;
    fputs(text, file);
    fclose(file);
}

static int finish(int status, const char *text)
{
    write_file(result_path, text);
    printf("%s", text);
    return status;
}

static DWORD WINAPI watchdog(void *arg)
{
    Sleep(40000);
    write_file(result_path, "the test window stopped answering after the compositor removed a monitor\n");
    ExitProcess(1);
    return 0;
}

static void pump(DWORD milliseconds)
{
    DWORD end = GetTickCount() + milliseconds;
    MSG msg;

    while ((LONG)(end - GetTickCount()) > 0)
    {
        while (PeekMessageA(&msg, NULL, 0, 0, PM_REMOVE))
        {
            TranslateMessage(&msg);
            DispatchMessageA(&msg);
        }
        Sleep(10);
    }
}

static BOOL wait_for_monitors(int expected, DWORD milliseconds)
{
    DWORD end = GetTickCount() + milliseconds;

    while ((LONG)(end - GetTickCount()) > 0)
    {
        if (GetSystemMetrics(SM_CMONITORS) == expected) return TRUE;
        pump(100);
    }
    return GetSystemMetrics(SM_CMONITORS) == expected;
}

int main(void)
{
    WNDCLASSA window_class = {0};
    char ready_path[MAX_PATH], text[256];
    HWND hwnd;

    sibling_path(result_path, "output-remove.txt");
    sibling_path(ready_path, "output-remove-ready.txt");
    DeleteFileA(ready_path);

    window_class.lpfnWndProc = DefWindowProcA;
    window_class.hInstance = GetModuleHandleA(NULL);
    window_class.hbrBackground = GetStockObject(BLACK_BRUSH);
    window_class.lpszClassName = "output-remove";
    RegisterClassA(&window_class);

    hwnd = CreateWindowExA(0, window_class.lpszClassName, "output-remove", WS_POPUP | WS_VISIBLE,
                           100, 100, 400, 300, NULL, NULL, window_class.hInstance, NULL);
    if (!hwnd) return finish(2, "the window did not open\n");
    UpdateWindow(hwnd);

    if (!wait_for_monitors(2, 10000))
    {
        snprintf(text, sizeof(text), "monitors before the removal: %d, not the 2 the isolated KWin opens\n",
                 GetSystemMetrics(SM_CMONITORS));
        return finish(2, text);
    }

    CloseHandle(CreateThread(NULL, 0, watchdog, NULL, 0, NULL));
    write_file(ready_path, "ready\n");

    if (!wait_for_monitors(1, 20000))
    {
        snprintf(text, sizeof(text), "monitors 20 seconds after the compositor removed one: %d, still not 1\n",
                 GetSystemMetrics(SM_CMONITORS));
        return finish(1, text);
    }

    pump(1000);
    DestroyWindow(hwnd);
    return finish(0, "monitors after the compositor removed one: 1, and the window kept answering\n");
}
