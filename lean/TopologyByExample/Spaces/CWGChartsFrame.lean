/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWOctNorm
public import Mathlib.Analysis.Normed.Module.Normalize
public import Mathlib.Analysis.InnerProductSpace.Continuous

/-!
# Completing an imaginary unit to a Cayley frame locally

Project the second reference vector perpendicular to the first chosen unit.
For the third vector, remove the components parallel to the first two
chosen units and their product. Normalizing gives continuous choices where
the projections are nonzero. The reference vectors themselves are unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWGCharts

open CWOct NormedSpace
open scoped InnerProductSpace

/-- Subtract the component along a prescribed unit vector. -/
def remove (x z : O) : O := z - ⟪x, z⟫_ℝ • x

private theorem continuous_remove : Continuous (fun p : O × O ↦ remove p.1 p.2) :=
  continuous_snd.sub ((continuous_fst.inner (𝕜 := ℝ) continuous_snd).smul continuous_fst)

private theorem remove_eq {x z : O} (h : ⟪x, z⟫_ℝ = 0) : remove x z = z := by
  rw [remove, h, zero_smul, sub_zero]

private theorem inner_remove {x : O} (hx : ‖x‖ = 1) (z : O) :
    ⟪x, remove x z⟫_ℝ = 0 := by
  rw [remove, inner_sub_right, real_inner_smul_right, real_inner_self_eq_norm_sq, hx]
  ring

private theorem orth_remove {v x z : O} (hx : ⟪v, x⟫_ℝ = 0) (hz : ⟪v, z⟫_ℝ = 0) :
    ⟪v, remove x z⟫_ℝ = 0 := by
  rw [remove, inner_sub_right, real_inner_smul_right, hx, hz, mul_zero, sub_zero]

private theorem orth_normalize {v z : O} (h : ⟪v, z⟫_ℝ = 0) :
    ⟪v, NormedSpace.normalize z⟫_ℝ = 0 := by
  rw [NormedSpace.normalize, real_inner_smul_right, h, mul_zero]

private theorem unit_normalize {z : O} (h : NormedSpace.normalize z ≠ 0) :
    ‖NormedSpace.normalize z‖ = 1 :=
  norm_normalize (fun hz ↦ h ((normalize_eq_zero_iff _).mpr hz))

private theorem cont_normalize {z : O} (h : NormedSpace.normalize z ≠ 0) :
    ContinuousAt NormedSpace.normalize z := by
  have hz : ‖z‖ ≠ 0 := norm_ne_zero_iff.mpr (fun he ↦ h ((normalize_eq_zero_iff _).mpr he))
  exact (continuousAt_id.norm.inv₀ hz).smul continuousAt_id

/-- The normalized perpendicular projection of the second reference vector. -/
def second (x : O) : O := NormedSpace.normalize (remove x refJ)

/-- The third vector must be perpendicular to both chosen vectors and their product. -/
def third (x y : O) : O :=
  NormedSpace.normalize (remove (mul x y) (remove y (remove x refK)))

theorem second_ref : second refI = refJ := by
  rw [second, remove_eq refFrame.ij, normalize_eq_self_of_norm_eq_one refFrame.nj]

theorem third_ref : third refI refJ = refK := by
  rw [third, remove_eq refFrame.ik, remove_eq refFrame.jk, remove_eq refFrame.ijk,
    normalize_eq_self_of_norm_eq_one refFrame.nk]

theorem second_ne : second refI ≠ 0 := by
  rw [second_ref, ← norm_ne_zero_iff, refFrame.nj]
  exact one_ne_zero

theorem third_ne : third refI refJ ≠ 0 := by
  rw [third_ref, ← norm_ne_zero_iff, refFrame.nk]
  exact one_ne_zero

theorem continuous_second {x : O} (h : second x ≠ 0) : ContinuousAt second x := by
  have hc : Continuous (fun y : O ↦ remove y refJ) :=
    continuous_remove.comp (continuous_id.prodMk continuous_const)
  unfold second at h
  exact (cont_normalize h).comp_of_eq (hc.continuousAt (x := x)) rfl

