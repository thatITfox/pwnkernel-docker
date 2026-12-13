FROM ubuntu:22.04 

RUN apt-get update && \
    apt-get install -y --no-install-recommends git wget python3 python3-pip python3-dev && \
    apt-get install -y bc bison flex libelf-dev cpio build-essential libssl-dev qemu-system-x86 &&\
    apt-get install -y strace nano sudo gdb gdbserver file &&\
    rm -rf /var/lib/apt/lists/*


RUN groupadd -r ctf && useradd -r -g ctf -d /home/ctf -s /usr/sbin/nologin ctf && \
    mkdir -p /home/ctf


WORKDIR /home/ctf 

COPY . . 
