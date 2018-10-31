# Docker-Coq and CLI usage

## Installing Docker

### Under GNU/Linux (amd64)

To install **Docker CE**, you can follow the
[installation instructions from the official documentation](https://docs.docker.com/install/#supported-platforms)
or (for Debian stable or Ubuntu ≥ 16.04) directly execute this script:
[bin/install-docker.sh](./bin/install-docker.sh)

### Under macOS

Follow one of the following approaches:

* <https://docs.docker.com/docker-for-mac/install/> (Docker + docker-compose for macOS)
* <https://docs.docker.com/docker-for-mac/docker-toolbox/> (alternative installation)

### Under Windows

Follow one of the following approaches:

* <https://docs.docker.com/docker-for-windows/install/> (Docker for Windows)  
  (*beware that this enable Hyper-V, which is incompatible with VirtualBox*)
* <https://docs.docker.com/toolbox/overview/> (Docker Toolbox for Windows)  
  (*legacy distribution using `docker-machine` and VirtualBox*)

### Convenience config for GNU/Linux and macOS

As the Docker daemon socket is owned by `root`, you will need to
prepend all `docker` CLI commands by `sudo`.
To do this automatically, a standard practice consists in adding the
following alias in your `~/.bashrc` file:

    alias docker='sudo docker'

**Warning:** to avoid this, some tutorials on the web suggest instead
to add your default Linux user to the `docker` group. *Don't do this*
on your personal workstation, because this would amount to provide the
default user with `root` permissions without `sudo`-like password
prompt protection.
[(cf. doc)](https://docs.docker.com/engine/security/security/#docker-daemon-attack-surface)
