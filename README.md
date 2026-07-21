# The Constructible Universe in Lean 4

This repository formalizes Goedel's constructible universe `L` in Lean 4. Each hierarchy stage
`LStageZF alpha` is represented by an internal `ZFSet`, while the full universe `L` is represented
as a class of `ZFSet`s. The inherited membership structure on `L` is proved to model the canonical
first-order theory ZFC.

The formalization includes:

- an intrinsically scoped formula syntax and satisfaction semantics;
- internal Goedel coding, rudimentary operations, and `DefZF`;
- successor and limit stages of the constructible hierarchy;
- Separation, Replacement, Power Set, Infinity, and the remaining ZF axioms in `L`;
- coherent internal well-orders of the stages and the Axiom of Choice.

The main exported results are:

- `Constructible.LStageZF`
- `Constructible.DefZF`
- `Constructible.L`
- `Constructible.Model.lCarrier_models_ZF`
- `Constructible.Model.lCarrier_models_ZFC`

## Build

The project pins Lean `v4.33.0-rc1` and mathlib commit
`eba3d887fc52c98627f4b81507c0efc3096e91b9`.

```text
lake update
lake build --wfail
```

## Scope

The final model has carrier `Constructible.Model.LCarrier`, the subtype of `ZFSet` consisting of
constructible sets, with the inherited membership relation. The main theorem proves that this
structure satisfies the first-order theory defined as `FirstOrder.Language.Theory.ZFC`. It is not
a proof of `Con(ZFC)` inside ZFC.

The final ZF and ZFC model theorems use Lean's `propext`, `Classical.choice`, and `Quot.sound` in the
ambient metatheory. Lean kernel checking verifies the formal derivations, but this repository has
not undergone external peer review.

## Project Structure

- `ConstructibleUniverse/ModelTheory/SetTheory`: the first-order language and theories ZF and ZFC.
- `ConstructibleUniverse/SetTheory/ZFC/Constructible`: the hierarchy, internal definability
  machinery, model construction, and Choice proof.
- `ConstructibleUniverse.lean`: the standalone root module.

## AI Assistance

OpenAI Codex was used substantially during code generation, refactoring, debugging, verification,
documentation, and repository preparation. Zike Liu is the author responsible for the published
content. Kernel type checking does not replace independent review of the definitions or their
intended mathematical interpretation.

## License

Copyright (c) 2026 Zike Liu. Released under the Apache License 2.0. See `LICENSE`.
