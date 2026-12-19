/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Metrizable.CompletelyMetrizable
import Mathlib.Topology.MetricSpace.Gluing

/-!
# Identifying two pairs of points in opposite order

Glue two copies of a complete metric space along the isometry interchanging
the two sites. Cross distances are minima of the lengths of the two possible
routes through a site. In particular the two images meet only at those sites.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.DispersionCycle

universe u

private theorem inf_bool (d : Bool → ℝ) : (⨅ i, d i) = min (d false) (d true) := by
  have hb : BddBelow (range d) := (finite_range _).bddBelow
  exact le_antisymm (le_min (ciInf_le hb _) (ciInf_le hb _))
    (le_ciInf fun i ↦ by cases i <;> simp)

/-- Realise two closed copies with identifications in opposite orders. -/
theorem exists_cycle {X : Type u} [TopologicalSpace X] [IsCompletelyMetrizableSpace X]
    {a b : X} (hab : a ≠ b) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (f g : X → Y),
      IsCompletelyMetrizableSpace Y ∧ IsClosedEmbedding f ∧ IsClosedEmbedding g ∧
      range f ∪ range g = univ ∧
      ∀ x y, f x = g y ↔ x = a ∧ y = b ∨ x = b ∧ y = a := by
  let := upgradeIsCompletelyMetrizable X
  let l (i : Bool) : X := if i then b else a
  let r (i : Bool) : X := if i then a else b
  have hi : Function.Injective l := by
    intro i j
    cases i <;> cases j <;> simp [l, hab, hab.symm]
  let : MetricSpace Bool := MetricSpace.induced l hi inferInstance
  have hl : Isometry l := MetricSpace.isometry_induced l hi
  have hr : Isometry r := by
    apply Isometry.of_dist_eq
    intro i j
    rw [← hl.dist_eq]
    cases i <;> cases j <;> simp [l, r, dist_comm]
  let Y := GlueSpace hl hr
  let f : X → Y := toGlueL hl hr
  let g : X → Y := toGlueR hl hr
  have hf : Isometry f := toGlueL_isometry hl hr
  have hg : Isometry g := toGlueR_isometry hl hr
  have hcov : range f ∪ range g = univ := by
    apply eq_univ_of_forall
    intro z
    obtain ⟨x | y, rfl⟩ := Quotient.exists_rep z
    · exact Or.inl ⟨x, rfl⟩
    · exact Or.inr ⟨y, rfl⟩
  have hcf := hf.isUniformInducing.isComplete_range
  have hcg := hg.isUniformInducing.isComplete_range
  have : CompleteSpace Y := completeSpace_of_isComplete_univ (hcov ▸ hcf.union hcg)
  refine ⟨Y, inferInstance, f, g, inferInstance, ⟨hf.isEmbedding, hcf.isClosed⟩,
    ⟨hg.isEmbedding, hcg.isClosed⟩, hcov, fun x y ↦ ?_⟩
  rw [← dist_eq_zero]
  change (⨅ i, dist x (l i) + dist y (r i)) + 0 = 0 ↔ _
  rw [add_zero, inf_bool]
  change min (dist x a + dist y b) (dist x b + dist y a) = 0 ↔ _
  have aux (u v : X) : dist x u + dist y v = 0 ↔ x = u ∧ y = v := by
    rw [add_eq_zero_iff_of_nonneg dist_nonneg dist_nonneg, dist_eq_zero, dist_eq_zero]
  rw [← aux a b, ← aux b a]
  have h₁ : 0 ≤ dist x a + dist y b := add_nonneg dist_nonneg dist_nonneg
  have h₂ : 0 ≤ dist x b + dist y a := add_nonneg dist_nonneg dist_nonneg
  constructor
  · intro h
    exact (min_choice _ _).imp (fun e ↦ e.symm.trans h) (fun e ↦ e.symm.trans h)
  · rintro (h | h)
    · exact (min_eq_left (h.trans_le h₂)).trans h
    · exact (min_eq_right (h.trans_le h₁)).trans h

end TopologyByExample.DispersionCycle
