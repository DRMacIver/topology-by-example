# Parcels A, B, C: operator Lean (countable power, open extension, one-point compactification)

> **Status (2026-11-30): finished.** A working note kept for the record, not maintained: the merged study is published (`content/slices/countability-and-compactness.md`); every parcel is integrated. Where it differs from the repository, the repository is right.

Working note, not reader-facing. Written by an AI agent (Claude) for the build plan
`notes/merged-study/plan.md`, section 2.3. Status: all three modules compile with no warnings
(`lake build TopologyByExample.Operators.{CountablePower,OpenExtension,OnePoint}`), pass
`lake exe runLinter` per module, and every declaration checked uses only `propext`,
`Classical.choice`, `Quot.sound`. The root import file `lean/TopologyByExample.lean` does **not** yet
import `Operators.OpenExtension` or `Operators.OnePoint` (not ours to edit in this step); add both.
No content records yet (later step).

All names below are in namespace `TopologyByExample` unless marked `_root_`.

## A. Countable power (`lean/TopologyByExample/Operators/CountablePower.lean`)

New imports: `Mathlib.Topology.MetricSpace.PiNat`, `Compactness.{CountablyCompact,SigmaCompact}`,
`TopologyByExample.Theorems.{Compactness,SeqCompactProduct}`.

| declaration | plain statement | content record (rule) |
|---|---|---|
| `finite_setOf_not_compactSpace_of_sigmaCompactSpace_pi` | a σ-compact product of nonempty spaces has only finitely many non-compact factors (diagonal argument) | general theorem, cited by the next (optional record) |
| `sigmaCompactSpace_pi_nat_iff` | `ℕ → X` σ-compact ↔ `X` compact | `countable-power-sigma-compact`: clauses `[~result.sigma-compact, arg1.compact]` and `[~arg1.compact, result.sigma-compact]` (both directions available) |
| `isEmbedding_const_pi_nat` | the diagonal `x ↦ const x` is an embedding (no nonemptiness needed) | helper; cited by the iffs |
| `firstCountableTopology_pi_nat_iff` | `ℕ → X` FC ↔ `X` FC | `countable-power-first-countable`, extend to `iff-all` (was `all-implies`, `lean: instance`) |
| `secondCountableTopology_pi_nat_iff` | `ℕ → X` SC ↔ `X` SC | `countable-power-second-countable` (`iff-all`; the up direction alone is `instance`) |
| `separableSpace_pi_nat_iff` | `ℕ → X` separable ↔ `X` separable | `countable-power-separable` (`iff-all`) |
| `metrizableSpace_pi_countable` (instance) | a countable product of metrizable spaces is metrizable | backs the up direction of the next |
| `metrizableSpace_pi_nat_iff` | `ℕ → X` metrizable ↔ `X` metrizable | `countable-power-metrizable` (`iff-all`) |
| `t2Space_pi_nat_iff` | `ℕ → X` T2 ↔ `X` T2 | could upgrade existing `countable-power-t2` to `iff-all` |
| `seqCompactSpace_pi_nat_iff` | `ℕ → X` seq. compact ↔ `X` seq. compact | `countable-power-sequentially-compact` (`iff-all`; up = existing `seqCompactSpace_pi`) |
| `lindelofSpace_of_lindelofSpace_pi_nat` | `ℕ → X` Lindelöf ⇒ `X` Lindelöf | optional `countable-power-lindelof` (clause `[~result.lindelof, arg1.lindelof]`) |
| `countablyCompactSpace_of_countablyCompactSpace_pi_nat` | `ℕ → X` countably compact ⇒ `X` countably compact | optional (clause `[~result.countably-compact, arg1.countably-compact]`) |

Departures from the plan:
- **Metrizable:** Mathlib's `metrizableSpace_pi` at the pin is for *finite* index types only; there is
  no countable-product metrizability instance. I added `metrizableSpace_pi_countable` (via Mathlib's
  non-instance metric `PiCountable.metricSpace`, whose uniformity is the product one). Without it ℕ^ℕ
  is not metrizable by `inferInstance`.
- **FC converse:** no case split on `Nonempty X` is needed: the diagonal embedding works for empty
  `X` too.
- Everything is stated as iff where true (all but Lindelöf and countable compactness, whose up
  directions fail in general).

## B. Open extension (`lean/TopologyByExample/Operators/OpenExtension.lean`, new)

Type: `def OpenExtension (X : Type*) := Option X` (a type synonym, like Mathlib's `OnePoint`, not
a structure). Points: `OpenExtension.point` (new point) and `OpenExtension.some : X → OpenExtension X`
(coercion, `CoeTC`), with a `cases_eliminator` `OpenExtension.rec` (cases `point` / `coe x`).
Topology: instance `OpenExtension.instTopologicalSpace`, open sets = sets whose trace on `X` is
open and which contain `point` when nonempty (equivalent to the plan's
`s = ∅ ∨ (point ∈ s ∧ IsOpen (some ⁻¹' s))`, and simpler to use).

