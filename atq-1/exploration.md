# Exploracion

Hacemos un scan total con nmap `nmap -sC -sV -p- --min-rate 1000 -Pn 172.28.5.20 -oN /evidence/01_nmap_discovery.txt`. Vease steps.md para más info sobre el comando este.
da un montón de posibles servicios y vulnerabilidades. Todo está registrado en el log de evidencia, pero los tres que yo he atacado/probado han sido:

1. FTP: Puerto 21, vsftpd 2.3.4. Esta versión sufrió un ataque: se metió un troyano en el código. Lo atacamos, pero lo consideramos de poco interés para la asignatura. Más abajo
2. distcc: Puerto 3632, v1 (gnu 4.2.4). Sabemos que esta versión debería de permitir CVE-2004-2687, pero encontramos dos problemas, explicados más abajo.
3. HTTP: Puerto 80, apache 2.2.8 con PHP. Esta es mi principal vulnerabilidad

Basicamente esto es la exploración general. En el ataque a PHP si que utilizamos algo más de exploración para averiguar la versión PHP concreta.
