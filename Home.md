# Docker-Coq images

This [GitHub repository](https://github.com/coq-community/docker-coq)
contains definitions of [Docker](https://www.docker.com/) images of
the [Coq](https://github.com/coq/coq) proof assistant. These images
are automatically
[built by GitLab CI](https://gitlab.com/coq-community/docker-coq)
and stored in the
[Docker Hub coqorg/coq repository](https://hub.docker.com/r/coqorg/coq).

The content of these images is summarized below. Details regarding the
use of these images are provided in the [CI setup](./CI-setup) and
[CLI usage](./CLI-usage) pages.

The Docker-Coq images are based on [Debian 11 Slim](https://hub.docker.com/_/debian) and contain 17 essential APT packages (specified in the [Dockerfile from the GitHub docker-base repository](https://github.com/coq-community/docker-base/blob/master/base/single/Dockerfile#L12-L31)).

All images have `coq` as default user with UID = GID = 1000, along with `sudo` permissions.  

Relying on the OCaml package manager [opam 2.0](https://opam.ocaml.org/doc/Manual.html), Coq is installed in a single opam switch.

A Docker image is provided for:
- the **development version** of Coq (automatically built after each push to coq@master) *via* `rocq/rocq-prover:dev`,
- if applicable, the **alpha version** of Coq (nightly built from 00:00 UTC) *via* `coqorg/coq:…-alpha`,
- the **last patchlevel of each release** (since Coq 8.4.6) *via* `coqorg/coq:$VERSION`.

The **commit reference associated to `coqorg/coq:dev`** is given by a Docker label `org.label-schema.vcs-ref`, mentioned in the [Docker Hub tags explorer](https://hub.docker.com/r/coqorg/coq/tags).

By convention, the **`coqorg/coq:latest` image** (or more succinctly `coqorg/coq`) always refers to the **latest stable version** of Coq: 
[![coq latest image](https://img.shields.io/docker/v/coqorg/coq/latest)](https://hub.docker.com/r/coqorg/coq "coqorg/coq:latest")

For convenience, some synonymous image tags are also provided (e.g., `coqorg/coq:8.4` for `coqorg/coq:8.4.6`) as summarized in the table below.

## Supported tags

[![Docker Hub package][dockerhub-badge]][dockerhub-link]

[dockerhub-badge]: https://img.shields.io/badge/tags%20on-docker%20hub-blue.svg
[dockerhub-link]: https://hub.docker.com/r/coqorg/coq#supported-tags "Supported tags on Docker Hub"

## How to inspect a tag

One can always inspect the contents of a Docker image remotely (without running `docker pull $IMAGE_TAG; docker inspect $IMAGE_TAG`).

It suffices to use the following service: **`https://explore.ggcr.dev/?image=$IMAGE_TAG`**

e.g., https://explore.ggcr.dev/?image=coqorg/coq:dev

Then, click on the first link in `config.digest`.

```
For example, on 2023-09-06 at 14:40 UTC+2, the link at stake is

https://explore.ggcr.dev/?blob=coqorg/coq@sha256:0742feff0a3070e85cf959928f243299dba037e5b17e023de15f7d2288be03ce&mt=application%2Fvnd.docker.container.image.v1%2Bjson&size=11441&manifest=coqorg/coq:dev@sha256:9851c78167e328012f84e28a8f8a35f5902a8b0e957040babdf9575581267595

and it shows the following JSON:
```

```json
{
  "config": {
    "ArgsEscaped": true,
    "Cmd": [
      "/bin/bash",
      "--login"
    ],
    "Entrypoint": [
      "opam",
      "exec",
      "--"
    ],
    "Env": [
      "PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
      "OPAM_VERSION=2.1.3",
      "NJOBS=2",
      "OPAMPRECISETRACKING=1",
      "COMPILER=4.13.1+flambda",
      "OCAMLFIND_VERSION=1.9.6",
      "DUNE_VERSION=3.9.1",
      "ZARITH_VERSION=1.12",
      "COQ_EXTRA_OPAM=coq-bignums",
      "COQ_VERSION=dev"
    ],
    "Labels": {
      "maintainer": "erik@martin-dorel.org",
      "org.label-schema.build-date": "2023-09-06T11:04:14Z",
      "org.label-schema.description": "Coq is a formal proof management system. It provides a formal language to write mathematical definitions, executable algorithms and theorems together with an environment for semi-interactive development of machine-checked proofs.",
      "org.label-schema.name": "The Coq Proof Assistant",
      "org.label-schema.schema-version": "1.0",
      "org.label-schema.url": "https://coq.inria.fr/",
      "org.label-schema.vcs-ref": "afaecfd",
      "org.label-schema.vcs-url": "https://github.com/coq/coq",
      "org.label-schema.vendor": "The Coq Development Team",
      "org.label-schema.version": "dev"
    },
    "OnBuild": null,
    "Shell": [
      "/bin/bash",
      "--login",
      "-o",
      "pipefail",
      "-c"
    ],
    "User": "coq",
    "WorkingDir": "/home/coq"
  },
  "…": "…"
}
```
which notably includes the SHA1 of the underlying coq.master commit: `afaecfd`.

## High-level summary of the Docker-Coq images

* See the remarks above for details on the semantics of `coqorg/coq:dev` and `coqorg/coq:latest`.
* All images contain `opam-depext` and a pinned version of the opam packages `ocamlfind`, `dune`, `zarith`, `num`, and `coq`.
* Images for `coq ≥ 8.6` contain the opam package `coq-bignums` (which was part of coq's stdlib for `8.4 ≤ coq ≤ 8.5`).
* Images for `8.8 ≤ coq < dev` and `ocaml ≥ 4.07` contain the opam package `coq-serapi` (useful for [Alectryon](https://github.com/cpitclaudel/alectryon#readme)).
* The naming convention for all images is: **`coqorg/coq:$COQ_VERSION-ocaml-$OCAML_VERSION`** where:
  * `$COQ_VERSION` is a two-place version number (e.g., `8.15`), `latest`, or `dev`.
  * `$OCAML_VERSION` correspond to the **`"base"`** image, tagged `coqorg/base:$OCAML_VERSION`.
  * The possible values of `$OCAML_VERSION` depend on `$COQ_VERSION`, according to the [correspondence](#ocaml-versions-policy) below.
* If the suffix `-ocaml-$OCAML_VERSION` is omitted:
  * The image **`coqorg/coq:$COQ_VERSION`** contains the **`"default"`** ocaml version, mentioned [below](#ocaml-versions-policy) as well.

### `coq-native` tags

* Images for `8.5 ≤ coq ≤ 8.12` also contain the opam package `coq-native` (see the [CEP 48](https://github.com/coq/ceps/blob/master/text/048-packaging-coq-native.md#readme) for details).
* For `coq ≥ 8.13`, dedicated images are distributed with the `coq-native` package (given **`"item 2"`** of [CEP 48](https://github.com/coq/ceps/blob/master/text/048-packaging-coq-native.md#readme) only deals with `Coq ≥ 8.13`).
* The naming convention for `coq ≥ 8.13` images with `coq-native` is **`coqorg/coq:$COQ_VERSION-native`** where:
  * `$COQ_VERSION` is a two-place version number (e.g., `8.13`), `latest`, or `dev`.
  * This image contains the **`"default"`** ocaml version (*without flambda*).

For example:

```yaml
# coqorg/coq:dev-native
# coqorg/coq:latest-native
# coqorg/coq:8.13-native
```

## OCaml-versions policy

The **policy for choosing the available OCaml versions** can be phrased as follows.

Each Coq version will be prebuilt with four different OCaml versions:

* OCaml 4.09.1 (the **minimal version** for `Coq ≥ 8.16`)  
  | OCaml 4.05.0 (the **minimal version** for `8.10 ≤ Coq ≤ 8.15`),
* OCaml 4.13.1+flambda (the **`"default"`** version for `Coq ≥ 8.16`)  
  | OCaml 4.07.1+flambda (the **`"default"`** version for `8.7 ≤ Coq ≤ 8.15`),
* **The last two compatible versions** (e.g., for Coq `8.15.2`: OCaml 4.14.0+flambda & 4.13.1+flambda)

> **NOTE:**  
> Docker-Coq thus tracks the last two compatible versions of OCaml for each Coq version, so if a new OCaml is released and compatible with this Coq version, the ante-penultimate compatible OCaml **won't be available anymore**.

This results in the following correspondence, which has been [automatically generated](https://github.com/coq-community/docker-coq/blob/master/admin.sh):

```yaml
* Coq dev: 
      # coqorg/coq:dev
      default: ['4.13.1-flambda']
      # coqorg/coq:dev-ocaml-4.14-flambda etc.
      base: ['4.14.2-flambda', '4.13.1-flambda', '4.12.1-flambda', '4.09.1-flambda']
* Coq 8.20.1: 
      default: ['4.13.1-flambda']
      base: ['4.14.2-flambda', '4.13.1-flambda', '4.12.1-flambda', '4.09.1-flambda']
* Coq 8.19.2: 
      default: ['4.13.1-flambda']
      base: ['4.14.2-flambda', '4.13.1-flambda', '4.12.1-flambda', '4.09.1-flambda']
* Coq 8.18.0: 
      default: ['4.13.1-flambda']
      base: ['4.14.2-flambda', '4.13.1-flambda', '4.12.1-flambda', '4.09.1-flambda']
* Coq 8.17.1: 
      default: ['4.13.1-flambda']
      base: ['4.14.2-flambda', '4.13.1-flambda', '4.12.1-flambda', '4.09.1-flambda']
* Coq 8.16.1: 
      default: ['4.13.1-flambda']
      base: ['4.14.2-flambda', '4.13.1-flambda', '4.12.1-flambda', '4.09.1-flambda']
 * Coq 8.15.2: 
      default: ['4.07.1-flambda']
      base: ['4.14.2-flambda', '4.13.1-flambda', '4.07.1-flambda', '4.05.0']
 * Coq 8.14.1: 
      default: ['4.07.1-flambda']
      base: ['4.14.2-flambda', '4.13.1-flambda', '4.07.1-flambda', '4.05.0']
 * Coq 8.13.2: 
      default: ['4.07.1-flambda']
      base: ['4.14.2-flambda', '4.13.1-flambda', '4.07.1-flambda', '4.05.0']
 * Coq 8.12.2: 
      default: ['4.07.1-flambda']
      base: ['4.11.2-flambda', '4.10.2-flambda', '4.07.1-flambda', '4.05.0']
 * Coq 8.11.2: 
      default: ['4.07.1-flambda']
      base: ['4.11.2-flambda', '4.10.2-flambda', '4.07.1-flambda', '4.05.0']
 * Coq 8.10.2: 
      default: ['4.07.1-flambda']
      base: ['4.09.1-flambda', '4.08.1-flambda', '4.07.1-flambda', '4.05.0']
 * Coq 8.9.1: 
      default: ['4.07.1-flambda']
      base: ['4.09.1-flambda', '4.08.1-flambda', '4.07.1-flambda', '4.05.0']
 * Coq 8.8.2: 
      default: ['4.07.1-flambda']
      base: ['4.09.1-flambda', '4.08.1-flambda', '4.07.1-flambda', '4.05.0']
 * Coq 8.7.2: 
      default: ['4.07.1-flambda']
      base: ['4.09.1-flambda', '4.08.1-flambda', '4.07.1-flambda', '4.05.0']
 * Coq 8.6.1: 
      default: ['4.02.3']
      base: ['4.02.3']
 * Coq 8.5.3: 
      default: ['4.02.3']
      base: ['4.02.3']
 * Coq 8.4.6: 
      default: ['4.02.3']
      base: ['4.02.3']
```

Some hyperlinks of related discussions:

<!-- TODO: Dates -->

* https://coq.discourse.group/t/ann-docker-coq-bump-to-debian-11-docker-coq-action-remove-ocaml-version-minimal/1702
* https://github.com/coq-community/docker-coq/issues/12#issuecomment-707165691
* https://coq.zulipchat.com/#narrow/stream/237656-Coq-devs-.26-plugin-devs/topic/.3E.3D.204.2E09.20and.20opam/near/281145755 (needs authentication)
* https://coq.discourse.group/t/install-notes-on-ocaml-versions-and-coq-configuration/713

You can [browse the corresponding images on Docker Hub](https://hub.docker.com/r/coqorg/coq/tags) to see their labels, or click on the badge below and follow the "Supported tags and respective `Dockerfile` links" to obtain the source Dockerfiles.

[![Docker Hub package][dockerhub-badge]][dockerhub-link]

<!--
| coq tags | default switch | 2ary switch | opam packages |
| -------- | -------------- | ----------- | ------------- |
| dev | 4.05.0 | 4.07.1+flambda | opam-depext, coq, coq-bignums |
| 8.12 = 8.12-beta1 | 4.05.0 | 4.07.1+flambda | opam-depext, coq, coq-bignums |
| latest = 8.11 = 8.11.2 | 4.05.0 | 4.07.1+flambda | opam-depext, coq, coq-bignums |
| 8.10 = 8.10.2 | 4.05.0 | 4.07.1+flambda | opam-depext, coq, coq-bignums |
| 8.9 = 8.9.1 | 4.05.0 | 4.07.1+flambda | opam-depext, coq, coq-bignums |
| 8.8 = 8.8.2 | 4.05.0 | 4.07.1+flambda | opam-depext, coq, coq-bignums |
| 8.7 = 8.7.2 | 4.05.0 | 4.07.1+flambda | opam-depext, coq, coq-bignums |
| 8.6 = 8.6.1 | 4.02.3 | | opam-depext, coq, coq-bignums |
| 8.5 = 8.5.3 | 4.02.3 | | opam-depext, coq |
| 8.4 = 8.4.6 | 4.02.3 | | opam-depext, coq |
-->

<!-- 8.12 = 8.12-alpha **(\*)** : **(\*) Remark:** `coqorg/coq:8.12` currently points to a Docker image for `coq.8.12+alpha`, nightly rebuilt from the [`v8.12`](https://github.com/coq/coq/tree/v8.12) branch of Coq. -->

<!-- OLD TEXT: [using Dune](https://github.com/coq/coq/blob/v8.11/coq.opam#L23), so this pre-release image could behave differently w.r.t. other stable Docker images (in particular, lack of support for `native_compute`). -->

<!-- OLD TEXT: **Note:** The switches identifiers are available as *environment variables* in the images, see the related [CI setup / Remarks](https://github.com/coq-community/docker-coq/wiki/CI-setup#remarks) section.  
In particular, if you use a Coq ≥ 8.7 image and wish to always test your project with the (more recent) secondary switch, you may want to run `opam switch \$COMPILER_EDGE; eval \$(opam env)` in your CI script, rather than hard-coding the switch identifier `4.07.1+flambda` (see also [that line in the Travis CI template](https://github.com/erikmd/docker-coq-travis-ci-demo-1/blob/9bbbe7f8801aa349d58de4842b0651906108ac69/.travis.yml#L34)). -->