@echo off
title Jogo - adivinhando um numero
color 0b

:inicio 
cls
set /a numero=(%random% %%50) + 1
set /a cont=5
echo.
echo ::::::::::::::::::::::::::::::::::::
echo  BEM-VINDO AO JOGO DE ADVINHACAO

:tentativa
echo    TENTATIVAS RESTANTES: %cont%/5
echo ::::::::::::::::::::::::::::::::::::
echo.
set /p tentativa=Digite um numero entre 1 e 50:


if %tentativa% GTR 50 (
    cls
    echo.
    echo :::::::::::::::::::::::::::::::::::::::::
    echo    NUMERO ENTRE 1 E 50!! DIGITE NOVAMENTE
    goto tentativa)

if %tentativa% LSS 1 (
    cls
    echo.
    echo :::::::::::::::::::::::::::::::::::::::::
    echo    NUMERO ENTRE 1 E 50!! DIGITE NOVAMENTE
    goto tentativa)


if %tentativa% GTR %numero% (
    cls
    echo.
    echo ::::::::::::::::::::::::::::::::: 
    echo    O NUMERO SORTEADO E MENOR 
)

if %tentativa% LSS %numero% (
    cls
    echo.
    echo ::::::::::::::::::::::::::::::::: 
    echo    O NUMERO SORTEADO E MAIOR
)

if %tentativa% EQU %numero% ( 
    cls
    echo ::::::::::::::::::::::::::::::::: 
    echo    VOCE ACERTOU, PARABENS!
    echo ::::::::::::::::::::::::::::::::: 
    goto final)


set /a cont=%cont% - 1


if %cont% LEQ 0 (
    cls
    echo ::::::::::::::::::::::::::::::::: 
    echo          VOCE PERDEU! 
    echo    O NUMERO SORTEADO ERA: %numero%
    echo ::::::::::::::::::::::::::::::::: 
    goto final
)

goto tentativa

:final
echo.
set /p resp=Deseja jogar novamente? [S/N]: 
if /i %resp% equ s goto inicio
else exit 