@echo off
REM ============================================================================
REM AUTORA: Paula Lamelas
REM FECHA:09/11/2025
REM RESUMEN: 
REM ============================================================================

REM ----------------------------------------------------------------------------
REM CONFIGURACIÓ INICIAL
REM ----------------------------------------------------------------------------

REM Establecemos la páina de cóigos UTF-8 (65001) para poder mostrar orrectamente caracteres especiales del español
REM El "> nul" redirige la salida del comando para que no se vea en pantalla
chcp 65001 > nul

REM Limpia la pantalla de la consola para empezar con una pantalla en blanco
cls

REM ----------------------------------------------------------------------------
REM PRESENTACIÓN DEL DUELO
REM ----------------------------------------------------------------------------

REM Mostramos el tíulo del juego con formato visual
echo ========================================
echo   DUELO DE INSULTOS - MONKEY ISLAND
echo =======================================

REM "echo." imprime una línea en blanco (equivalente a echo sin nada)
echo.

REM Mostramos el insulto del oponente (Swordmaster)
echo INSULTO: ­He hablado con simios más educados que tú!
echo.

REM Mostramos las 5 opciones de respuesta posibles
echo RESPUESTAS A ELEGIR:
echo.
echo 1: Primero deberías dejar de usarla como un plumero.
echo 2: Qué apropiado, tú peleas como una vaca.
echo 3: Me alegra que asistieras a tu reunión familiar diaria.
echo 4: Ya te están fastidiando otra vez las almorranas, eh?
echo 5: Quiero asegurarme de que estuvieras a gusto conmigo.
echo.

REM ----------------------------------------------------------------------------
REM CAPTURA DE LA ELECCIÓN DEL USUARIO
REM ----------------------------------------------------------------------------

REM CHOICE: Comando que espera que el usuario pulse una tecla específica
REM   /c 12345  -> Solo acepta las teclas 1, 2, 3, 4 o 5
REM   /n        -> No muestra la lista de opciones válidas automáticamente
REM   /m        -> Muestra un mensaje personalizado antes de esperar input
REM
REM Cuando el usuario pulsa una tecla, CHOICE establece la variable ERRORLEVEL:
REM   - Si pulsa '1', ERRORLEVEL = 1
REM   - Si pulsa '2', ERRORLEVEL = 2
REM   - Si pulsa '3', ERRORLEVEL = 3 (esta es la RESPUESTA CORRECTA)
REM   - Si pulsa '4', ERRORLEVEL = 4
REM   - Si pulsa '5', ERRORLEVEL = 5
choice /c 12345 /n /m "Elige tu respuesta (1-5): "

REM ----------------------------------------------------------------------------
REM EVALUACIÓN DE LA RESPUESTA CON ERRORLEVEL
REM ----------------------------------------------------------------------------

REM IMPORTANTE: Los "if errorlevel" deben ir DE MAYOR A MENOR
REM Porque "if errorlevel N" significa "si ERRORLEVEL es MAYOR O IGUAL a N"
REM
REM Por ejemplo, si el usuario eligió 5:
REM   - "if errorlevel 5" es VERDADERO (5 >= 5) -> salta a :incorrecta
REM Si el usuario eligió 3:
REM   - "if errorlevel 5" es FALSO (3 < 5) -> continúa
REM   - "if errorlevel 4" es FALSO (3 < 4) -> continúa
REM   - "if errorlevel 3" es VERDADERO (3 >= 3) -> salta a :correcta

if errorlevel 5 goto incorrecta
if errorlevel 4 goto incorrecta
if errorlevel 3 goto correcta
if errorlevel 2 goto incorrecta
if errorlevel 1 goto incorrecta

REM ----------------------------------------------------------------------------
REM ETIQUETA: RESPUESTA CORRECTA
REM ----------------------------------------------------------------------------

:correcta
REM El jugador eligió la opción 3 la respuesta correcta
REM Guybrush ha ganado el duelo
echo.
echo ========================================
echo Me has vencido. Me uno a tu tripulación.
echo ========================================
REM Saltamos a la etiqueta :fin para evitar ejecutar el código de :incorrecta
goto fin

REM ----------------------------------------------------------------------------
REM ETIQUETA: RESPUESTA INCORRECTA
REM ----------------------------------------------------------------------------

:incorrecta
REM El jugador eligió cualquier opción que no sea la 3
REM La Swordmaster ha ganado el duelo
echo.
echo ========================================
echo ­Te vencí, mequetrefe!
echo ========================================
REM Saltamos a la etiqueta :fin para terminar el programa
goto fin

REM ----------------------------------------------------------------------------
REM ETIQUETA: FIN DEL PROGRAMA
REM ----------------------------------------------------------------------------

:fin
REM Imprimimos una línea en blanco para separar visualmente
echo.
REM PAUSE: Detiene la ejecución y muestra "Presione una tecla para continuar..."
REM Esto evita que la ventana de CMD se cierre inmediatamente al terminar
REM Esto evita que la ventana de CMD se cierre inmediatamente al terminar