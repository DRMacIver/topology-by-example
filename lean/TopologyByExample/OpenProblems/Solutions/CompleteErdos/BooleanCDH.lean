/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.UniformCDH
public import TopologyByExample.OpenProblems.Solutions.CompleteErdos.BooleanModel

/-!
# Countable dense homogeneity of the Boolean ℓ² model

A cylinder defined by finitely many coordinates is uniformly separated from its
complement. A flip between two nearby points of the cylinder fixes its defining
coordinates and moves each point through the distance between the chosen points.
Restricting the flip to that cylinder therefore gives the small, uniformly continuous
perturbations needed for back-and-forth.

This file was written by Codex (OpenAI's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped ENNReal

namespace TopologyByExample.BooleanErdosModel

private theorem amplitude_le_dist_of_coord_ne {x y : BooleanErdosModel} {i : ℕ}
    (h : x.val i ≠ y.val i) : amplitude i ≤ dist x y := by
  have hcoord : ‖(x.val - y.val) i‖ = amplitude i := by
    change ‖x.val i - y.val i‖ = amplitude i
    rcases x.property i with hx | hx <;> rcases y.property i with hy | hy <;>
      simp_all [Real.norm_eq_abs, abs_of_pos (amplitude_pos i)]
  rw [Subtype.dist_eq, dist_eq_norm, ← hcoord]
  exact lp.norm_apply_le_norm (by norm_num) _ _

private theorem sep_of_coord_ne {x y : BooleanErdosModel} {M i : ℕ}
    (hi : i ≤ M) (h : x.val i ≠ y.val i) : (1 : ℝ) / (↑M + 1) ≤ dist x y := by
  apply le_trans _ (amplitude_le_dist_of_coord_ne h)
  unfold amplitude
  push_cast
  apply one_div_le_one_div_of_le (by positivity)
  have hle : ((Nat.unpair i).1 : ℝ) ≤ (M : ℝ) := by
    exact_mod_cast (Nat.unpair_left_le i).trans hi
  linarith

private theorem dist_flip_self_le (x y z : BooleanErdosModel) :
    dist (flip x y z) z ≤ dist x y := by
  simp only [Subtype.dist_eq, dist_eq_norm]
  apply lp.norm_mono (by norm_num)
  intro i
  simp only [lp.coeFn_sub, Pi.sub_apply, Real.norm_eq_abs]
  by_cases h : x.val i = y.val i
  · rw [flip_apply_eq h, sub_self]
    simp
  · rw [flip_apply_of_ne h]
    rcases x.property i with hx | hx <;> rcases y.property i with hy | hy <;>
      rcases z.property i with hz | hz <;>
      simp_all [abs_of_pos (amplitude_pos i)]

private theorem uniformExtensions : PolishSpaces.UniformCDHExtensions BooleanErdosModel := by
  classical
  intro H hH hHinv A D hDd a haA ε hε
  let x₀ := H a
  let B := A.image H
  have hx₀B : x₀ ∉ B := by
    intro hx
    obtain ⟨w, hw, heq⟩ := Finset.mem_image.mp hx
    exact haA (H.injective heq ▸ hw)
  have hdiff : ∀ y ∈ B, ∃ n, y.val n ≠ x₀.val n := fun y hy ↦ by
    by_contra hall
    push Not at hall
    exact hx₀B (Subtype.ext (lp.ext (funext hall)) ▸ hy)
  let M : ℕ := B.sup fun y ↦ if h : y ∈ B then (hdiff y h).choose else 0
  let U : Set BooleanErdosModel := {z | ∀ i ≤ M, z.val i = x₀.val i}
  let gap : ℝ := 1 / (↑M + 1)
  have hgap : 0 < gap := by dsimp [gap]; positivity
  have hU_sep {z₁ z₂ : BooleanErdosModel} (hd : dist z₁ z₂ < gap) :
      z₁ ∈ U ↔ z₂ ∈ U := by
    have heq : ∀ i ≤ M, z₁.val i = z₂.val i := fun i hi ↦
      not_not.mp fun h ↦ (not_le_of_gt hd) (sep_of_coord_ne hi h)
    exact ⟨fun hz i hi ↦ (heq i hi).symm.trans (hz i hi),
      fun hz i hi ↦ (heq i hi).trans (hz i hi)⟩
  have hx₀U : x₀ ∈ U := fun _ _ ↦ rfl
  obtain ⟨δ, hδpos, hδ⟩ := Metric.uniformContinuous_iff.mp hHinv ε hε
  let r : ℝ := min (min ε δ) gap
  have hr : 0 < r := lt_min (lt_min hε hδpos) hgap
  obtain ⟨b, hbBall, hbD⟩ :=
    hDd.inter_open_nonempty (Metric.ball x₀ r) Metric.isOpen_ball
      ⟨x₀, Metric.mem_ball_self hr⟩
  have hbd : dist b x₀ < r := Metric.mem_ball.mp hbBall
  have hbU : b ∈ U := (hU_sep (hbd.trans_le (min_le_right _ _))).mpr hx₀U
  have hflip_mem {z : BooleanErdosModel} (hz : z ∈ U) : flip x₀ b z ∈ U :=
    fun i hi ↦ (flip_apply_eq (hbU i hi).symm).trans (hz i hi)
  let f (z : BooleanErdosModel) := if z ∈ U then flip x₀ b z else z
  have hf_involutive : Function.Involutive f := by
    intro z
    by_cases hz : z ∈ U
    · simp [f, hz, hflip_mem hz, flip_flip]
    · simp [f, hz]
  have hf_uc : UniformContinuous f := by
    rw [Metric.uniformContinuous_iff]
    intro η hη
    refine ⟨min η gap, lt_min hη hgap, fun z₁ z₂ hd ↦ ?_⟩
    have hiff := hU_sep (hd.trans_le (min_le_right _ _))
    have hη' := hd.trans_le (min_le_left _ _)
    by_cases h₁ : z₁ ∈ U
    · simpa only [f, h₁, hiff.mp h₁, ite_true, (flip_isometry x₀ b).dist_eq] using hη'
    · have h₂ : z₂ ∉ U := fun hz ↦ h₁ (hiff.mpr hz)
      simpa only [f, ite_eq_right h₁, ite_eq_right h₂] using hη'
  let h : BooleanErdosModel ≃ₜ BooleanErdosModel :=
    { toFun := f
      invFun := f
      left_inv := hf_involutive
      right_inv := hf_involutive
      continuous_toFun := hf_uc.continuous
      continuous_invFun := hf_uc.continuous }
  have hf_dist (z : BooleanErdosModel) : dist (f z) z < r := by
    by_cases hz : z ∈ U
    · rw [show f z = flip x₀ b z by simp [f, hz]]
      exact (dist_flip_self_le x₀ b z).trans_lt ((dist_comm x₀ b).symm ▸ hbd)
    · simpa [f, hz] using hr
  refine ⟨H.trans h, b, hf_uc.comp hH, hHinv.comp hf_uc, hbD, ?_, ?_, ?_, ?_⟩
  · change f x₀ = b
    simp [f, hx₀U, flip_left]
  · intro z hz
    have hzB : H z ∈ B := Finset.mem_image_of_mem H hz
    have hzU : H z ∉ U := by
      intro hU
      have hi : (hdiff (H z) hzB).choose ≤ M := by
        have hle := Finset.le_sup
          (f := fun y ↦ if h : y ∈ B then (hdiff y h).choose else 0) hzB
        simpa [hzB] using hle
      exact (hdiff (H z) hzB).choose_spec (hU _ hi)
    change f (H z) = H z
    simp [f, hzU]
  · intro z
    exact (hf_dist (H z)).trans_le ((min_le_left _ _).trans (min_le_left _ _))
  · intro z
    exact hδ ((hf_dist z).trans_le ((min_le_left _ _).trans (min_le_right _ _)))

/-- The Boolean coordinate model is countable dense homogeneous. -/
theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace BooleanErdosModel := by
  let : Nonempty BooleanErdosModel := ⟨⟨0, fun _ ↦ Or.inl rfl⟩⟩
  exact PolishSpaces.cdh_of_uniformExtensions uniformExtensions

end TopologyByExample.BooleanErdosModel
