# Docker-Coq and CI setup

The provided Docker-Coq images can be used to easily setup CI for
Coq-based projects. In particular, it is not needed anymore to
recompile Coq at each test-build, and it is possible to install
additional APT or OPAM packages using `sudo apt-get` or `opam`.

## Travis CI config

The following two repos contain some Travis CI configuration example:

1. <https://github.com/erikmd/docker-coq-travis-ci-demo-1>
2. <https://github.com/erikmd/docker-coq-travis-ci-demo-2>

The former repo uses the `docker run` and `docker exec` commands,
while the latter relies on `docker build` with a `Dockerfile`
committed among the sources.

For additional documentation on using Docker with Travis CI, see
e.g. [this page](https://docs.travis-ci.com/user/docker/).

## GitLab CI config

The following two repos contain some GitLab CI configuration example:

1. <https://gitlab.com/erikmd/docker-coq-gitlab-ci-demo-1>
2. <https://gitlab.com/erikmd/docker-coq-gitlab-ci-demo-2>

The former repo uses GitLab CI's native Docker support (but uses no
Docker CLI command) while the latter relies on `docker build` with a
`Dockerfile` committed among the sources.

For comprehensive documentation on GitLab CI, see the following pages:

* <https://docs.gitlab.com/ce/ci/>
* <https://docs.gitlab.com/ce/ci/yaml/>
* <https://docs.gitlab.com/ce/ci/docker/using_docker_build.html>
