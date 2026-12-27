/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.IWeight
import Mathlib.Tactic.TypeStar

/-!
# Real coordinate families on powers

Compose the separating family on a factor with every coordinate
projection. In the other direction use the constant functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {κ : Cardinal.{u}}

/-- Separating families on each factor combine to separate the power. -/
theorem iWeight_power_bound (I : Type) (X : Type u) [TopologicalSpace X]
    [FunctionallyHausdorffSpace X] (hi : lift.{u} #I ≤ κ) (hx : iWeight X ≤ κ) :
    FunctionallyHausdorffSpace (I → X) ∧ iWeight (I → X) ≤ κ := by
  have hk := (aleph0_le_iWeight X).trans hx
  obtain ⟨F, hc, he⟩ := (iWeight_le_iff hk).mp hx
  let g (p : I × F) : C(I → X, ℝ) := p.2.val.comp ⟨Function.eval p.1, continuous_apply _⟩
  have hs : SeparatesPoints (range g) := by
    intro x y hn
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hn
    obtain ⟨f, hf, hd⟩ := he _ _ hi
    exact ⟨g (i, ⟨f, hf⟩), mem_range_self _, hd⟩
  have := hs.functionallyHausdorff
  refine ⟨this, (iWeight_le_iff hk).mpr ⟨_, mk_range_le.trans ?_, hs⟩⟩
  rw [mk_prod, lift_id'.{0, u}]
  exact (mul_le_mul' hi hc).trans_eq (mul_eq_self hk)

/-- Upper bound on i-weight by an infinite cardinal bounding both factors. -/
theorem iWeight_power_le (I : Type) (X : Type u) [TopologicalSpace X]
    [FunctionallyHausdorffSpace X] (hi : lift.{u} #I ≤ κ) (hx : iWeight X ≤ κ) :
    iWeight (I → X) ≤ κ :=
  (iWeight_power_bound I X hi hx).2

/-- A nonzero power contains the constant functions. -/
theorem iWeight_le_power (X : Type u) [TopologicalSpace X] [FunctionallyHausdorffSpace X]
    (I : Type) [Nonempty I] : iWeight X ≤ iWeight (I → X) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  have := (iWeight_power_bound I X (le_max_left ..) (le_max_right ..)).1
  exact iWeight_le_of_injective (f := fun x _ ↦ x)
    (continuous_pi fun _ ↦ continuous_id) fun _ _ h ↦ congrFun h i

/-- Countable powers preserve i-weight. -/
theorem iWeight_countablePower (X : Type u) [TopologicalSpace X] [FunctionallyHausdorffSpace X] :
    iWeight (ℕ → X) = iWeight X := by
  refine le_antisymm (iWeight_power_le _ _ ?_ le_rfl) (iWeight_le_power X ℕ)
  simpa using aleph0_le_iWeight X

end TopologyByExample.Cardinals
