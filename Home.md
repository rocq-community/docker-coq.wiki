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

The Docker-Coq images are based on [Debian 10 Slim](https://hub.docker.com/_/debian) and contain 17 essential APT packages (specified in the [Dockerfile from the GitHub docker-base repository](https://github.com/coq-community/docker-base/blob/master/base/single/Dockerfile#L12-L31)).

All images have `coq` as default user with UID = GID = 1000, along with `sudo` permissions.  

Relying on the OCaml package manager [opam 2.0](https://opam.ocaml.org/doc/Manual.html), Coq is installed in *two* opam switches (resp. in a single opam switch for Coq ≤ 8.6).

A Docker image is provided for:
- the **development version** of Coq (automatically built after each push to coq@master) *via* `coqorg/coq:dev`,
- if applicable, the **alpha version** of Coq (nightly built from 00:00 UTC) *via* `coqorg/coq:…-alpha`,
- the **last patchlevel of each release** (since Coq 8.4.6) *via* `coqorg/coq:$VERSION`.

The **commit reference associated to `coqorg/coq:dev`** is given by a Docker label `org.label-schema.vcs-ref`, mentioned in the [Docker Hub tags explorer](https://hub.docker.com/r/coqorg/coq/tags), in the [MicroBadger website](https://microbadger.com/images/coqorg/coq:dev) and it is automatically extracted in this badge: [![dev commit](https://images.microbadger.com/badges/commit/coqorg/coq:dev.svg)](https://github.com/coq/coq/commits "Commit hash of the dev image")

By convention, the **`coqorg/coq:latest` image** (or more succinctly `coqorg/coq`) always refers to the **latest stable version** of Coq: [![latest image](https://images.microbadger.com/badges/version/coqorg/coq.svg)](https://hub.docker.com/r/coqorg/coq "coqorg/coq:latest")

For convenience, some synonymous image tags are also provided (e.g., `coqorg/coq:8.4` for `coqorg/coq:8.4.6`) as summarized in the table below.

## Supported tags

[![Docker Hub package][dockerhub-badge]][dockerhub-link]

[dockerhub-badge]: https://img.shields.io/badge/tags%20on-docker%20hub-blue.svg
[dockerhub-link]: https://hub.docker.com/r/coqorg/coq#supported-tags "Supported tags on Docker Hub"

Summary of the provided features:

* See the remarks above for details on the semantics of `coqorg/coq:dev` and `coqorg/coq:latest`.

Up to 7 December 2020 (before [PR #7](https://github.com/coq-community/docker-coq/pull/7) is merged):

* All images contain `opam-depext` and a pinned version of the opam packages `ocamlfind`, `dune`, `num`, and `coq`.
* Images for `coq ≥ 8.6` also contain the opam package `coq-bignums` (which was otherwise part of coq's stdlib for `8.4 ≤ coq ≤ 8.5`).
* Images for `coq ≥ 8.8` and `ocaml ≥ 4.07` also contain the opam package `coq-serapi`.
* Images for `8.4 ≤ coq ≤ 8.6` are only available with ocaml `4.02.3`.
* Images for `coq ≥ 8.7` are available with ocaml `4.05.0` (default switch) and `4.07.1+flambda` (`$COMPILER_EDGE` switch).
* Separate images for `coq ≥ 8.8` are also provided with ocaml `4.09.1+flambda` (they are single-switch images).

From 7 December 2020 (when [PR #7](https://github.com/coq-community/docker-coq/pull/7) will be deployed):

* All images contain `opam-depext` and a pinned version of the opam packages `ocamlfind`, `dune`, `num`, and `coq`.
* Images for `coq ≥ 8.6` also contain the opam package `coq-bignums` (which was otherwise part of coq's stdlib for `8.4 ≤ coq ≤ 8.5`).
* Images for `coq ≥ 8.8` and `ocaml ≥ 4.07` also contain the opam package `coq-serapi`.
* Images for `8.5 ≤ coq ≤ 8.12` also contain the opam package `coq-native` (see the [CEP 48](https://github.com/coq/ceps/blob/master/text/048-packaging-coq-native.md#readme) for details).
* For `coq ≥ 8.13`, dedicated images are distributed with the `coq-native` package (given the "item 2" of [CEP 48](https://github.com/coq/ceps/blob/master/text/048-packaging-coq-native.md#readme) only deals with Coq 8.13+).
* The naming convention for all images is: **`coqorg/coq:$COQ_VERSION-ocaml-$OCAML_VERSION`** where:
  * `$COQ_VERSION` is a two-places version number (e.g., `8.13`) or `dev`.
  * `$OCAML_VERSION` is among `4.02`, `4.05`, `4.07-flambda`, `4.08-flambda`, `4.09-flambda`, `4.10-flambda`, `4.11-flambda`,
  * depending on `$COQ_VERSION`, according to the correspondence below.
* If the suffix `-ocaml-$OCAML_VERSION` is omitted:
  * Before XX January 2021, the **"default tag"** will refer to a dual-switch image (with 4.05.0, 4.07.1+flambda).
  * From XX January 2021 (1 week after the planned Discourse announce), the **"default tag"** `coqorg/coq:$COQ_VERSION` will be a synonymous tag for `coqorg/coq:$COQ_VERSION-ocaml-4.07-flambda` (for Coq ≥ 8.7).
* The naming convention for `coq ≥ 8.13` images with `coq-native` is **`coqorg/coq:$COQ_VERSION-native-ocaml-4.07`** (with a regular 4.07.1 OCaml compiler).

```
* $COQ_VERSION: $OCAML_VERSION
* Coq dev: 4.05, 4.07-flambda, 4.11-flambda, 4.12-flambda
* Coq 8.13: 4.05, 4.07-flambda, 4.11-flambda, 4.12-flambda
* Coq 8.12: 4.05, 4.07-flambda, 4.10-flambda, 4.11-flambda
* Coq 8.11: 4.05, 4.07-flambda, 4.10-flambda, 4.11-flambda
* Coq 8.10: 4.05, 4.07-flambda, 4.08-flambda, 4.09-flambda
* Coq 8.9: 4.05, 4.07-flambda, 4.08-flambda, 4.09-flambda
* Coq 8.8: 4.05, 4.07-flambda, 4.08-flambda, 4.09-flambda
* Coq 8.7: 4.05, 4.07-flambda, 4.08-flambda, 4.09-flambda
* Coq 8.6: 4.02
* Coq 8.5: 4.02
* Coq 8.4: 4.02
```

The **policy for choosing these OCaml versions** (which has been discussed in [#12](https://github.com/coq-community/docker-coq/issues/12#issuecomment-707165691)) can be phrased as follows.

Each Coq version will be prebuilt with:

* OCaml 4.05.0 (which is to date, the **minimal version** supported by any Coq ≥ 8.10),
* OCaml 4.07.1+flambda, which has been widely tested (see e.g. [this post](https://coq.discourse.group/t/install-notes-on-ocaml-versions-and-coq-configuration/713)) and is compatible with each Coq since 8.7,
* **The last two compatible OCaml versions** (namely for Coq 8.12.1: OCaml 4.10.1+flambda and 4.11.1+flambda),

which allows us to limit the number of Docker-Coq image variants of a given Coq release to four different OCaml versions.

Docker-Coq thus tracks the last two compatible versions of OCaml for each Coq version, so the ante-penultimate compatible OCaml **won't be available anymore** if a new OCaml is released and compatible with this Coq version.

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