# Victima: adaptacion en contenedor de Metasploitable 2 (imagen de terceros, fijada por digest).
# Se anade una misconfiguracion SUID controlada para la fase de escalada de privilegios.
FROM tleemcjr/metasploitable2@sha256:e559450b37dccc1909eafa2df5b20bb052e1bd801246f4539a3ef183d5f7288a

# Misconfiguracion intencionada (CWE-250 / CWE-732): 'find' con propietario root y bit SUID.
# Permite escalar de 'daemon' a root:  find . -exec /bin/bash -p \; -quit
RUN chown root:root /usr/bin/find \
    && chmod 4755 /usr/bin/find \
    && printf 'PAI5 ST31 - prueba de acceso root\n' > /root/root-proof.txt \
    && chmod 600 /root/root-proof.txt
