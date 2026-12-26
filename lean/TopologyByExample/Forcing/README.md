# `TopologyByExample.Forcing`: Architecture Guide

This directory holds the ZFC forcing library used to prove consistency and independence results across `TopologyByExample`. Research plans, open questions, and model inventories live under [`notes/forcing/`](../../../notes/forcing/).

## Core Infrastructure

### `Forcing/Boolean/` — Boolean Algebras, Presentations, and Projections
Reusable Boolean-algebra and poset-level forcing theory (independent of specific models):
- **`RegularOpen.lean`, `Canonical.lean`, `Subalgebra.lean`, `Ideal.lean`**: regular-open completions, canonical Boolean algebras, subalgebras, and quotient ideals.
- **`Projection.lean`, `Retraction.lean`, `Mixing.lean`, `Dense.lean`, `DenseUnion.lean`**: complete embeddings, projections, mixing lemma, and dense-union chains.
- **`CCC.lean`, `ChainCondition.lean`, `Cardinals.lean`, `Positive.lean`, `Values.lean`, `Equality.lean`**: chain conditions, cardinal preservation, Boolean truth values, and forcing equality.
- **`Trace.lean`, `Extension.lean`, `History.lean`, `Recipe.lean`, `ByRecipe.lean`, `Replay.lean`**: ground-model read relations (`ForcingPoset.exists_readRelation`), forcing extensions, and recipe-driven presentations.
- **`IdealTukey.lean`, `Tukey.lean`, `Matrix.lean`, `Small.lean`, `Steps.lean`, `Strict.lean`, `Builds.lean`, `Change.lean`, `Internal.lean`, `Poset.lean`, `Presentation.lean`**: Tukey reductions, small presentations, and step builders.
- **Promoted subpackages** (formerly under `Wip/Boolean*`): `Algebra/`, `Embedding/`, `Factorization/`, `Quotient/`, `ChangeGround/`, `Label/`, `Total/`, `Tower/`, `Marked/`, `Joint/`, and `Lottery/` — Boolean-algebra completions, complete embeddings, factorizations, quotients, ground changes, labelled presentations, total/tower/marked/joint forcing machinery, and lottery packing (`Lottery.pack_recipes`).

### `Forcing/Iteration/` — Generic Iteration Machinery
- **`FiniteSupport.lean`, `CountableSupport.lean`, `Support.lean`, `Splice.lean`**: finite- and countable-support iterations, domain/support bounds, and splicing.
- **`Capture.lean`, `CaptureFamilies.lean`, `DenseUnion` integration**: `StageCapture.capture` and `capture_partial` for reading small subsets (without bounding the ambient set) from an earlier stage.
- **`Maximum.lean`**: the maximum principle and mixing-based name construction.
- **`CH.lean`, `CHIso.lean`, `CHRows.lean`, `Continuum.lean`, `PowerBounds.lean`, `SmallFamilies.lean`, `ValuationGraph.lean`**: CH/continuum bookkeeping, power bounds, and valuation graphs.
- **`Mix*.lean`, `Succ*.lean`**: mixing conditions/functions/names/pools and successor-stage combinatorics.

- **`Elementary/`** (`Size`, `Model`, `Bridge`, `BridgeForces`, `Generic`, `GenericLift`, `TwoStep`, `TwoStepCoupling`, `SkolemHull`, `Skolem`, `CardHelpers`, `PaneBridge`, `Reflect`, `VStageReflect`): native elementary submodels (`ElemModel`, `CountableElemModel`, `Pane`), `ElemBridge`, `IsElemGeneric`, `K[G] ∩ V = K`, `ElemBridge.lift`, `TwoStep.split` / `quotientStage` coupling, Boolean absoluteness, long-limit Skolem closure, `PaneBridge`/`formula`, and Montague–Lévy reflection (zero `Tools/` or `Capture*` imports).
- **`Reading/`** (`BorelCode`, `BorelOps`, `BorelOpsMore`, `BorelNames`, `BorelSize`, `NameReading`, `DirectSystem`, `DirectLimit`, `ProdCCC`, `Bookkeeping`): deterministic Borel codes, ccc name reading on `ForcingPoset.exists_readRelation`, direct limits on `CompleteEmbedding`, product-ccc dichotomy, and wide catalog/calendar bookkeeping (replacing `Forcing/Tools/`).

