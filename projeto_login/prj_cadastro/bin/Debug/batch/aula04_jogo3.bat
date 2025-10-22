@echo off
title Jogo JO-XEN-PO
color 0b
set /a vitoria=0
set /a derrota=0
set /a empate=0

:nome 
set /p nome=Digite o seu nome, por favor:

:menu

set /a sorteado=(%random% %%5) + 1
if %sorteado%==1 (
    set op=papel
)
if %sorteado%==2 (
    set op=pedra
)
if %sorteado%==3 (
    set op=tesoura
)
if %sorteado%==4 (
    set op=lagarto
)
if %sorteado%==5 (
    set op=spock
)

cls 
echo ::::::::::::::::::::::::::::::::::::::::
echo            SEJA BEM-VINDO
echo                 MENU
echo ::::::::::::::::::::::::::::::::::::::::
echo [1] PEDRA
echo [2] PAPEL
echo [3] TESOURA
echo [4] LAGARTO
echo [5] SPOCK
echo [6] ENCERRAR JOGO 
echo [7] REGRAS
echo :::::::::::::::::::::::::::::::::::::::::
echo.
set /p opcao=Escolha uma opcao:

if %opcao% equ 1 (goto:pedra)
if %opcao% equ 2 (goto:papel) 
if %opcao% equ 3 (goto:tesoura) 
if %opcao% equ 4 (goto:lagarto)
if %opcao% equ 5 (goto:spock)
if %opcao% equ 6 (exit)
if %opcao% equ 7 (goto:regras) else (
    echo.
    echo :::::::::::::::::::
    echo   Opcao invalida!
    echo :::::::::::::::::::
    echo.
    pause
    goto menu
)

:pedra
echo.
echo %nome% escolheu: PEDRA!
echo Computador escolheu: %op%
if %op% equ lagarto (
    echo ::::::::::::::::::::::::::
    echo   PARABENS!!VOCE GANHOU
    echo ::::::::::::::::::::::::::
    set /a vitoria+=1
)
if %op% equ tesoura (
    echo ::::::::::::::::::::::::::
    echo   PARABENS!!VOCE GANHOU
    echo ::::::::::::::::::::::::::
    set /a vitoria+=1
)
if %op% equ pedra (
    echo ::::::::::::::::::::::::::
    echo   OPS...EMPATOU!
    echo ::::::::::::::::::::::::::
    set /a empate+=1
)
if %op% equ papel (
    echo ::::::::::::::::::::::::::
    echo   QUE PENA...VOCE PERDEU
    echo ::::::::::::::::::::::::::
    set /a derrota+=1
)
if %op% equ spock (
    echo ::::::::::::::::::::::::::
    echo   QUE PENA...VOCE PERDEU
    echo ::::::::::::::::::::::::::
    set /a derrota+=1
)
goto placar


:papel
echo.
echo %nome% escolheu: PAPEL!
echo Computador escolheu: %op%
if %op% equ pedra (
    echo ::::::::::::::::::::::::::
    echo   PARABENS!!VOCE GANHOU
    echo ::::::::::::::::::::::::::
    set /a vitoria+=1
)
if %op% equ spock (
    echo ::::::::::::::::::::::::::
    echo   PARABENS!!VOCE GANHOU
    echo ::::::::::::::::::::::::::
    set /a vitoria+=1
)
if %op% equ papel (
    echo ::::::::::::::::::::::::::
    echo   OPS...EMPATOU!
    echo ::::::::::::::::::::::::::
    set /a empate+=1
)
if %op% equ tesoura (
    echo ::::::::::::::::::::::::::
    echo   QUE PENA...VOCE PERDEU
    echo ::::::::::::::::::::::::::
    set /a derrota+=1
)
if %op% equ lagarto (
    echo ::::::::::::::::::::::::::
    echo   QUE PENA...VOCE PERDEU
    echo ::::::::::::::::::::::::::
    set /a derrota+=1
)
goto placar


