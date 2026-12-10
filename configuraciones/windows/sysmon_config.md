# Configuración de Windows Server 2022 (WIN-SRV22)

El servidor tiene la IP 10.10.10.10 y actúa como servidor de archivos.

## 1. Instalación del Agente Wazuh
Se descargó el instalador MSI desde el manager y se instaló usando PowerShell:
```powershell
Invoke-WebRequest -Uri https://packages.wazuh.com/4.x/windows/wazuh-agent-4.7.3-1.msi -OutFile $env:tmp\wazuh-agent
msiexec.exe /i $env:tmp\wazuh-agent /q WAZUH_MANAGER='10.10.10.20' WAZUH_AGENT_GROUP='default'

Invoke-WebRequest -Uri https://download.sysinternals.com/files/Sysmon.zip -OutFile Sysmon.zip
Expand-Archive Sysmon.zip -DestinationPath C:\Sysmon
Invoke-WebRequest -Uri https://raw.githubusercontent.com/SwiftOnSecurity/sysmon-config/master/sysmonconfig-export.xml -OutFile C:\Sysmon\config.xml
C:\Sysmon\Sysmon64.exe -accepteula -i C:\Sysmon\config.xml
