# Proyecto Final: Reto 5 - "Anzuelo en el hotel"
**Hotel Casa Bahía (Casco Viejo) | Técnicas de Seguridad Informática I (EID1067)**  

## 1. Introducción y Contexto
El presente repositorio documenta la implementación de un esquema de engaño y respuesta automatizada para el Hotel Casa Bahía. Ante los constantes ataques de fuerza bruta SSH y la falta de personal de seguridad nocturno, se desplegó un Honeypot (Cowrie) integrado con un SIEM (Wazuh) y un flujo de respuesta activa. Esto permite capturar la actividad del atacante, enriquecerla con inteligencia (CTI) y bloquear la IP maliciosa en menos de 2 minutos sin intervención humana.

## 2. Arquitectura del Laboratorio
El núcleo del laboratorio se desplegó en un servidor Ubuntu 24.04 (UBU-SOC). La arquitectura lógica es la siguiente:
![Diagrama de Arquitectura Reto 5](https://github.com/user-attachments/assets/119458eb-fbae-4b0d-9766-4bbc96c5fe61)

3. Despliegue de los Servicios (Docker)
3.1. Wazuh
Para levantar el SIEM, ve a la carpeta docker/wazuh/ y ejecuta:

bash
docker compose up -d
El Dashboard de Wazuh estará disponible en: https://10.10.10.20 (usuario: admin).

3.2. Cowrie (Honeypot)
Para levantar el señuelo, ve a la carpeta docker/cowrie/ y ejecuta:

bash
docker compose up -d
Esto levantará el contenedor cowrie en el puerto 2222. Los logs se guardan en formato JSON (cowrie.json), el cual es montado en el contenedor de Wazuh para su lectura en tiempo real.

4. Integración y Reglas de Detección
Se configuró Wazuh para leer el archivo cowrie.json y se crearon 3 reglas personalizadas en local_rules.xml basadas en MITRE ATT&CK:

Regla 100100 (Nivel 8): cowrie.login.success - Detecta cuando el atacante logra entrar al señuelo (T1078).

Regla 100101 (Nivel 6): cowrie.command.input - Detecta los comandos que ejecuta el atacante dentro del falso servidor (T1059).

Regla 100102 (Nivel 12): cowrie.session.file_download - Detecta descargas de archivos (como el EICAR) (T1105).

5. Respuesta Activa (Bloqueo Automático)
Se implementó un script (configuraciones/wazuh/bloqueo-ip.sh) que se dispara automáticamente cuando se activa la regla de login exitoso. El script extrae la IP del atacante, la bloquea usando iptables y envía una alerta a un Webhook (Discord/Telegram), reduciendo el MTTD y MTTR a menos de 2 minutos.

6. Evidencias de Funcionamiento (Logs y Terminal)
6.1. Contenedores Activos
![Contenedores activos](https://github.com/user-attachments/assets/1327aa90-7d17-43f2-a47e-7a9ae449d524)

6.2. Captura del Log JSON de Cowrie
Al ingresar desde Windows (10.10.10.10) al señuelo en el puerto 2222, Cowrie registró la sesión:
<img width="1090" height="486" alt="image" src="https://github.com/user-attachments/assets/17397775-ce18-4460-ac2f-d2a7ecf1a78a" />


6.3. Alerta Generada por Wazuh (Regla 100100)
Wazuh procesó el log anterior en tiempo real y disparó las alertas:
![Alerta Wazuh](https://github.com/user-attachments/assets/05343ed4-d495-40b6-a387-1215e4df17f2)

7. Informe Ejecutivo y Perfil del Atacante
Toda la documentación detallada se encuentra en la carpeta documentacion/:

Informe Ejecutivo

Perfil del Atacante y CTI

8. Autores
   
   Mirna Saenz
   
   Luis Sanchez