:tesoura
echo.
echo %nome% escolheu: TESOURA!
echo Computador escolheu: %op%
if %op% equ papel (
    echo ::::::::::::::::::::::::::
    echo   PARABENS!!VOCE GANHOU
    echo ::::::::::::::::::::::::::
    set /a vitoria+=1
)
if %op% equ lagarto (
    echo ::::::::::::::::::::::::::
    echo   PARABENS!!VOCE GANHOU
    echo ::::::::::::::::::::::::::
    set /a vitoria+=1
)
if %op% equ tesoura (
    echo ::::::::::::::::::::::::::
    echo   OPS...EMPATOU!
    echo ::::::::::::::::::::::::::
    set /a empate+=1
)
if %op% equ papel (
    echo ::::::::::::::::::::::::::
    echo   QUE PENA...VOCE PERDEU
    echo ::::::::::::::::::::::::::
    set /a derrota+=1
)
if %op% equ spock (
    echo ::::::::::::::::::::::::::
    echo   QUE PENA...VOCE PERDEU
    echo ::::::::::::::::::::::::::
    set /a derrota+=1
)
goto placar


:lagarto
echo.
echo %nome% escolheu: LAGARTO!
echo Computador escolheu: %op%
if %op% equ papel (
    echo ::::::::::::::::::::::::::
    echo   PARABENS!!VOCE GANHOU
    echo ::::::::::::::::::::::::::
    set /a vitoria+=1
)
if %op% equ spock (
    echo ::::::::::::::::::::::::::
    echo   PARABENS!!VOCE GANHOU
    echo ::::::::::::::::::::::::::
    set /a vitoria+=1
)
if %op% equ lagarto (
    echo ::::::::::::::::::::::::::
    echo   OPS...EMPATOU!
    echo ::::::::::::::::::::::::::
    set /a empate+=1
)
if %op% equ tesoura (
    echo ::::::::::::::::::::::::::
    echo   QUE PENA...VOCE PERDEU
    echo ::::::::::::::::::::::::::
    set /a derrota+=1
)
if %op% equ pedra (
    echo ::::::::::::::::::::::::::
    echo   QUE PENA...VOCE PERDEU
    echo ::::::::::::::::::::::::::
    set /a derrota+=1
)
goto placar

:spock
echo.
echo %nome% escolheu: SPOCK!
echo Computador escolheu: %op%
if %op% equ pedra (
    echo ::::::::::::::::::::::::::
    echo   PARABENS!!VOCE GANHOU
    echo ::::::::::::::::::::::::::
    set /a vitoria+=1
)
if %op% equ tesoura (
    echo ::::::::::::::::::::::::::
    echo   PARABENS!!VOCE GANHOU
    echo ::::::::::::::::::::::::::
    set /a vitoria+=1
)
if %op% equ spock (
    echo ::::::::::::::::::::::::::
    echo   OPS...EMPATOU!
    echo ::::::::::::::::::::::::::
    set /a empate+=1
)
if %op% equ papel (
    echo ::::::::::::::::::::::::::
    echo   QUE PENA...VOCE PERDEU
    echo ::::::::::::::::::::::::::
    set /a derrota+=1
)
if %op% equ lagarto (
    echo ::::::::::::::::::::::::::
    echo   QUE PENA...VOCE PERDEU
    echo ::::::::::::::::::::::::::
    set /a derrota+=1
)
goto placar


:placar
echo.
echo ::::::::::: PLACAR DO JOGO ::::::::::::::::::::
echo VITORIAS: %vitoria%
echo DERROTAS: %derrota%
echo EMPATES: %empate%
echo.
set /p resp=Deseja jogar novamente? [S/N]: 
if /i %resp% equ s goto menu
else exit 

:regras
echo :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
echo Pedra:
echo    Empata com Pedra; Ganha da Tesoura e Lagarto; Perde de Papel e Spock;
echo.
echo Papel:
echo    Empata com Papel; Ganha de Pedra e Spock; Perde de Tesoura e Lagarto;
echo.
echo Tesoura;
echo    Empata com Tesoura; Ganha de Lagarto e Papel; Perde de Papel e Spock;
echo.
echo Lagarto:
echo    Empata com Lagarto; Ganha de Papel e Spock; Perde de Pedra e Tesoura;
echo.
echo Spock:
echo    Empata com Spock; Ganha de Pedra e Tesoura; Perde de Lagarto e Papel;
echo :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::