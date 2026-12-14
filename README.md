# All Computation is Reduction #

This is a simple project to demonstrate reduction primitives within
computation.  First, we start with a simple couple of mapping functions to show
that filter and map can be expressed as reductions.  Next, we'll build up to
examples of interpretation that uses only reduction to produce results.

## Setup and Build Instructions ##

> The following commands and examples are testing using GNU/Linux.  Adjust as
> necessary for your OS and shell choices.

Create a switch for the project

```bash
opam switch create {your-path-to-project} 5.4.1
```

Follow the instructions for adding the current switch to your environment.
E.g., `eval ${opam env}`.  Alternatively, consider setting up the `direnv` tool
which allows you to write a `.envrc` file such as:

```bash
dotenv_if_exists
layout opam --switch {your-path-to-project} --set-switch
```

Next, change into the `reduc` project folder and run setup and build commands:

```bash
pushd reduc
opam install --deps-only --with-test .
dune build
dune test
```

From here, the project should build and run its tests (which as of this writing
all pass!).

## License ##

This code is released, AS-IS and WITHOUT WARRANTY, as free and open source
software in the expressed hopes that it is useful, under the terms and
conditions of the [GNU General Public License (version 3)][gpl-3].

[gpl-3]: https://www.gnu.org/licenses/gpl-3.0
