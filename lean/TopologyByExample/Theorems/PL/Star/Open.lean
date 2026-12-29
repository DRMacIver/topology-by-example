/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Star.Closed
public import TopologyByExample.Theorems.PL.Realization.Cells

/-!
# Open stars and open balls

The open star of a vertex is its closed star with the link removed.
On radial coordinates this amounts to restricting the closed ball
to the open ball.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric

namespace TopologyByExample.PL

variable {V E : Type*} [Fintype V] [DecidableEq V] [NormedAddCommGroup E]
  {K : PreAbstractSimplicialComplex V} {v : V}

namespace Realization

/-- Regard a point in the open star as a point of the closed star. -/
def ofStar (x : star K {v}) : Realization (closedStar K v) :=
  ⟨x.val.val, x.val.nonneg, x.val.sum_eq_one, x.val.support, ⟨x.val.support_nonempty, by
    rw [Finset.insert_eq_of_mem (Finset.singleton_subset_iff.mp x.property)]
    exact x.val.support_mem⟩, fun i hi ↦ (x.val.mem_support i).mpr hi⟩

@[simp] theorem incl_ofStar (x : star K {v}) :
    incl (closedStar_le K v) (ofStar x) = x.val := rfl

theorem continuous_ofStar (K : PreAbstractSimplicialComplex V) (v : V) :
    Continuous (ofStar (K := K) (v := v)) :=
  Continuous.subtype_mk (continuous_subtypeVal.comp continuous_subtypeVal) _

end Realization

/-- A radial homeomorphism of the closed star onto the closed unit ball
takes the open star exactly to the open unit ball. -/
theorem mem_ball_iff_mem_star
    (f : Realization (closedStar K v) ≃ₜ closedBall (0 : E) 1)
    (hn : ∀ x, ‖(f x).val‖ = 1 - x.val v) (x : Realization (closedStar K v)) :
    (f x).val ∈ ball (0 : E) 1 ↔ incl (closedStar_le K v) x ∈ Realization.star K {v} := by
  rw [mem_ball_zero_iff, hn, sub_lt_self_iff, Realization.star, mem_ofPred_eq,
    Finset.singleton_subset_iff, support_incl, x.mem_support]

/-- Restrict any radial homeomorphism of the closed star to the open star. -/
def starHomeomorphBall (f : Realization (closedStar K v) ≃ₜ closedBall (0 : E) 1)
    (hn : ∀ x, ‖(f x).val‖ = 1 - x.val v) :
    Realization.star K {v} ≃ₜ ball (0 : E) 1 where
  toFun x := ⟨(f (Realization.ofStar x)).val, (mem_ball_iff_mem_star f hn _).mpr x.property⟩
  invFun y :=
    let z : closedBall (0 : E) 1 := ⟨y.val, ball_subset_closedBall y.property⟩
    ⟨incl (closedStar_le K v) (f.symm z),
      (mem_ball_iff_mem_star f hn _).mp (by rw [f.apply_symm_apply]; exact y.property)⟩
  left_inv x := by
    apply Subtype.ext
    change incl (closedStar_le K v) (f.symm (f (Realization.ofStar x))) = x.val
    rw [f.symm_apply_apply, Realization.incl_ofStar]
  right_inv y := by
    let z : closedBall (0 : E) 1 := ⟨y.val, ball_subset_closedBall y.property⟩
    apply Subtype.ext
    change (f (f.symm z)).val = y.val
    rw [f.apply_symm_apply]
  continuous_toFun := Continuous.subtype_mk
    (continuous_subtypeVal.comp (f.continuous.comp (Realization.continuous_ofStar K v))) _
  continuous_invFun := Continuous.subtype_mk ((continuous_incl (closedStar_le K v)).comp
    (f.symm.continuous.comp (Continuous.subtype_mk continuous_subtypeVal _))) _

/-- The restriction agrees pointwise with the original homeomorphism. -/
theorem starHomeomorphBall_val (f : Realization (closedStar K v) ≃ₜ closedBall (0 : E) 1)
    (hn : ∀ x, ‖(f x).val‖ = 1 - x.val v) (x : Realization.star K {v}) :
    (starHomeomorphBall f hn x).val = (f (Realization.ofStar x)).val := rfl

/-- A vertex whose link realizes to the unit sphere has its open star
homeomorphic to the open ball. -/
theorem star_homeomorph_ball [NormedSpace ℝ E] (hv : {v} ∈ K)
    (e : Realization (link K {v}) ≃ₜ sphere (0 : E) 1) :
    Nonempty (Realization.star K {v} ≃ₜ ball (0 : E) 1) := by
  obtain ⟨f, hn, _⟩ := closedStar_homeomorph_closedBall hv e
  exact ⟨starHomeomorphBall f hn⟩

end TopologyByExample.PL
