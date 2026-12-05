@echo off
cd /d "%~dp0"
echo Afterglow exe hazirlaniyor...
if not exist afterglow.py (
  echo HATA: afterglow.py bu klasorde yok. Bu dosyayi afterglow.py ile ayni klasore koy.
  pause
  exit /b
)

set PY=
py -3 --version >nul 2>nul && set PY=py -3
if not defined PY (
  python --version >nul 2>nul && set PY=python
)
if not defined PY (
  for /d %%D in ("%LocalAppData%\Programs\Python\Python3*") do if exist "%%D\python.exe" set PY="%%D\python.exe"
)
if not defined PY (
  echo.
  echo Python otomatik bulunamadi.
  echo Python'un tam yolunu yapistir. Ornek:
  echo C:\Users\AD\AppData\Local\Programs\Python\Python312\python.exe
  set /p PYPATH=Yol: 
  set PYPATH=%PYPATH:"=%
  set PY="%PYPATH%"
)

echo Kullanilan Python:
%PY% --version
if errorlevel 1 (
  echo HATA: Bu Python calismadi. Yolu kontrol et.
  pause
  exit /b
)

set ICONARG=
if exist afterglow.ico (
  set ICONARG=--icon afterglow.ico
  echo IKON BULUNDU: afterglow.ico exe'nin logosu olarak kullanilacak.
) else (
  echo UYARI: afterglow.ico bu klasorde yok, exe varsayilan simgeyle olusacak!
)

echo.
echo Gerekli paketler kuruluyor ve exe hazirlaniyor. 5-10 dakika surebilir, pencereyi kapatma...
%PY% -m pip install -U pyinstaller PyQt6 yt-dlp numpy > exe_log.txt 2>&1
%PY% -m PyInstaller --noconfirm --clean --noconsole --onefile --name Afterglow %ICONARG% --collect-all yt_dlp afterglow.py >> exe_log.txt 2>&1
echo.
if exist dist\Afterglow.exe (
  echo BASARILI! dist klasorundeki Afterglow.exe hazir.
  explorer dist
) else (
  echo HATA oldu. Acilan exe_log.txt dosyasinin EN ALT kismini bana gonder.
  notepad exe_log.txt
)
pause