theorem continuous_third {x y : O} (h : third x y ≠ 0) :
    ContinuousAt (fun p : O × O ↦ third p.1 p.2) (x, y) := by
  have hc : Continuous (fun p : O × O ↦ remove (mul p.1 p.2)
      (remove p.2 (remove p.1 refK))) :=
    continuous_remove.comp (CWOct.continuous_mul.prodMk
      (continuous_remove.comp (continuous_snd.prodMk
        (continuous_remove.comp (continuous_fst.prodMk continuous_const)))))
  unfold third at h
  exact (cont_normalize h).comp_of_eq (hc.continuousAt (x := (x, y))) rfl

/-- The second unit varies continuously wherever its defining projection is nonzero. -/
theorem second_family {X : Type} [TopologicalSpace X] {i : X → O} {x : X}
    (hi : ContinuousAt i x) (h : second (i x) ≠ 0) :
    ContinuousAt (fun t ↦ second (i t)) x :=
  ContinuousAt.comp' (f := i) (g := second) (continuous_second h) hi

/-- The third unit varies continuously wherever its defining projection is nonzero. -/
theorem third_family {X : Type} [TopologicalSpace X] {i j : X → O} {x : X}
    (hi : ContinuousAt i x) (hj : ContinuousAt j x) (h : third (i x) (j x) ≠ 0) :
    ContinuousAt (fun t ↦ third (i t) (j t)) x :=
  ContinuousAt.comp' (f := fun t ↦ (i t, j t)) (g := fun p ↦ third p.1 p.2)
    (continuous_third h) (hi.prodMk hj)

/-- Complete two orthogonal imaginary units to a frame. -/
theorem complete_pair {x y : O} (hx : ‖x‖ = 1) (hy : ‖y‖ = 1)
    (hex : ⟪e, x⟫_ℝ = 0) (hey : ⟪e, y⟫_ℝ = 0) (hxy : ⟪x, y⟫_ℝ = 0)
    (ht : third x y ≠ 0) : Frame x y (third x y) := by
  obtain ⟨hn, he, hi, hj⟩ := pair hx hy hex hey hxy
  unfold third at ht ⊢
  exact ⟨hex, hey, orth_normalize (orth_remove he (orth_remove hey
    (orth_remove hex refFrame.ek))), hxy,
    orth_normalize (orth_remove hi (orth_remove hxy (inner_remove hx refK))),
    orth_normalize (orth_remove hj (inner_remove hy _)),
    orth_normalize (inner_remove hn _), hx, hy, unit_normalize ht⟩

/-- Complete a single imaginary unit to a frame. -/
theorem complete {x : O} (hx : ‖x‖ = 1) (hex : ⟪e, x⟫_ℝ = 0)
    (hs : second x ≠ 0) (ht : third x (second x) ≠ 0) :
    Frame x (second x) (third x (second x)) := by
  unfold second at hs ht ⊢
  exact complete_pair hx (unit_normalize hs) hex
    (orth_normalize (orth_remove hex refFrame.ej)) (orth_normalize (inner_remove hx _)) ht

/-- The negative of the first unit can replace it in the reference frame. -/
theorem negate_first : Frame (-refI) refJ refK := by
  refine ⟨?_, refFrame.ej, refFrame.ek, ?_, ?_, refFrame.jk, ?_, ?_, refFrame.nj, refFrame.nk⟩
  · rw [inner_neg_right, refFrame.ei, neg_zero]
  · rw [inner_neg_left, refFrame.ij, neg_zero]
  · rw [inner_neg_left, refFrame.ik, neg_zero]
  · rw [CWOct.neg_mul, inner_neg_left, refFrame.ijk, neg_zero]
  · rw [norm_neg, refFrame.ni]

/-- The negative of the second unit can replace it in the reference frame. -/
theorem negate_second : Frame refI (-refJ) refK := by
  refine ⟨refFrame.ei, ?_, refFrame.ek, ?_, refFrame.ik, ?_, ?_, refFrame.ni, ?_, refFrame.nk⟩
  · rw [inner_neg_right, refFrame.ej, neg_zero]
  · rw [inner_neg_right, refFrame.ij, neg_zero]
  · rw [inner_neg_left, refFrame.jk, neg_zero]
  · rw [CWOct.mul_neg, inner_neg_left, refFrame.ijk, neg_zero]
  · rw [norm_neg, refFrame.nj]

end TopologyByExample.CWGCharts
