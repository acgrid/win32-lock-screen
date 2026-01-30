!IF EXIST(lock.ico)
RES = lockscreen.res
RCFLAGS =
!ELSE
RES =
!ENDIF

EXE = lockscreen.exe
OBJ = lockscreen.obj

CFLAGS = /nologo
LFLAGS = /SUBSYSTEM:WINDOWS user32.lib

all: $(EXE)

lockscreen.obj: lockscreen.c
	cl $(CFLAGS) /c lockscreen.c

lockscreen.res: lockscreen.rc lock.ico
	rc $(RCFLAGS) lockscreen.rc

$(EXE): $(OBJ) $(RES)
	cl $(OBJ) $(RES) /link $(LFLAGS)

clean:
	del /Q *.obj *.res *.exe
