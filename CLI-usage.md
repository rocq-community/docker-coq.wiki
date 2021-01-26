<!-- markdown-toc start - Don't edit this section. Run M-x markdown-toc-refresh-toc -->
**Table of Contents**

- [Installing Docker](#installing-docker)
    - [Under GNU/Linux (amd64)](#under-gnulinux-amd64)
    - [Under macOS](#under-macos)
    - [Under Windows](#under-windows)
    - [Convenience config for GNU/Linux and macOS](#convenience-config-for-gnulinux-and-macos)
- [Using the Docker-Coq images](#using-the-docker-coq-images)
    - [A useful one-liner](#a-useful-one-liner)
    - [Selecting the version of Coq and OCaml](#selecting-the-version-of-coq-and-ocaml)
    - [Other Docker commands](#other-docker-commands)
    - [Tip: building a project on the host with a dockerized Coq](#tip-building-a-project-on-the-host-with-a-dockerized-coq)

<!-- markdown-toc end -->
# [Installing Docker](https://docs.docker.com/get-docker/)

## Under GNU/Linux

To install **Docker CE**, you can follow the
[installation instructions from the official documentation](https://docs.docker.com/engine/install/).

## Under macOS

Follow one of the following approaches:

* <https://docs.docker.com/docker-for-mac/install/> (Docker + docker-compose for macOS)
* <https://docs.docker.com/docker-for-mac/docker-toolbox/> (alternative installation)

## Under Windows

Follow one of the following approaches:

* <https://docs.docker.com/docker-for-windows/install/> (Docker for Windows)  
  (*beware that this enables Hyper-V, which is incompatible with VirtualBox*)
* <https://docs.docker.com/toolbox/overview/> (Docker Toolbox for Windows)  
  (*legacy distribution using `docker-machine` and VirtualBox*)

## Convenience config for GNU/Linux and macOS

As the Docker daemon socket is owned by `root`, you will need to
prepend all `docker` CLI commands by `sudo`.
To do this automatically, a standard practice consists in adding the
following alias in your `~/.bashrc` file
(see e.g. [this thread](https://unix.stackexchange.com/q/622105/297058) for details):

```bash
__docker() {
    if [[ "${BASH_SOURCE[*]}" =~ "bash-completion" ]]; then
        docker "$@"
    else
        sudo docker "$@"
    fi
}
alias docker=__docker
```

**Warning:** to avoid this, some tutorials on the web suggest instead
to add your default Linux user to the `docker` group. *Don't do this*
on your personal workstation, because this would amount to provide the
default user with `root` permissions without `sudo`-like password
prompt protection.
[(cf. doc)](https://docs.docker.com/engine/security/security/#docker-daemon-attack-surface)

# Using the Docker-Coq images

The provided Docker images are useful for both:

1. Continous Integration for Coq-based projects (see the corresponding
   [CI setup](./CI-setup) page)
2. Manual experiments: using Docker to easily fetch a image and use a
   given version of Coq (a stable release or the latest `dev` version)

The sequel of this section elaborates on the 2nd item.

## A useful one-liner

A useful command to remember is the following one-liner:

    docker run --rm -it coqorg/coq:dev rlwrap coqtop

which has the following outcome:

- it pulls from the Docker Hub registry the `coqorg/coq:dev` image
  (only the first time, subsequent executions of the same command will
  reuse the locally-available image);
- it creates a container from the image specification;
- it runs the container, overriding the default start program with
  `rlwrap coqtop`, enabling interactive mode (`-i`) and allocating a
  pseudo-TTY (`-t`) for more convenience;
- the option `--rm` tells the Docker Engine that the container should
  be removed when the started process (here, `rlwrap`) terminates
  (namely in this case, if one types the `Ctrl+D` keystroke).

## Selecting the version of Coq and OCaml

First, check the list of supported versions in
[this table](https://github.com/coq-community/docker-coq/wiki#supported-tags).

Then, run the desired version of Coq by typing the following command:

    docker run -it coqorg/coq:$coq_version

(which is the same as `docker run -it coqorg/coq:$coq_version bash --login`).

This will run a container with an interactive Bash shell. Then type:

    opam switch

(which will show the list of installed OPAM switches in the container).

From now on, usual
[opam 2.0 commands](https://opam.ocaml.org/doc/Usage.html) apply.

For example, to use the `COMPILER_EDGE` switch, you may type:

* either `opam switch $COMPILER_EDGE ; eval $(opam env)` (global switch change),
* or `eval $(opam env --switch=$COMPILER_EDGE --set-switch)` (session-local switch change)

## Other Docker commands

Beyond `docker run`, the following commands can be very useful:

* `docker pull $image_name` to fetch an image  
  (this can be used to update a local image if it has been upgraded in
  the Docker registry)
* `docker images` to show the list of locally-available images;
* `docker ps` to show the list of running containers;
* `docker ps -a` to show the list of all containers;
* `docker stop $container_name` to stop a container;
* `docker start -ai $container_name` to start a stopped container and attach the terminal;
* `docker rm $container_name` to remove a container;
* `docker rmi $image_name` to remove a local image.

For more details, see the
[online doc](https://docs.docker.com/engine/reference/commandline/docker/).

## Tip: building a project on the host with a dockerized Coq

Docker allows one to bind-mount some directories or files from the
host in containers. This can be used to build a project on the host.
For example, assume that:

* the host machine contains a directory `/home/user/Proj` with
  some Coq theories and a `_CoqProject` file;
* the UID of the current `user` is 1000 (so there will be no permissions mismatch issue);

then we can build one such project with Coq 8.8 by typing:

    cd /home/user/Proj
    docker run --rm -it -v "$PWD:$PWD" -w "$PWD" coqorg/coq:8.8 \
	  bash --login -c "coq_makefile -f _CoqProject -o Makefile && make"

(using the [builtin Bash variable PWD](https://www.gnu.org/software/bash/manual/html_node/Bash-Variables.html#index-PWD)).