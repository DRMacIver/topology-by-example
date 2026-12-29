/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Linear
import Mathlib.Tactic.Linarith

/-!
# Choosing a pole with two generic neighbours

Move a nearby generic point to the chosen pole inside a neighbourhood
disjoint from its image. Both adjacent points of its orbit then keep
their positions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]

/-- Conjugate near a nonfixed point, leaving every fixed point in
place, so that both adjacent points of its orbit lie in a given dense
open set. -/
theorem generic_neighbours (H : E ≃ₜ E) {z : E} (hz : H z ≠ z) {U : Set E}
    (hu : U ∈ 𝓝 z) {D : Set E} (hd : Dense D) (ho : IsOpen D) :
    ∃ R : E ≃ₜ E, Inside R U ∧ (∀ x, H x = x → R x = x) ∧
      R (H (R.symm z)) ∈ D ∧ R (H.symm (R.symm z)) ∈ D := by
  obtain ⟨A, B, ha, hb, hza, hzb, hdis⟩ := t2_separation hz.symm
  let V := (A ∩ H ⁻¹' B) ∩ U
  have hv : V ∈ 𝓝 z :=
    inter_mem ((ha.inter (hb.preimage H.continuous)).mem_nhds ⟨hza, hzb⟩) hu
  have hg : Dense ((H ⁻¹' D) ∩ (H.symm ⁻¹' D)) :=
    (hd.preimage H.isOpenMap).inter_of_isOpen_left (hd.preimage H.symm.isOpenMap)
      (ho.preimage H.continuous)
  obtain ⟨r, hr, hs⟩ := nhds_basis_closedBall.mem_iff.mp hv
  obtain ⟨x, ⟨hx, hx'⟩, hdist⟩ := hg.inter_nhds_nonempty
    (ball_mem_nhds z (half_pos hr))
  have hdist' : dist x z < r / 2 := mem_ball.mp hdist
  have hxv := hs (mem_closedBall.mpr (hdist'.le.trans (half_le_self hr.le)))
  have hzn : ‖z - x‖ < r / 2 := by rwa [← dist_eq_norm, dist_comm]
  obtain ⟨R, hR, hR'⟩ := translate (a := z) (half_pos hr) hzn
  have hRv : Inside R V := by
    refine ⟨_, hs, isCompact_closedBall _ _, fun y hy ↦ hR y ?_⟩
    rw [mul_div_cancel₀ _ two_ne_zero]
    exact le_of_not_ge (mt mem_closedBall.mpr hy)
  have he : R.symm z = x := R.symm_apply_eq.mpr (by
    rw [hR' x hdist'.le, add_sub_cancel])
  refine ⟨R, hRv.mono inter_subset_right, fun y hy ↦ hRv.fix ?_, ?_, ?_⟩
  · intro h
    exact disjoint_left.mp hdis h.1.1 (hy ▸ (show H y ∈ B from h.1.2))
  · rw [he, hRv.fix (show H x ∉ V from fun h ↦
      disjoint_left.mp hdis h.1.1 hxv.1.2)]
    exact hx
  · have h : H.symm x ∉ V := fun hy ↦ disjoint_left.mp hdis hxv.1.1
      ((H.apply_symm_apply x) ▸ (show H (H.symm x) ∈ B from hy.1.2))
    rw [he, hRv.fix h]
    exact hx'

end TopologyByExample.FixedPointIndex.Cancellation
