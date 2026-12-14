@echo off
chcp 65001 >nul
title AfterBot 1899
cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
  echo Node.js n'est pas installe. Installe la version LTS sur https://nodejs.org puis relance ce fichier.
  start https://nodejs.org
  pause
  exit /b
)

rem Windows enleve parfois le point au telechargement : env -> .env
if not exist .env if exist env ren env .env
if not exist .env if exist env.txt ren env.txt .env

if not exist .env (
  echo Le fichier .env manque dans ce dossier. Ajoute-le puis relance.
  pause
  exit /b
)

findstr /r /c:"^DISCORD_TOKEN=.." .env >nul
if errorlevel 1 (
  echo Le token est vide : ouvre le fichier .env et colle ton token apres DISCORD_TOKEN=
  notepad .env
  pause
  exit /b
)

if not exist node_modules (
  echo Installation des dependances, une seule fois...
  call npm install
)

echo Lancement d'AfterBot 1899. Ferme cette fenetre pour arreter le bot.
call npm start
pause
