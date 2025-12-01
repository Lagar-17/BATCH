@echo off
REM AUTORA: Paula Lamelas
REM FECHA: 05/11/2025
REM RESUMEN: Script que solicita dos n£meros enteros sin signo, verifica que el primero sea menor que el segundo e imprime todos los n£meros impares en ese rango.

REM Establecemos la página de códigos para representar los caracteres especiales de nuestro idioma.
chcp 65001 >nul
REM El >nul oculta el mensaje de confirmación del cambio de página de códigos

REM Habilita la expansión retardada de variables (necesario para usar !variable! dentro de bucles)
setlocal enabledelayedexpansion

REM Etiqueta de inicio - permite reiniciar el proceso si los números no son válidos
:inicio
echo.
echo ========================================
echo   CALCULADORA DE NÚMEROS IMPARES
echo ========================================
echo.

REM Etiqueta para solicitar el primer número
:pedir_num1

REM Inicializa la variable num1 como vacía
set "num1="

REM Solicita al usuario que introduzca el primer número y lo guarda en num1
set /p num1="Introduce el primer número (entero sin signo): "

REM Verifica que el usuario haya introducido algo (que num1 no esté vacío)
if not defined num1 (
    echo ERROR: Debes introducir un valor.
    goto pedir_num1
)

REM Validación con expresión regular:
REM echo %num1%| - envía el valor de num1 por tubería
REM findstr /r - busca usando expresión regular
REM "^[0-9][0-9]*$" - patrón que significa: inicio(^) + al menos un dígito [0-9] + cero o más dígitos [0-9]* + fin($)
REM >nul - oculta la salida del comando
REM errorlevel 1 indica que NO se encontró coincidencia (no es un número válido)
echo %num1%| findstr /r "^[0-9][0-9]*$" >nul
if errorlevel 1 (
    echo ERROR: Debes introducir un número entero sin signo ^(sin decimales ni signos^).
    REM El símbolo ^ escapa los paréntesis para que se muestren literalmente
    goto pedir_num1
)

REM Etiqueta para solicitar el segundo número (mismo proceso que num1)
:pedir_num2
set "num2="
set /p num2="Introduce el segundo número (entero sin signo): "

REM Verifica que no esté vacío
if not defined num2 (
    echo ERROR: Debes introducir un valor.
    goto pedir_num2
)

REM Verifica que sea un entero sin signo (misma validaci¢n que num1)
echo %num2%| findstr /r "^[0-9][0-9]*$" >nul
if errorlevel 1 (
    echo ERROR: Debes introducir un n£mero entero sin signo ^(sin decimales ni signos^).
    goto pedir_num2
)

REM Verifica que num1 sea ESTRICTAMENTE menor que num2
REM GEQ significa "Greater or Equal" (mayor o igual)
REM Si num1 >= num2, entonces NO cumple la condición de ser estrictamente menor
if %num1% GEQ %num2% (
    echo.
    echo ERROR: El primer número ^(%num1%^) debe ser ESTRICTAMENTE MENOR que el segundo ^(%num2%^).
    echo Por favor, introduce los números nuevamente.
    REM Vuelve al inicio para pedir ambos números de nuevo
    goto inicio
)

REM Muestra el encabezado de resultados
echo.
echo ========================================
echo Números impares entre %num1% y %num2%:
echo ========================================
echo.

REM Variable para controlar si se encontró al menos un número impar
set "encontrado=0"

REM Bucle FOR que itera desde num1 hasta num2 de 1 en 1
REM Sintaxis: for /l %%variable in (inicio, incremento, fin)
REM %%i toma cada valor del rango (num1, num1+1, num1+2, ..., num2)
for /l %%i in (%num1%,1,%num2%) do (
    REM Calcula el resto de dividir %%i entre 2
    REM set /a permite operaciones aritm‚ticas
    REM %%2 es el operador módulo (resto de la división)
    set /a resto=%%i%%2
    
    REM Si el resto es diferente de 0 (NEQ = Not EQual), el número es impar
    REM Usamos !resto! con exclamaciones por enabledelayedexpansion
    if !resto! NEQ 0 (
        REM Imprime el número impar
        echo %%i
        REM Marca que se encontró al menos un impar
        set "encontrado=1"
    )
)

REM Si no se encontró ningún número impar, muestra un mensaje
if !encontrado!==0 (
    echo No hay números impares en este rango.
)

REM Muestra el pie de página y pausa para que el usuario vea los resultados
echo.
echo ========================================
pause
REM Finaliza el entorno local de variables
