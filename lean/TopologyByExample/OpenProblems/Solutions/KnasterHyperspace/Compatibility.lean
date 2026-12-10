/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.ReadArc
public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.Intervals

/-!
# Compatibility of height and angle

If the height and radius are positive, the continuum is a ray interval. Its first point gives
the phase required by the reconstruction formula.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologyByExample Set Topology Filter Function
open scoped NNReal unitInterval
namespace TopologyByExample.OpenProblems.Solutions.Knaster54.SpiralSquare
open Winding (Phase S)
noncomputable section

/-- The spiral ray in the space parametrized by height and phase, indexed by nonnegative real
time. -/
def sray (t : ℝ≥0) : S := Winding.ray t t.coe_nonneg

lemma sray_cont : Continuous sray := closedEmbedding_fromSpiral.isEmbedding.continuous_iff.mpr
  (by
    apply continuous_ray.congr
    intro t
    change ray t = fromSpiral (Winding.ray t _)
    rw [fromSpiral_ray]
    exact congrArg ray (NNReal.eq rfl))

/-- The subcontinuum traced out over the closed parameter interval from `a` to `b`. -/
def segment (a b : ℝ≥0) (hab : a ≤ b) : Hyp S :=
  let K := sray '' Icc a b
  let hc := isCompact_Icc.image sray_cont
  ⟨⟨K, hc.isClosed, (nonempty_Icc.mpr hab).image _⟩, hc,
    (isConnected_Icc hab).image _ sray_cont.continuousOn⟩

lemma embed_segment (a b : ℝ≥0) (hab : a ≤ b) :
    (embedHyp (segment a b hab)).val.val = ray '' Icc a b := by
  change fromSpiral '' (sray '' Icc a b) = _
  rw [image_image]
  exact image_congr (fun _ _ => fromSpiral_ray ..)

lemma angle_segment (a b : ℝ≥0) (hab : a ≤ b) :
    (P (embedHyp (segment a b hab))).val.val =
      arc ((a : ℝ) / (2 * Real.pi)) ((b : ℝ) / (2 * Real.pi)) := by
  rw [P_emb]
  change angle '' (sray '' Icc a b) = _
  rw [image_image]
  have hτ : 0 < 2 * Real.pi := by positivity
  ext u
  constructor
  · rintro ⟨t, ht, rfl⟩
    refine ⟨(t : ℝ) / (2 * Real.pi),
      ⟨div_le_div_of_nonneg_right ht.1 hτ.le, div_le_div_of_nonneg_right ht.2 hτ.le⟩, ?_⟩
    exact (turns_coe t).symm
  · rintro ⟨t, ht, rfl⟩
    have ht0 : 0 ≤ t * (2 * Real.pi) := (a.coe_nonneg.trans ((div_le_iff₀ hτ).mp ht.1))
    let v : ℝ≥0 := ⟨t * (2 * Real.pi), ht0⟩
    refine ⟨v, ⟨(div_le_iff₀ hτ).mp ht.1, (le_div_iff₀ hτ).mp ht.2⟩, ?_⟩
    change turns ((t * (2 * Real.pi) : ℝ) : Phase) = _
    rw [turns_coe, turn, mul_div_cancel_right₀ _ hτ.ne']

/-! ### Recovering the phase from the height -/

/-- A subcontinuum of positive maximum height with a proper projected arc is a bounded spiral
interval. The initial angle of that arc is the phase of the interval's point of maximum height.
-/
lemma positive_angle_relation (K : {K : Hyp X | R K ≠ 0}) (hp : 0 < high K.val) :
    A K = (((high K.val)⁻¹ - 1 : ℝ) : Phase) := by
  have hmiss (hc : limitCircle ⊆ K.val.val.val) := K.property (R_of_full (P_full _ hc))
  obtain ⟨a, b, hab, hint⟩ := pos_not_full_interval hp hmiss
  have heK : K.val = embedHyp (segment a b hab) :=
    Subtype.ext (Subtype.ext (hint.trans (embed_segment ..).symm))
  have hval := angle_segment a b hab
  rw [← heK] at hval
  let l := (a : ℝ) / (2 * Real.pi)
  let u := (b : ℝ) / (2 * Real.pi)
  have hlu : l ≤ u := div_le_div_of_nonneg_right hab (by positivity)
  have hshort : u < l + 1 := by
    by_contra! h
    have he : (P K.val).val.val = univ := by
      apply eq_univ_of_univ_subset
      rw [hval, ← param_full l, param_val]
      exact image_mono (Icc_subset_Icc le_rfl h)
    exact K.property ((radius_zero_iff _).mpr he)
  let v : unitInterval := ⟨u - l, sub_nonneg.mpr hlu, by linarith⟩
  have he : P K.val = param ((l : C), v) := by
    apply Subtype.ext
    apply Subtype.ext
    rw [hval, param_val]
    change arc l u = arc l (l + (u - l))
    rw [add_sub_cancel]
  have HA := A_of_param (K := K) he
  change A K = turns.symm (l : C) at HA
  rw [HA, high_ray_interval hab hint, inv_inv, add_sub_cancel_right]
  apply turns.injective
  rw [turns.apply_symm_apply, turns_coe]
  rfl

end
end TopologyByExample.OpenProblems.Solutions.Knaster54.SpiralSquare
