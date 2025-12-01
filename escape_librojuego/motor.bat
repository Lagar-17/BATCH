@echo off
REM ============================================================================
REM Script: motor.bat
REM Fecha: 15/11/2025
REM Autor: Jeet Warde, Laura Bescós y Paula Lamelas
REM ============================================================================

REM chcp: Cambia la página de códigos activa de la consola
REM 65001: Código para UTF-8 (permite acentos y cáracteres especiales)
REM >nul: Redirige la salida a nul para no mostrar el mensaje de confirmación
chcp 65001 >nul

REM setlocal: Crea un ambito local para variables
REM enabledelayedexpansion: Permite usar !variable! dentro de bucles
setlocal enabledelayedexpansion

REM ============================================================================
REM INICIALIZACIÓN: Leer título de la aventura
REM ============================================================================

REM if exist: Comprueba si el archivo existe
if exist titulo.txt (
    REM set /p: Lee una línea desde un archivo
    REM <titulo.txt: Redirige el contenido del archivo como entrada
    set /p TITULO=<titulo.txt
    
    REM title: Establece el título de la ventana CMD
    title !TITULO!
) else (
    title Librojuego
)

REM ============================================================================
REM VARIABLES GLOBALES
REM ============================================================================

REM Escenario inicial (siempre empieza en 1)
set ESCENARIO=1

REM Variable vacia para almacenar la accion del escenario anterior
set ACCION_ANTERIOR=

REM ============================================================================
REM BUCLE PRINCIPAL DEL JUEGO
REM ============================================================================

:LOOP_PRINCIPAL

REM Verificar que el escenario existe
REM if not exist: Comprueba que NO existe el archivo
if not exist %ESCENARIO%\escenario.txt (
    REM echo: Imprime texto en pantalla
    echo Error: Escenario %ESCENARIO% no existe.
    
    REM pause: Detiene la ejecución y espera una tecla
    pause
    
    REM exit /b 1: Sale del script con código de error 1
    exit /b 1
)

REM cls: Clear Screen - Limpia la pantalla
cls

REM ============================================================================
REM ESTABLECER AMBIENTE (colores)
REM ============================================================================

if exist %ESCENARIO%\ambiente.txt (
    REM Lee el tipo de ambiente (NOCHE, DIA, VICTORIA, etc.)
    set /p AMBIENTE=<%ESCENARIO%\ambiente.txt
    
    REM call: Llama a una subrutina dentro del script
    REM :ESTABLECER_AMBIENTE: Nombre de la subrutina
    REM !AMBIENTE!: Parámetro que se pasa (expansión diferida)
    call :ESTABLECER_AMBIENTE !AMBIENTE!
)

REM ============================================================================
REM MOSTRAR ACCION ANTERIOR
REM ============================================================================

REM if defined: Verifica si la variable tiene algún valor
if defined ACCION_ANTERIOR (
    echo !ACCION_ANTERIOR!
    REM echo.: Imprime una línea en blanco
    echo.
)

REM ============================================================================
REM MOSTRAR DESCRIPCIÓN DEL ESCENARIO
REM ============================================================================

REM type: Muestra el contenido completo de un archivo
type %ESCENARIO%\escenario.txt
echo.
echo.

REM ============================================================================
REM VERIFICAR SI ES ESCENARIO FINAL
REM ============================================================================

REM Verificar si opciones.txt existe
if not exist %ESCENARIO%\opciones.txt (
    echo.
    echo [FIN DE LA AVENTURA]
    echo.
    echo Presiona cualquier tecla para salir...
    pause >nul
    
    REM endlocal: Cierra el ambito local de variables
    endlocal
    
    REM color: Restaura colores por defecto (blanco sobre negro)
    color
    
    REM exit /b 0: Sale del script con codigo de exito 0
    REM Esto devuelve el control a la terminal normal
    exit /b 0
)

REM Verificar si opciones.txt esta vacío (escenario final)
REM for /f: Intenta leer la primera línea del archivo
REM Si el archivo esta vacío, no entra al bucle y PRIMERA_LINEA queda sin definir
set PRIMERA_LINEA=
for /f "delims=" %%a in (%ESCENARIO%\opciones.txt) do (
    set PRIMERA_LINEA=%%a
    REM goto: Sale del bucle despues de leer la primera línea
    goto :SALIR_FOR
)
:SALIR_FOR

