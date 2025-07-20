FROM ubuntu:24.04
#ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update

RUN mkdir /INSTALL
ADD INSTALL /INSTALL
ADD setup.sh /setup.sh

RUN bash /setup.sh

# Expose HTTP port
EXPOSE 80

# Start Apache in the foreground
# CMD ["/usr/sbin/apache2ctl", "-D", "FOREGROUND"]
