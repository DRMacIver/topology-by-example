# `TopologyByExample.Forcing`: Architecture Guide

This directory holds the ZFC forcing library used to prove consistency and independence results across `TopologyByExample`. Research plans, open questions, and model inventories live under [`notes/forcing/`](../../../../notes/forcing/).

## Core Infrastructure

### `Forcing/Boolean/` — Boolean Algebras, Presentations, and Projections
Reusable Boolean-algebra and poset-level forcing theory (independent of specific models):
- **`RegularOpen.lean`, `Canonical.lean`, `Subalgebra.lean`, `Ideal.lean`**: regular-open completions, canonical Boolean algebras, subalgebras, and quotient ideals.
- **`Projection.lean`, `Retraction.lean`, `Mixing.lean`, `Dense.lean`, `DenseUnion.lean`**: complete embeddings, projections, mixing lemma, and dense-union chains.
- **`CCC.lean`, `ChainCondition.lean`, `Cardinals.lean`, `Positive.lean`, `Values.lean`, `Equality.lean`**: chain conditions, cardinal preservation, Boolean truth values, and forcing equality.
- **`Trace.lean`, `Extension.lean`, `History.lean`, `Recipe.lean`, `ByRecipe.lean`, `Replay.lean`**: ground-model read relations (`ForcingPoset.exists_readRelation`), forcing extensions, and recipe-driven presentations.
- **`IdealTukey.lean`, `Tukey.lean`, `Matrix.lean`, `Small.lean`, `Steps.lean`, `Strict.lean`, `Builds.lean`, `Change.lean`, `Internal.lean`, `Poset.lean`, `Presentation.lean`**: Tukey reductions, small presentations, and step builders.

### `Forcing/Iteration/` — Generic Iteration Machinery
- **`FiniteSupport.lean`, `CountableSupport.lean`, `Support.lean`, `Splice.lean`**: finite- and countable-support iterations, domain/support bounds, and splicing.
- **`Capture.lean`, `CaptureFamilies.lean`, `DenseUnion` integration**: `StageCapture.capture` and `capture_partial` for reading small subsets (without bounding the ambient set) from an earlier stage.
- **`Maximum.lean`**: the maximum principle and mixing-based name construction.
- **`CH.lean`, `CHIso.lean`, `CHRows.lean`, `Continuum.lean`, `PowerBounds.lean`, `SmallFamilies.lean`, `ValuationGraph.lean`**: CH/continuum bookkeeping, power bounds, and valuation graphs.
- **`Mix*.lean`, `Succ*.lean`**: mixing conditions/functions/names/pools and successor-stage combinatorics.

### `Forcing/Tools/` — Tier-1 General Forcing Toolkit
Zero `Capture*` and zero `Wip*` imports; reusable across all forcing constructions (namespace `TopologyByExample.Forcing.Tools`):
- **`RoNorm.lean`**: regular-open completions (`roPoset`), top normalization (`normPoset` with `one = ∅`), order isomorphisms (`ForcingOrderIso`), projections (`HasProjection`), and un-RO name translation (`unroName`).
- **`ElemGeneric.lean`**: genericity relative to countable elementary submodels `N ≺ H(θ)^M` (`IsElemGeneric`), ccc maximal-antichain criteria, and two-step `N`-genericity coupling.
- **`BoundedForcing.lean`**: `Δ₀` bounded forcing syntax (`D0F`), `M`-independent `D0F.Forces`, truth lemma, and `H(θ)^M` reflection without requiring `𝒫(P) ∈ H(θ)^M`.
- **`HThetaFormula.lean`**: compositional `HThetaFormula` / `HThetaTerm` calculus and `N ≺ H(θ)^M` reflection theorems (`elem_witness_of_HTheta`, `elem_sep_mem_of_HTheta`, `elem_unique_mem_of_HTheta`).
- **`DirectLimits.lean`**: internal directed systems (`DirectSystem`) over an ordinal `δ`, stage embeddings, `ccc_of_omega2`, `subset_at_stage`, `omega_fun_at_stage`, `localizes_of_omega2`, `sections_of_omega2`, `appears_family_omega2`, `not_bounding_omega2`, `not_splitting_omega2`, and `qset_omega2`.
- **`BorelCodes.lean`**: deterministic Borel code algebra (`codeLabel`, `codeBase`, `IsDetCode`, `IsCodeEval`, `HasEval`, `evalCodeOn`), Boolean and substitution operations, upward absoluteness (`hasEval_lift`), `niceCodeNames` (`niceCodeNames_size`, `niceCodeNames_represents`), and `borel_size_aleph1`.
- **`WideBookkeeping.lean`**: product-ccc dichotomy (`b3ProdPoset_ccc_of_all_generic`, `exists_cond_forcing_not_ccc`, `exists_cond_forcing_not_ccc_of_prod`) and `ω₂` wide catalog / cofinal calendar bookkeeping (`wideCatalog`, `wideDecoded`, `wide_catalog_read`, `repetitions`, `WideCalendar`, `wide_calendar`).