### `Forcing/FormulaMeta/` — Automated Definability & Reflection Tactics
Genuine Lean 4 `MetaM` tactics (namespace `TopologyByExample.Forcing.FormulaMeta`) eliminating manual De Bruijn index bookkeeping:
- **`Attr.lean`**: persistent `@[zf_formula]` and `@[zf_term]` environment extensions (Lean 4.28 module-system safe).
- **`Combinators.lean` & `Lib.lean`**: bridges between `PureDelta0`, `PureFormula`, `TreePoset.Uniform`, and `DefinablePred`, plus higher-arity `app₄..app₆` and standard tagged lemmas.
- **`Tactic.lean`**: `pure_delta0`, `pure_formula`, `uform_auto`, and `zf_sentence`.
- **`HTheta.lean` & `ElemTactic.lean`**: `H(θ)` predicates and `zfdef_auto`, `elem_sep_mem`, `elem_witness`, and `elem_unique_mem` built natively on `Forcing/Boolean/Elementary/`.
- **`Tests.lean` & `ElemTests.lean`**: cross-module regression tests.

## Specialized Model Families

### `Forcing/Capture/` — Guided Countable Support Iterations
Models with an uncountable strong measure zero set and cov(ℳ) = ℵ₁ < 𝔟. A guide at each coordinate names a set of conditions from which the next one is chosen. **Start from the comment in [`Capture.lean`](Capture.lean)**: it says how to build a new model, what to prove about a new order (`CaptureWide.Guides`), and which theorems then give the final universe.
- **`Frame/`**: the protected set of reals, configurations of its points, Borel tests on them, names for tests, and the preparation.
- **`Iteration/`**: guided iterations, quotients and projections.
- **`Localize/`**: short lists of values for new bounded sequences.
- **`Steps/`**: fans of filters, positive cones and trees. `Steps/Wide/` has the choice between them at a coordinate and most of the main interface.
- **`Signs/`**: polynomials in signs, labels of names, and the preservation of a small splitting family.
- **`Mixed/`**: the second iteration, which adds antichains to all trees at once and leaves 2^ℵ₁ large.
- **`Models/`**: the resulting universes. [`lean.md`](../../../notes/forcing/eight-models/lean.md) lists the theorems and matches the written arguments with modules.

Namespaces keep the names they had before these modules shared a directory, such as `CaptureWide` and `CaptureSmall`.

### `Forcing/Universe/` — Universe Property Profiles & Row Assembly
Formal definitions of the universe properties tracked by the project (`ExistsQSetIn`, `BorelIn`, cardinal-characteristic equalities), implication rules, and profile realization theorems.

### `Forcing/Cichon/` — Cichoń Diagram & Boolean Cardinal-Characteristic Infrastructure
Promoted from `Wip/Boolean*`:
- `Alephs/`, `Ambient/`, `Bookkeeping/`, `Category/`, `Diagram/` (from `BooleanCichon`), `Collapse/`, `Easton/`, `Families/`, `InternalCategory/`, `InternalNull/`, `Iterands/`, `Localization/`, `Maximum/`, `MeagreOrder/`, `Preparation/`, `Reflection/`, `Reflector/`, `Renumber/`, `Return/`, `Shift/`, `SmallChange/`, `Submodel/`, `System/`, `Thinning/`, and `Windows/`.

### `Forcing/UniverseSpectrum/` — Closed Formulas, Snapshots, and Lottery Spectra
Promoted from `Wip/Boolean*`:
- `BorelSentence/` — closed formula for Borel's conjecture.
- `TreeSentences/` — closed formulas for Souslin trees and tree-level questions.
- `Spectrum/` — closed sentences for full thirteen-property universe profiles, Boolean truth values, homogeneity obstructions, and `Spectrum` / `snapshot_spectrum` / `snapshot97_spectrum` / `snapshot99_spectrum`.
- `Rows/` — uniform forcing recipes over a common ground (`Table`, `Snapshot`, `Snapshot97`, `Snapshot99`, `Capture`, and coding/alternating/preserving row families).
- `Signed/` — signed joint requests and `Packed` (`packed_spectrum_97_19`, `packed_spectrum_99_19`).

## Notes & Further Reading

- [`notes/forcing/design.md`](../../../notes/forcing/design.md) — overall forcing library design.
- [`notes/forcing/set-theory-by-example.md`](../../../notes/forcing/set-theory-by-example.md) — set-theory goals and axioms.
- [`notes/forcing/universe-combinations.md`](../../../notes/forcing/universe-combinations.md) — universe property combinations and status.
- [`notes/forcing/universe-properties.md`](../../../notes/forcing/universe-properties.md) — catalogue of tracked universe properties.
- [`notes/forcing/universe-implications.md`](../../../notes/forcing/universe-implications.md) — implication theorems between universe properties.
- [`notes/forcing/discovery-engine.md`](../../../notes/forcing/discovery-engine.md) — automated row/combination discovery.
