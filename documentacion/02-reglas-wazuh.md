# Configuración de Wazuh para el Honeypot Cowrie

Para detectar la actividad del atacante en Cowrie, se configuraron reglas personalizadas en Wazuh.

## Reglas XML en Wazuh

A continuación, las 3 reglas principales implementadas (basadas en los requisitos del reto):

```xml
<!-- Regla 1: Detectar intento de inicio de sesión en Cowrie -->
<group name="cowrie,">
  <rule id="100100" level="5">
    <decoded_as>json</decoded_as>
    <field name="eventid">cowrie.login.failed</field>
    <description>Cowrie: Intento de inicio de sesión SSH fallido</description>
    <mitre>
      <id>T1110</id> <!-- Brute Force -->
    </mitre>
  </rule>

  <!-- Regla 2: Detectar inicio de sesión exitoso (¡Alerta máxima!) -->
  <rule id="100101" level="12">
    <decoded_as>json</decoded_as>
    <field name="eventid">cowrie.login.success</field>
    <description>Cowrie: ¡Atacante ha ingresado al honeypot con credenciales exitosas!</description>
  </rule>

  <!-- Regla 3: Detectar descarga de archivos (Ej. EICAR) -->
  <rule id="100102" level="10">
    <decoded_as>json</decoded_as>
    <field name="eventid">cowrie.session.file_download</field>
    <description>Cowrie: Archivo descargado por el atacante</description>
    <mitre>
      <id>T1105</id> <!-- Ingress Tool Transfer -->
    </mitre>
  </rule>
</group>
