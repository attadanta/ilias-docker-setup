FROM ubuntu:24.04 AS base_installation
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update

RUN mkdir /INSTALL
ADD INSTALL /INSTALL
ADD setup.sh /setup.sh

FROM base_installation AS os_builder
RUN bash /setup.sh /INSTALL "^1[0-9][0-9].*\.sh"

FROM os_builder AS checkout
RUN bash /setup.sh /INSTALL "^2[0-9][0-9].*\.sh"

FROM checkout AS ilias_setup
RUN bash /setup.sh /INSTALL "^3[0-9][0-9].*\.sh"

# Expose HTTP port
EXPOSE 80

# Start Apache in the foreground
# CMD ["/usr/sbin/apache2ctl", "-D", "FOREGROUND"]
