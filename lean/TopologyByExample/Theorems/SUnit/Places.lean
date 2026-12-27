/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SUnit.Products

/-!
# Places for the two-term S-unit equation

Combine the product formula for S-units, the product bound on integral expressions and
Northcott finiteness in a number field. The resulting list uses the multiplicities in
the standard definition of height.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set NumberField Polynomial

namespace TopologyByExample.UnitEquation

variable {K : Type*} [Field K] [NumberField K]

/-- The S-unit equation over any number field satisfies the finite-place hypotheses
of the auxiliary-polynomial argument. -/
theorem exists_places (S : Finset (FinitePlace K)) :
    ∃ N, Nonempty (Places (sUnitSolutions S) N) := by
  obtain ⟨N, w, hw⟩ := index_places S
  refine ⟨N, ⟨⟨w, fun _ hx ↦ ⟨hx.1, hx.2.1⟩, ?_, ?_, ?_⟩⟩⟩
  · intro x hx
    rw [hw (fun v ↦ Real.log (v x)), hw (fun v ↦ Real.log (v (1 - x)))]
    exact ⟨sum_log_eq_zero hx.1 fun v hv ↦ (hx.2.2 v hv).1,
      sum_log_eq_zero hx.2.1 fun v hv ↦ (hx.2.2 v hv).2⟩
  · intro x hx y hy P Q hz
    rw [hw (fun v ↦ Real.log (v (aeval x P + aeval x Q * y)))]
    exact sum_log_nonneg hz fun _ hv ↦ aux_integral hx hy P Q hv
  · intro B
    refine (NumberField.finite_setOfPred_logHeight₁_le K B).subset ?_
    rintro x ⟨hx, hle⟩
    change Height.logHeight₁ x ≤ B
    rw [hw (fun v ↦ Real.log (max 1 (v x)))] at hle
    rw [logHeight_eq_sum (S := S) fun v hv ↦ (hx.2.2 v hv).1.le]
    exact hle

end TopologyByExample.UnitEquation
