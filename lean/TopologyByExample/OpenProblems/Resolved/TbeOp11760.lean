/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SourceVariants
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
import all TopologyByExample.OpenProblems.Resolved.SummableRemainder

/-!
# The summable remainder under CH

Under CH the set `F_Σ` of free ultrafilters on `ℕ` all of whose members have a divergent sum of
reciprocals is homeomorphic to `ℕ*`, so it maps openly and continuously onto `ℕ*`. This answers
`HartVanMillSummableRemainderOpenMapOntoBetaNatRemainder` positively under CH (TBE-OP-11760).
It does not decide the question in ZFC.

The homeomorphism is obtained from Parovičenko's theorem. `F_Σ` is a closed subset of `ℕ*` in which
every nonempty `Gδ` set has infinite interior, and it inherits the separation of disjoint open
`Fσ` sets and the weight bound. These facts were already proved in
`TopologyByExample.OpenProblems.Resolved.SummableRemainder` (written for TBE-OP-1736), whose
private declarations are imported here.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Filter Topology MeasureTheory
open scoped Cardinal ENNReal

namespace TopologyByExample.OpenProblems.Resolved.TbeOp11760

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Resolved.SummableRemainder
open TopologyByExample.OpenProblems.Solutions.TbeOp2653

/-- The reciprocal sum over `A` diverges exactly when `A` has infinite harmonic measure. -/
private theorem measure_eq_top_iff (A : Set ℕ) :
    m A = ∞ ↔ ¬ Summable (fun k : A ↦ ((k : ℕ) : ℝ)⁻¹) := by
  have h : m A = ∑' k : A, ENNReal.ofReal ((k : ℕ) : ℝ)⁻¹ := by
    rw [tsum_subtype A (fun n : ℕ ↦ ENNReal.ofReal (n : ℝ)⁻¹), m,
      Measure.sum_apply_of_countable]
    refine tsum_congr fun n ↦ ?_
    by_cases hn : n ∈ A <;> simp [hn]
  rw [h]
  refine not_iff_not.mp ?_
  rw [not_not]
  constructor
  · intro hf
    exact (ENNReal.summable_toReal hf).congr fun k ↦
      ENNReal.toReal_ofReal (inv_nonneg.mpr (Nat.cast_nonneg _))
  · intro hs
    exact hs.tsum_ofReal_ne_top

/-- **TBE-OP-11760** under CH: `F_Σ` admits an open continuous surjection onto `ℕ*`. -/
public theorem proved (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    SourceVariants.HartVanMillSummableRemainderOpenMapOntoBetaNatRemainder := by
  obtain ⟨e⟩ := copy hch
  unfold SourceVariants.HartVanMillSummableRemainderOpenMapOntoBetaNatRemainder
  intro S
  have hS : ∀ p : BetaNatRemainder, p ∈ S ↔ remainderHomeomorph p ∈ F := fun p ↦
    forall₂_congr fun A _ ↦ (measure_eq_top_iff A).symm
  let g : S ≃ₜ F := remainderHomeomorph.subtype hS
  let f : S ≃ₜ BetaNatRemainder := (g.trans e).trans remainderHomeomorph.symm
  exact ⟨f, f.continuous, f.isOpenMap, f.surjective⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp11760
