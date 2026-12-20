remove-item "C:\ProgramData\FATEC\SI\" -Force -ErrorAction SilentlyContinue
New-Item -Path "C:\ProgramData\FATEC" -ItemType Directory -Force | Out-Null
icacls "C:\ProgramData\FATEC" /grant "*S-1-1-0:(OI)(CI)F" /T
net use \\sim1.ima.sp.gov.br\appsi '@poiotech2026!*' /user:PMC\11759111600
Copy-Item "\\sim1.ima.sp.gov.br\appsi\Bibliotecas\midas.dll" -Destination "C:\Windows\SysWOW64\midas.dll" -Force
& "C:\Windows\SysWOW64\regsvr32.exe" /s "C:\Windows\SysWOW64\midas.dll"
net use \\sim1.ima.sp.gov.br\appsi /delete
runas /netonly /user:PMC\11759111600 "\\sim1.ima.sp.gov.br\appsi\Executaveis\GCANavegacao.exe"
exit