Basic API (all `OpenExtension.`): `isOpen_iff`, `isOpen_iff_of_point_mem`, `point_mem_of_isOpen`,
`isOpen_insert_point_image`, `range_some` (= `{point}ᶜ`), `insert_point_range_some`,
`some_injective`, `some_inj`, `some_ne_point`, `point_ne_some`, `preimage_some_insert_point`,
`preimage_some_image_some`, `continuous_some`, `mem_nhds_some`, `nhds_some`
(`𝓝 ↑x = map some (𝓝 x) ⊔ pure point`), `nhds_point` (`= pure point`).

Results of independent interest (for the operator's page):
- `isEmbedding_some`, `isClosed_range_some`, `isClosedEmbedding_some`: `X` is a closed subspace.
- `isOpen_singleton_point`: the new point is isolated; `dense_singleton_point`,
  `closure_singleton_point`: it is dense; `point_specializes`: it specializes to every point.
- `not_t1Space [Nonempty X]`: not T₁.

Transfers (plan rule → declaration):

| content record | rule | Lean |
|---|---|---|
| `open-extension-first-countable` | iff | `OpenExtension.firstCountableTopology_iff` (up = instance) |
| `open-extension-second-countable` | iff | `OpenExtension.secondCountableTopology_iff` |
| `open-extension-separable` | unconditional `result.separable` | instance (`SeparableSpace (OpenExtension X)`, no hypotheses) |
| `open-extension-lindelof` | iff | `OpenExtension.lindelofSpace_iff` |
| `open-extension-compact` | iff | `OpenExtension.compactSpace_iff` |
| `open-extension-sigma-compact` | iff | `OpenExtension.sigmaCompactSpace_iff` |
| `open-extension-countably-compact` | iff | `OpenExtension.countablyCompactSpace_iff` |
| `open-extension-sequentially-compact` | iff | `OpenExtension.seqCompactSpace_iff` |
| `open-extension-weakly-locally-compact` | iff | `OpenExtension.weaklyLocallyCompactSpace_iff` |
| `open-extension-not-t2` | `~result.t2`, condition `arg1.nonempty` | `OpenExtension.not_t2Space [Nonempty X]` (via `not_t1Space`) |

Each "up" direction is also a global instance, so a content record can say `lean: instance` for
an `all-implies` rule.

Two `_root_` lemmas were needed and are in this file (Mathlib has neither at the pin):
`IsSeqCompact.union` (a union of two sequentially compact sets is sequentially compact) and
`isSeqCompact_singleton`.

## C. One-point compactification (`lean/TopologyByExample/Operators/OnePoint.lean`, new)

Type: Mathlib's `OnePoint X`.

| content record | rule | Lean |
|---|---|---|
| `one-point-compactification-compact` | unconditional `result.compact` | instance (Mathlib's `CompactSpace (OnePoint X)`) |
| `one-point-compactification-t2` | `~arg1.t2 ∨ ~arg1.weakly-locally-compact ∨ result.t2` | `t2Space_onePoint` (a named restatement of Mathlib's instances; `instance` also works) |
| (optional converse) | `~result.t2 ∨ arg1.t2`, `~result.t2 ∨ arg1.weakly-locally-compact` | `t2Space_onePoint_iff`, `weaklyLocallyCompactSpace_of_t2Space_onePoint` |
| `one-point-compactification-separable` | **`iff-all`** (stronger than planned) | `separableSpace_onePoint_iff`; up direction is a new instance |
| (optional) FC, SC down | `~result.P ∨ arg1.P` | `firstCountableTopology_of_onePoint`, `secondCountableTopology_of_onePoint` |

Departure: **separability needs no noncompactness hypothesis.** The plan's clause
`~arg1.separable ∨ arg1.compact ∨ result.separable` (via `denseRange_coe`) is weaker than the
truth: a countable dense set of `X` plus `∞` is countable and dense in `OnePoint X` whatever `X`
is. The instance `[SeparableSpace X] : SeparableSpace (OnePoint X)` has no other hypotheses. Using
`iff-all` for the record is safe for `simulate.py`'s planned row (it only strengthens).

## For the space parcels

- `baire-space` (`ℕ → ℕ`): `MetrizableSpace (ℕ → ℕ)` now comes from `metrizableSpace_pi_countable`
  (import `Operators.CountablePower`); ¬σ-compact is `sigmaCompactSpace_pi_nat_iff.not` with
  `ℕ` noncompact.
- `franklin-rajagopalan-power`: the FC independence proof uses `firstCountableTopology_pi_nat_iff`
  in both directions.
- open extensions of `omega-one`/`omega-one-power`: `OpenExtension OmegaOne`; import
  `Operators.OpenExtension`; ¬T2 needs `Nonempty` of the argument (an instance for both).
- `rational-sequence-compactification`: separability of `OnePoint` needs only separability of the
  argument; T2 needs `T2Space` and `WeaklyLocallyCompactSpace` of the argument.
