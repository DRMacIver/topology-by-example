# Parcel T1: four secondary properties and the small theorems batch 1 needs

Brief for one agent. Size: **medium** (about 20 easy Lean lemmas, 4 property records, about 18 theorem
records). Depends on: the property phase being integrated (the 44 main properties in `content/`, its Lean
in `Theorems/`). Starts at once. Parcels S4, S5, S6, S7, S9 cite what this parcel adds; they may start
before it lands and state the facts as Lean hypotheses meanwhile.

Read: `CLAUDE.md`; `content/README.md` ("Properties", "Main and secondary properties", "Theorems",
"Factoring", "Grammatical forms"); `content/STYLE.md`; `notes/grid-completion/batch-1/research.md` §2;
an existing secondary property record and its Lean (e.g. `content/properties/has-isolated-point.md`,
`content/properties/sequentially-discrete.md`) and an implication record citing a Mathlib instance.

## Lean

`lean/TopologyByExample/Wip/SmallClasses.lean` (module `TopologyByExample.Wip.SmallClasses`), Mathlib header
(`Authors: David R. MacIver`) and the AI-disclosure paragraph in the module docstring (CLAUDE.md, "AI
authorship"). It will move to `Theorems/` at integration. Build with
`cd lean && lake build TopologyByExample.Wip.SmallClasses`: no errors, no warnings, no `sorry`, standard
axioms only. Mathlib style and naming; every declaration documented.

## The secondary properties (you own these definitions)

| id | name | Lean `Prop` | π-Base | note |
|---|---|---|---|---|
| `alexandrov` | Alexandrov | `AlexandrovDiscrete X` (Mathlib class) | P000090 | arbitrary intersections of open sets are open |
| `almost-discrete` | Almost discrete | exactly one point is not isolated: `∃ p : X, ¬IsOpen ({p} : Set X) ∧ ∀ x, x ≠ p → IsOpen ({x} : Set X)` | P000203 | π-Base excludes discrete spaces; follow it so the cross-id is honest |
| `hereditarily-connected` | Hereditarily connected | `∀ s : Set X, IsPreconnected s` | P000196 | prove the equivalent form "the open sets form a chain" (`IsChain (· ⊆ ·) {s | IsOpen s}`) as a lemma: the right-order family (S9) uses it |
| `anticompact` | Anticompact | `∀ s : Set X, IsCompact s → s.Finite` | P000136 | |

For each: a small class with an `_iff` lemma where that helps (as the property phase did), the invariance
lemma under homeomorphism (`lean_invariant`, in the shape `content/README.md` requires; put it in your Wip
file, the integrator moves it to `Theorems/HomeomorphInvariance.lean`), and its value on the empty space and
on subsingletons if a theorem needs it. Give a `mathlib` cross-id for `alexandrov` only if the Mathlib
crosswalk validator accepts one for a secondary property (look at how `locally-compact` was handled);
otherwise leave it out.

## The implications (you own all of these)

Each becomes a `kind: implication` record with `status: lean`, a π-Base `cross_ids` where π-Base proves it
(use `topology_by_example.pibase` to find the theorem; T212, T288, T305 are known), and a prose proof.

| # | statement | Lean |
|---|---|---|
| 1 | countable ∧ first countable ⇒ second countable | Mathlib instance (`Topology/Bases.lean:863`): `lean: instance` |
| 2 | R₀ ∧ T₀ ⇒ T₁ | Mathlib instance (`Topology/Separation/Basic.lean:521`) |
| 3 | Alexandrov ⇒ first countable | Mathlib `AlexandrovDiscrete.toFirstCountable` |
| 4 | Alexandrov ⇒ locally path connected | Mathlib `AlexandrovDiscrete.locallyPathConnectedSpace` |
| 5 | Alexandrov ⇒ locally compact (the secondary `locally-compact`) | Mathlib `AlexandrovDiscrete.toLocallyCompactSpace` |
| 6 | Alexandrov ∧ T₁ ⇒ discrete | Mathlib instance (`Topology/Separation/AlexandrovDiscrete.lean:28`) |
| 7 | almost discrete ⇒ scattered | wrap the existing `scatteredSpace_of_forall_ne_isOpen_singleton` |
| 8 | almost discrete ⇒ completely normal | easy: of two separated sets, at most one has the non-isolated point in its closure; the other is open and closed-off |
| 9 | almost discrete ∧ ccc ⇒ countable | easy: the isolated points form a disjoint family of open sets |
| 10 | hereditarily connected ⇒ hyperconnected | two disjoint nonempty open sets would disconnect their union |
| 11 | hereditarily connected ⇒ ultraconnected | {x, y} is preconnected, so one point is in the other's closure |
| 12 | hereditarily connected ⇒ completely normal | the union of two separated sets is preconnected, so one is empty |
| 13 | hereditarily connected ⇒ path connected | by 11's argument any two points specialize one way; specialization gives a path (reuse the connectedness study's `pathPreconnectedSpace_of_forall_specializes` ideas; empty space: path connected is "∨ empty" in our convention, check the property's Lean) |
| 14 | hereditarily connected ⇒ locally path connected | every open set is a hereditarily connected subspace, so path connected by 13 |
| 15 | anticompact ∧ T₁ ⇒ totally path disconnected | a path's image is compact, so finite, and a finite connected T₁ space is a point |
| 16 | anticompact ∧ compact ⇒ finite | immediate (state with the secondary `finite`) |
| 17 | anticompact ∧ σ-compact ⇒ countable | a countable union of finite sets |
| 18 | sequentially discrete ⇒ totally path disconnected (π-Base T305) | sequentially discrete ⇒ T₁ (an alternating sequence x, y, x, … converges to y when y ∈ cl{x}); then for a path γ with γ(0) ≠ γ(1), let t* be the last time γ = γ(0); points just after t* give a convergent, not eventually constant sequence |

Check each statement against our (unbundled) definitions and the empty and one-point spaces before
proving it; report any that is false as stated.

## Content records

Write the 4 property records (`role: secondary`, `forms`, `lean`, `lean_invariant`, `cross_ids`, body:
definition, equivalent forms, a Conventions note where authors differ, e.g. "almost discrete" sometimes
includes discrete spaces) and the 18 theorem records directly in `content/` (new files only). Do not edit
`conditions.yaml` (list in your hand-back the literals that `nonempty.implied_by` and
`nontrivial.implied_by` could gain); do not run the generators (the integration parcel does). Run
`uv run python -m topology_by_example.content check`: it must pass apart from the stale generated Lean
check.

## Done when

The Wip file builds clean; `content check` passes as above; hand back the table property / theorem id →
declaration, and any statement you found false. Commit your new files to `main` as a checkpoint (only
yours), with the session's trailer.
