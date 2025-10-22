@echo off 
title OPERADORES MATEMATICOS
color 0b
set /a acumulador=0

:menu
cls
echo.
echo :::::::::::::::::::::::::::::::::
echo    OPERADORES MATEMATICOS
echo :::::::::::::::::::::::::::::::::
echo [J] Jogar
echo [L] Pontuacao dos jogadores
echo [E] Encerrar o jogo
echo :::::::::::::::::::::::::::::::::
echo.
set /p opcao=Digite sua opcao:

if /i %opcao% equ j goto jogo
if /i %opcao% equ l goto pontuacao
if /i %opcao% equ e exit
goto menu

:jogo
cls
set /a num1=(%random% %%10)
set /a num2=(%random% %%10)
set /a operadores=(%random% %%3)

if %operadores%==0 (
    set op=+
)
if %operadores%==1 (
    set op=-
) 
if %operadores%==2 (
    set op=*
)

cls
echo.
echo :::::::::::::::::::::::::::::::::::::
echo        %num1% %op% %num2% = ???
echo    QNTD DE ACERTOS: %acumulador%
echo :::::::::::::::::::::::::::::::::::::
echo.
set /p resultado=Digite o resultado da conta:

if %op% equ + (
    set /a conta=%num1% + %num2%
)

if %op% equ - (
    set /a conta=%num1% - %num2%
)

if %op% equ * (
    set /a conta=%num1% * %num2%
)

if %resultado% equ %conta% (
    set /a acumulador=%acumulador% + 1
    goto jogo
)


if %resultado% neq %conta% (
    goto erro
)

:erro
set /p nome=Digite o seu nome:
echo %nome%     %acumulador% > lista.txt
echo.
goto menu

:pontuacao 
cls 
echo :::::::::::::::::::::::::::::::
echo        LISTAGEM PONTUACAO
echo ::::::::::::::::::::::::::::::::
echo NOME     PONTUACAO
type lista.txt
echo :::::::::::::::::::::::::::::::
echo.
pause
goto menu
