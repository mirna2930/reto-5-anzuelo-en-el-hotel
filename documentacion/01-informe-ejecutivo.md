# Informe Ejecutivo - Reto 5: "Anzuelo en el hotel"
*Empresa:* Hotel Casa Bahía (Casco Viejo)
*Especialidad:* Engaño y CTI (Cowrie + SOAR ligero)

## 1. Resumen Ejecutivo
El Hotel Casa Bahía ha experimentado múltiples intentos de acceso SSH no autorizados. Para proteger la infraestructura real sin interrumpir las reservas, se implementó un sistema de engaño (honeypot) utilizando Cowrie. Este sistema simula un servidor vulnerable, capturando las credenciales y comandos del atacante, al mismo tiempo que automatiza el bloqueo de las direcciones IP maliciosas en los sistemas reales en menos de 2 minutos.

## 2. Situación y Solución
- *Problema:* Ataques de fuerza bruta SSH constantes provenientes de IPs desconocidas.
- *Solución:* 
  1. Despliegue de Cowrie en Docker como un señuelo.
  2. Integración con Wazuh para centralizar los logs y alertar en tiempo real.
  3. Enriquecimiento de IPs con Inteligencia de Amenazas (CTI) local.
  4. Automatización de bloqueo (Respuesta Activa en Wazuh).

## 3. Resultados y Métricas
- *MTTD (Tiempo Medio de Detección):* Menos de 10 segundos (Wazuh detecta el intento en el log de Cowrie al instante).
- *MTTR (Tiempo Medio de Respuesta):* Menos de 2 minutos (El script de bloqueo automático se ejecuta en el firewall).
- *Impacto:* Se registraron más de X intentos de fuerza bruta (Hydra) y se bloqueó la IP del atacante exitosamente. El sistema real (WIN-SRV22 y UBU-SOC) nunca estuvo expuesto.

## 4. Conclusión
La implementación del honeypot no solo protegió los activos reales, sino que transformó al atacante en una fuente de inteligencia (IOC), permitiendo a la administración del hotel entender las amenazas y automatizar las defensas sin necesidad de personal nocturno.
