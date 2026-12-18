# etna-rocq-bst-proplang

BSTProplang workload for [Etna](https://github.com/alpaylan/etna-cli) (Rocq/Coq).

Uses the [PropLang](https://github.com/alpaylan/etna-rocq-lib) runner
framework, vendored here as a git submodule at `./Lib/`. The
`setup_steps` in `steps.json` runs `./Lib/build -i` first so
`coqc` can resolve `From PropLang Require Import PropLang.` in the
workload's runners.

## Usage

```
etna experiment create my-exp
etna workload add https://github.com/alpaylan/etna-rocq-bst-proplang
```

## Counterexamples and seeds

A `solve` run that finds a bug reports its `counterexample` as one case, in
the format of the `witnesses` in `etna.toml`: the property's arguments in a
list, `((T (E) 2 1 (E)) 0 2 0)`, or the argument itself for a property with a
single one (`Runners/CaseReport.v` builds it from PropLang's `(name, value)`
list). The `test` capability (`Replay.native <inputs-file> <property>`, built
from `Runners/Replay.v`) reads cases in that format, `E` or `(E)` for the empty
tree, and runs the property over them. Keys and values are `nat`, so a case
with a negative number can't be read (some `witnesses` in `etna.toml` have
them). `Replay` runs the properties of `Src/Spec.v`; the strategies in
`Strategies/` inline the same properties in PropLang.

`--seed N` after the property name seeds QuickChick's random state, so the
same seed reproduces the same trial. It works for the three generator
strategies and for the two fuzzers.
