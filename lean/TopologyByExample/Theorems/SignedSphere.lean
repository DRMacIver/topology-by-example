/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SignedOrder

/-!
# Antipodal triangulation of a sphere

Normalize signed coordinates to Euclidean norm one. The inverse
normalization divides by the sum of the absolute coordinates. The
antipodal map corresponds to the order involution reversing signs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Metric

namespace TopologyByExample.McCord.Signed

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

local notation "E" => EuclideanSpace ℝ ι

omit [LinearOrder ι] in
private theorem abs_smul (a : ℝ) (ha : 0 ≤ a) (x : E) :
    ∑ i, |(a • x) i| = a * ∑ i, |x i| := by
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  change |a * x i| = _
  rw [abs_mul, abs_of_nonneg ha]

theorem norm_vector_ne (w : Realization (Signed ι)) : ‖vector w‖ ≠ 0 := by
  rw [norm_ne_zero_iff]
  intro h
  have he := sum_abs_vector w
  simp [h] at he

/-- Normalize to the round sphere. -/
def normalize (w : Realization (Signed ι)) : sphere (0 : E) 1 :=
  ⟨‖vector w‖⁻¹ • vector w, by
    rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm,
      inv_mul_cancel₀ (norm_vector_ne w)]⟩

theorem continuous_normalize : Continuous (normalize (ι := ι)) :=
  ((continuous_vector.norm.inv₀ norm_vector_ne).smul continuous_vector).subtype_mk _

private theorem recover (w : Realization (Signed ι)) :
    (∑ i, |(normalize w).val i|)⁻¹ • (normalize w).val = vector w := by
  change (∑ i, |(‖vector w‖⁻¹ • vector w) i|)⁻¹ • (‖vector w‖⁻¹ • vector w) = _
  rw [abs_smul _ (inv_nonneg.mpr (norm_nonneg _)), sum_abs_vector, mul_one, inv_inv,
    smul_smul, mul_inv_cancel₀ (norm_vector_ne _), one_smul]

theorem normalize_injective : Function.Injective (normalize (ι := ι)) := by
  intro w z h
  apply vector_injective
  rw [← recover w, ← recover z, h]

theorem normalize_surjective : Function.Surjective (normalize (ι := ι)) := by
  intro x
  have hn := mem_sphere_zero_iff_norm.mp x.property
  have hn' : x.val ≠ 0 := norm_ne_zero_iff.mp (hn.trans_ne one_ne_zero)
  have hex : ∃ i, x.val i ≠ 0 := by
    by_contra! hz
    exact hn' (by ext i; exact hz i)
  obtain ⟨i, hi⟩ := hex
  let a := ∑ i, |x.val i|
  have ha : 0 < a := Finset.sum_pos' (fun j _ ↦ abs_nonneg _)
    ⟨i, Finset.mem_univ _, abs_pos.mpr hi⟩
  obtain ⟨w, hw⟩ := of_vector (a⁻¹ • x.val) (by
    rw [abs_smul _ (inv_pos.mpr ha).le]
    exact inv_mul_cancel₀ ha.ne')
  refine ⟨w, Subtype.ext ?_⟩
  change ‖vector w‖⁻¹ • vector w = _
  rw [hw, norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr ha), hn, mul_one, inv_inv,
    smul_smul, mul_inv_cancel₀ ha.ne', one_smul]

/-- The order of signed coordinates triangulates the round unit sphere. -/
def sphereHomeomorph (ι : Type*) [Fintype ι] [LinearOrder ι] :
    Realization (Signed ι) ≃ₜ sphere (0 : EuclideanSpace ℝ ι) 1 := by
  have : CompactSpace (Realization (Signed ι)) := compactSpace_realization
  exact Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective normalize
    ⟨normalize_injective, normalize_surjective⟩) continuous_normalize

/-- The sign reversal corresponds to the antipodal map. -/
theorem sphereHomeomorph_flip (w : Realization (Signed ι)) :
    (sphereHomeomorph ι (Realization.map (flip (ι := ι)) w)).val =
      -(sphereHomeomorph ι w).val := by
  change ‖vector _‖⁻¹ • vector _ = -(‖vector w‖⁻¹ • vector w)
  rw [vector_flip, norm_neg, smul_neg]

end TopologyByExample.McCord.Signed
