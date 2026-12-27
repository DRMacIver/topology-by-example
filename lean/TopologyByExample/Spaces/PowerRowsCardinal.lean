/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PowerRowsLocal
public import TopologyByExample.Theorems.ExtensionTransfers
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Connectedness

/-!
# Weight and size of powers of spaces of rows

The constant tuples copy the original space, which has large weight
under CH. In particular every nonempty power is nonseparable.
The index bound determines the cardinality of each countable power.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Cardinal Topology TopologicalSpace

namespace TopologyByExample.PowerRows

open WideLindelof

variable (m : Matrix) (A : Type) [Nonempty A]

/-- The constant tuples form a copy of the row space. -/
theorem constants : IsEmbedding (fun x : m.space ↦ fun _ : A ↦ x) := by
  let a := Classical.arbitrary A
  have hc : Continuous (fun x : m.space ↦ fun _ : A ↦ x) := continuous_pi fun _ ↦ continuous_id
  exact ⟨.of_comp hc (continuous_apply a) IsInducing.id, fun _ _ h ↦ congrFun h a⟩

/-- The weight of a nonempty power still exceeds the continuum under CH. -/
theorem weight (ch : continuum.{0} = ℵ₁) : ¬ WeightAtMostContinuum (A → m.space) :=
  fun _ ↦ m.weight ch (PointExtension.weight (constants m A))

theorem not_separable (ch : continuum.{0} = ℵ₁) : ¬ SeparableSpace (A → m.space) :=
  fun _ ↦ weight m A ch CompactHausdorff.separable_regular_weightAtMostContinuum

theorem size (ch : continuum.{0} = ℵ₁) : #m.space = 𝔠 := by
  have hl : ℵ₁ ≤ #m.space := by
    apply aleph_one_le_iff.mpr
    refine lt_of_not_ge fun h ↦ ?_
    have := mk_le_aleph0_iff.mp h
    exact m.weight ch CompactHausdorff.separable_regular_weightAtMostContinuum
  exact le_antisymm (mk_range_le.trans_eq (mk_index.trans ch.symm)) (ch.le.trans hl)

/-- A nonempty countable power has size continuum under CH. -/
theorem size_power [Countable A] (ch : continuum.{0} = ℵ₁) : #(A → m.space) = 𝔠 := by
  have hl := mk_le_of_injective (constants m A).injective
  rw [size m ch] at hl
  refine le_antisymm ?_ hl
  simp only [mk_arrow, lift_id, size m ch]
  exact (power_le_power_left continuum_ne_zero mk_le_aleph0).trans_eq continuum_power_aleph0

omit [Nonempty A] in
theorem zeroDimensional : ZeroDimensionalSpace (A → m.space) := by
  have : ZeroDimensionalSpace m.space :=
    zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal
  infer_instance

end TopologyByExample.PowerRows
