Normas del entregable
Cada Security Team debe entregar, a través de la actividad preparada en la Enseñanza Virtual, un archivo zip llamado PAI5-STX.zip (donde X es el número del equipo), que deberá contener al menos:

Informe técnico en PDF (máximo 20 páginas, sin contar portada, índice, referencias ni anexos), con el proceso seguido, las pruebas realizadas y el análisis de los resultados. Estructura recomendada (cada apartado se corresponde con una fase del trabajo):
Portada e índice
Resumen ejecutivo: qué se hizo y el hallazgo principal (media página)
Alcance y escenario: la máquina objetivo y el entorno de pruebas utilizado
Metodología y herramientas: metodología NIST SP 800-115, TTPs y herramientas empleadas, con su versión
Reconocimiento: servicios, versiones y vulnerabilidades detectadas
Explotación: por cada vulnerabilidad, descripción, CVE/CWE/CVSS, técnica MITRE ATT&CK, prueba de concepto y pasos para reproducirla
Escalada de privilegios y post-explotación: escalada lograda y evidencias del alcance obtenido
Plan de mitigación: recomendación concreta para cada hallazgo
Conclusiones
Referencias (no cuentan para el límite de páginas)
Anexos (no cuentan para el límite de páginas; solo pueden contener evidencias: capturas y logs completos)
Evidencias técnicas. Scripts desarrollados y comandos utilizados, junto con las configuraciones de las herramientas empleadas (Nmap, Metasploit, etc.). Es obligatorio entregar también los logs y las capturas de todas las fases (reconocimiento, explotación, escalada y post-explotación). Entre las evidencias debe constar, de forma reproducible, la explotación de al menos dos vulnerabilidades distintas, el acceso no autorizado conseguido y la escalada de privilegios (por ejemplo, una captura del escalado a root). Los ficheros entregados no deben contener credenciales; si las contienen, se penalizará.
El plazo de entrega finaliza el miércoles 16 de diciembre de 2026 a las 23:59.
Los proyectos entregados fuera de plazo serán considerados inadecuados por el cliente y se penalizarán con un 10 % de la nota del proyecto por cada día de retraso, hasta agotar la puntuación.
El cliente no aceptará entregas por correo electrónico ni por mensajería o correo interno de la Enseñanza Virtual: la entrega solo es válida a través de la actividad preparada para ello.




Herramientas y recursos para el proyecto 
1. Virtualización (montaje del laboratorio)

VirtualBox — hipervisor gratuito, recomendado en equipos Intel/AMD · https://www.virtualbox.org
VMware Workstation — hipervisor alternativo para equipos Intel/AMD · https://www.vmware.com
UTM — virtualización para equipos Apple con chip Apple Silicon (M1/M2/…) · https://getutm.app
Vagrant — automatiza la creación de las máquinas virtuales (opcional) · https://www.vagrantup.com
2. Sistemas (máquina atacante y máquina objetivo)

Kali Linux — distribución de pentesting (máquina atacante); tiene versión nativa para Apple Silicon · https://www.kali.org
Parrot Security OS — alternativa a Kali como máquina atacante · https://www.parrotsec.org
VulnHub — máquinas objetivo intencionadamente vulnerables para descargar · https://www.vulnhub.com
Metasploitable — máquina objetivo vulnerable clásica (mantenida por Rapid7) · https://www.vulnhub.com
3. Herramientas de pentesting (por fase)

Nmap — reconocimiento: escaneo de puertos, servicios y versiones · https://nmap.org
OpenVAS / Greenbone — análisis automático de vulnerabilidades · https://www.openvas.org
Metasploit Framework — explotación y post-explotación (incluye Meterpreter) · https://www.metasploit.com
searchsploit / Exploit-DB — búsqueda de exploits conocidos (incluida en Kali) · https://www.exploit-db.com
John the Ripper — descifrado de contraseñas (hashes) · https://www.openwall.com/john/
Hydra — ataques de contraseñas contra servicios de red · https://github.com/vanhauser-thc/thc-hydra
Burp Suite — pruebas sobre aplicaciones web · https://portswigger.net/burp
OWASP ZAP — alternativa libre a Burp para web · https://www.zaproxy.org
4. Bases de datos de vulnerabilidades y marcos de referencia (webs)

CVE (programa oficial) — identificadores de vulnerabilidades · https://www.cve.org
NVD (NIST) — base de datos con detalle y puntuación de cada CVE · https://nvd.nist.gov
Exploit-DB — repositorio público de exploits y pruebas de concepto · https://www.exploit-db.com
CISA KEV — catálogo de vulnerabilidades que se están explotando activamente · https://www.cisa.gov/known-exploited-vulnerabilities-catalog
MITRE ATT&CK — tácticas, técnicas y procedimientos (TTPs) del adversario · https://attack.mitre.org
MITRE CWE — catálogo de tipos de debilidad (la "familia" de cada CVE) · https://cwe.mitre.org
CVSS (FIRST) — sistema de puntuación de gravedad de las vulnerabilidades · https://www.first.org/cvss/
NIST SP 800-115 — guía metodológica de pruebas de seguridad (la metodología del proyecto) · https://csrc.nist.gov/pubs/sp/800/115/final