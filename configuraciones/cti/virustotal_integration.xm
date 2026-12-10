<!-- 
  Integración de VirusTotal en Wazuh 
  Ubicación: /var/ossec/etc/ossec.conf en el Wazuh Manager
  Nota: Requiere una API Key gratuita de VirusTotal.
-->
<ossec_config>
  <integration>
    <name>virustotal</name>
    <!-- Reemplaza con tu API Key real obtenida en virustotal.com -->
    <api_key>TU_API_KEY_DE_VIRUSTOTAL_AQUI</api_key>
    <!-- Solo enviar a VirusTotal las alertas de nivel 10 o superior (Ej. Descarga de EICAR) -->
    <rule_id>100102,100103</rule_id>
    <alert_format>json</alert_format>
  </integration>
</ossec_config>
