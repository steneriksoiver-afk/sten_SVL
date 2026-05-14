# sten_SVL Lõputöö

## Paigaldamine
1. Klooni projekt: `git clone <link>`
2. Klooni Gen-Files: `git clone https://github.com/OkramL/Gen-Files`
3. Genereeri failid: `cd Gen-Files; .\Gen-Files.ps1; cd ..`

## Kasutamine
### Python
Käivita 500 korda:
`1..500 | ForEach-Object { py script_01.py Gen-Files/andmed }`
Analüüsi tulemust:
`py script_02.py`

### PowerShell Moodul
1. Import: `Import-Module .\My-Files\My-Files.psd1`
2. Kasuta: `Script_01 -Path Gen-Files/andmed`
3. Analüüsi: `Script_02`