REM if not defined: Verifica si la variable NO tiene valor (archivo vacío)
if not defined PRIMERA_LINEA (
    echo.
    echo [FIN DE LA AVENTURA]
    echo.
    echo Presiona cualquier tecla para salir...
    pause >nul
    
    REM endlocal: Cierra el ambito local de variables
    endlocal
    
    REM color: Restaura colores por defecto (blanco sobre negro)
    color
    
    REM exit /b 0: Sale del script con código de exito 0
    REM Esto devuelve el control a la terminal normal
    exit /b 0
)

REM ============================================================================
REM MOSTRAR OPCIONES DISPONIBLES
REM ============================================================================

echo Opciones:
echo.

REM Inicializa contador de opciones en 0
set CONTADOR=0

REM for /f: Bucle FOR para leer archivos línea por línea
REM "tokens=1,* delims= ": Divide cada línea usando ESPACIO como separador
REM   tokens=1: Primer token (número de escenario destino)
REM   *: Todo lo demas después del primer espacio (descripción)
REM %%a: Variable temporal para el primer token
REM %%b: Variable temporal para el resto
for /f "tokens=1,* delims= " %%a in (%ESCENARIO%\opciones.txt) do (
    REM set /a: Operación aritmética
    REM CONTADOR+=1: Incrementa el contador en 1
    set /a CONTADOR+=1
    
    REM Crea variables dinámicas OPCION_1, OPCION_2, etc.
    REM Almacena el número de escenario destino
    set OPCION_!CONTADOR!=%%a
    
    REM Muestra el número visible y la descripción
    echo !CONTADOR!: %%b
)

echo.

REM ============================================================================
REM PEDIR Y VALIDAR ELECCIÓN DEL JUGADOR
REM ============================================================================

:PEDIR_OPCION

REM set /p: Lee entrada del usuario desde teclado
set /p ELECCION="Elige una opción (1-%CONTADOR%): "

REM ============================================================================
REM VALIDAR QUE LA ENTRADA SEA UN NUMERO VÁLIDO
REM ============================================================================

REM Flag para indicar si la entrada es válida (0=no, 1=si)
set VALIDO=0

REM for /l: Bucle FOR con contador numérico
REM %%i in (1,1,%CONTADOR%): Desde 1 hasta CONTADOR, incrementando de 1 en 1
for /l %%i in (1,1,%CONTADOR%) do (
    REM Compara la elección con cada número válido
    if "!ELECCION!"=="%%i" set VALIDO=1
)

REM Si la entrada no es valida, vuelve a pedir
if %VALIDO%==0 (
    echo.
    echo [ERROR] Opcion no válida. Debes elegir un número entre 1 y %CONTADOR%.
    echo.
    REM goto: Salta a la etiqueta específicada
    goto PEDIR_OPCION
)

REM ============================================================================
REM OBTENER ESCENARIO DESTINO Y ACCIÓN
REM ============================================================================

REM Contador para identificar la línea del archivo
set LINEA_NUM=0

REM Vuelve a leer opciones.txt para extraer la informacion
for /f "tokens=1,* delims= " %%a in (%ESCENARIO%\opciones.txt) do (
    set /a LINEA_NUM+=1
    
    REM Si el número de línea coincide con la elección
    if !LINEA_NUM!==!ELECCION! (
        REM Actualiza el escenario al número destino
        set ESCENARIO=%%a
        
        REM Guarda la descripción de la acción para el siguiente escenario
        set ACCION_ANTERIOR=%%b
    )
)

REM goto: Vuelve al inicio del bucle principal
goto LOOP_PRINCIPAL

REM ============================================================================
REM SUBRUTINA: ESTABLECER COLORES SEGUN AMBIENTE
REM ============================================================================

:ESTABLECER_AMBIENTE

REM %~1: Primer parámetro pasado a la subrutina (sin comillas)
set AMB=%~1

REM if /i: Comparación sin distinguir mayúsculas/minúsculas
REM color XY: X=fondo, Y=texto (valores hexadecimales 0-F)

if /i "%AMB%"=="NOCHE" color 3
REM color 1F: Fondo negro + texto azul pastel

if /i "%AMB%"=="DIA" color 9E
REM color 9E: Fondo azul claro (9) + texto amarillo claro (E)

if /i "%AMB%"=="VICTORIA" color A0
REM color A0: Fondo verde claro (A) + texto negro (0)

if /i "%AMB%"=="DERROTA" color 40
REM color 4F: Fondo rojo (4) + texto negro (0)

if /i "%AMB%"=="INTERIOR" color 75
REM color 6D: Fondo gris claro (7) + texto purpura oscuro (5)

if /i "%AMB%"=="INTERACCIONA" color 60
REM color 75: Fondo marrón/amarillo oscuro (6) + texto negro (0)

REM exit /b: Sale de la subrutina y vuelve al punto de llamada
exit /b