### `Forcing/FormulaMeta/` — Automated Definability & Reflection Tactics
Genuine Lean 4 `MetaM` tactics (namespace `TopologyByExample.Forcing.FormulaMeta`) eliminating manual De Bruijn index bookkeeping:
- **`Attr.lean`**: persistent `@[zf_formula]` and `@[zf_term]` environment extensions (Lean 4.28 module-system safe).
- **`Combinators.lean` & `Lib.lean`**: bridges between `PureDelta0`, `PureFormula`, `TreePoset.Uniform`, and `DefinablePred`, plus higher-arity `app₄..app₆` and standard tagged lemmas.
- **`Tactic.lean`**: `pure_delta0`, `pure_formula`, `uform_auto`, and `zf_sentence`.
- **`HTheta.lean` & `ElemTactic.lean`**: `H(θ)` predicates and `d0f_auto`, `zfdef_auto`, `htheta_auto`, `elem_sep_mem`, `elem_witness`.
- **`Tests.lean` & `ElemTests.lean`**: cross-module regression tests.

## Specialized Model Families

### `Forcing/Capture*` — Prediction/Capture Iterations & Models
Large family of modules proving consistency of combinations involving Borel's conjecture, Q-sets, Souslin trees, bounding/splitting numbers, and meagre covering (`Capture`, `CaptureBorelStep`, `CaptureIteration`, `CapturePatterns`, `CaptureSchedule`, `CaptureSymmetry`, `CaptureTheta`, `CaptureTraces`, `CaptureVertices`, `CaptureWide`, `CaptureWideModels`, etc.).

### `Forcing/Universe/` — Universe Property Profiles & Row Assembly
Formal definitions of the universe properties tracked by the project (`ExistsQSetIn`, `BorelIn`, cardinal-characteristic equalities), implication rules, and profile realization theorems (note: there is no `Forcing/Cichon/` or `Forcing/UniverseSpectrum/` subdirectory; Cichoń/cardinal-characteristic properties and universe profiles live in `Forcing/Universe/`, `Forcing/Examples/`, and the individual model families such as `Random*`, `Cohen*`, `Hechler*`, `Laver*`, `Miller*`, `Mathias/`, `Sacks/`, `Creature*`, `Partition*`, `Proper*`, `CompactnessFails/`, and `SmallSplitting/`).

## Notes & Further Reading

- [`notes/forcing/design.md`](../../../../notes/forcing/design.md) — overall forcing library design.
- [`notes/forcing/set-theory-by-example.md`](../../../../notes/forcing/set-theory-by-example.md) — set-theory goals and axioms.
- [`notes/forcing/universe-combinations.md`](../../../../notes/forcing/universe-combinations.md) — universe property combinations and status.
- [`notes/forcing/universe-properties.md`](../../../../notes/forcing/universe-properties.md) — catalogue of tracked universe properties.
- [`notes/forcing/universe-implications.md`](../../../../notes/forcing/universe-implications.md) — implication theorems between universe properties.
- [`notes/forcing/discovery-engine.md`](../../../../notes/forcing/discovery-engine.md) — automated row/combination discovery.
