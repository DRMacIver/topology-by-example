/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.InnerProductSpace.Adjoint
public import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional

/-!
# Almost central averages of orthogonal projections

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function
open scoped RealInnerProductSpace
namespace TopologyByExample.OpenProblems.Solutions.AffineRotations

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [hComplete : CompleteSpace H]
variable (K : ℕ → Submodule ℝ H) [∀ r, FiniteDimensional ℝ (K r)]
omit hComplete
private noncomputable def off (A : H →L[ℝ] H) (r : ℕ) : H →L[ℝ] H :=
  (1 - (K r).starProjection) * A * (K r).starProjection

private lemma off_mem_next {A : H →L[ℝ] H} (hK : Monotone K)
    (hA : ∀ r, K r ≤ (K (r + 1)).comap A.toLinearMap) (r : ℕ) (x : H) :
    off K A r x ∈ K (r + 1) := by
  change A ((K r).starProjection x) - (K r).starProjection (A ((K r).starProjection x)) ∈ K _
  exact (K _).sub_mem (hA r ((K r).starProjection_apply_mem x))
    (hK (Nat.le_succ r) ((K r).starProjection_apply_mem _))
private lemma off_mem_orth (A : H →L[ℝ] H) (r : ℕ) (x : H) :
    off K A r x ∈ (K r)ᗮ := Submodule.sub_starProjection_mem_orthogonal _
private lemma off_norm_le (A : H →L[ℝ] H) (r : ℕ) : ‖off K A r‖ ≤ ‖A‖ := by
  have h : 1 - (K r).starProjection = (K r)ᗮ.starProjection := by
    apply sub_eq_iff_eq_add.mpr
    rw [add_comm]
    exact (K r).id_eq_sum_starProjection_self_orthogonalComplement
  rw [off,h]
  calc
    _ ≤ ‖(K r)ᗮ.starProjection‖ * ‖A‖ * ‖(K r).starProjection‖ :=
      (norm_mul_le ..).trans (mul_le_mul_of_nonneg_right (norm_mul_le ..) (norm_nonneg _))
    _ ≤ 1 * ‖A‖ * 1 := by
      gcongr
      exacts [(K r)ᗮ.starProjection_norm_le,(K r).starProjection_norm_le]
    _ = _ := by ring

private lemma off_sum_norm {A : H →L[ℝ] H} (hK : Monotone K)
    (hA : ∀ r, K r ≤ (K (r + 1)).comap A.toLinearMap) (N : ℕ) :
    ‖∑ r ∈ Finset.range N, off K A r‖ ≤ Real.sqrt N * ‖A‖ := by
  apply ContinuousLinearMap.opNorm_le_bound _ (by positivity)
  intro x
  change ‖(∑ r ∈ Finset.range N, off K A r) x‖ ≤ _
  rw [sum_apply]
  have horth {i j : ℕ} (hij : i < j) :
      ⟪off K A i x, off K A j x⟫ = 0 :=
    off_mem_orth K A j x _ (hK (by omega : i+1 ≤ j) (off_mem_next K hK hA i x))
  have he (i j : ℕ) (hne : i ≠ j) : ⟪off K A i x, off K A j x⟫ = 0 := by
    rcases lt_or_gt_of_ne hne with hij|hji
    · exact horth hij
    · rw [real_inner_comm]; exact horth hji
  have hsq : ‖∑ r ∈ Finset.range N, off K A r x‖^2 =
      ∑ r ∈ Finset.range N, ‖off K A r x‖^2 := by
    rw [← real_inner_self_eq_norm_sq, sum_inner]
    apply Finset.sum_congr rfl
    intro i hi
    rw [inner_sum, Finset.sum_eq_single_of_mem i hi (fun j _ h => he i j h.symm),
      real_inner_self_eq_norm_sq]
  have hbound : _ ≤ ∑ _r ∈ Finset.range N, (‖A‖*‖x‖)^2 :=
    Finset.sum_le_sum fun r _ => pow_le_pow_left₀ (norm_nonneg _) ((off K A r).le_opNorm x |>.trans
      (mul_le_mul_of_nonneg_right (off_norm_le K A r) (norm_nonneg _))) 2
  simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul] at hbound
  rw [← hsq] at hbound
  have hs := Real.sq_sqrt (Nat.cast_nonneg N : 0 ≤ (N : ℝ))
  apply le_of_sq_le_sq _ (by positivity)
  nlinarith only [hbound, congrArg (fun t : ℝ => t*(‖A‖*‖x‖)^2) hs]

/-- The arithmetic mean of the first `N` projections in an increasing finite-dimensional flag. -/
noncomputable def cutoff (N : ℕ) : H →L[ℝ] H :=
  (N : ℝ)⁻¹ • ∑ r ∈ Finset.range N, (K r).starProjection

lemma cutoff_mem (hK : Monotone K) (N : ℕ) (x : H) : cutoff K N x ∈ K N := by
  change (N : ℝ)⁻¹ • (∑ r ∈ Finset.range N, (K r).starProjection) x ∈ K N
  rw [sum_apply]
  apply (K N).smul_mem
  exact (K N).sum_mem fun r hr => hK (Finset.mem_range.mp hr).le ((K r).starProjection_apply_mem _)

lemma cutoff_fixed (hK : Monotone K) {N : ℕ} (hN : 0 < N) {v : H} (hv : v ∈ K 0) :
    cutoff K N v = v := by
  change (N : ℝ)⁻¹ • (∑ r ∈ Finset.range N, (K r).starProjection) v = v
  rw [sum_apply]
  have hh (r : ℕ) : (K r).starProjection v = v :=
    (K r).starProjection_eq_self_iff.mpr (hK (Nat.zero_le _) hv)
  simp [hh, ← Nat.cast_smul_eq_nsmul ℝ, smul_smul, Nat.ne_of_gt hN]

lemma norm_cutoff_le (N : ℕ) : ‖cutoff K N‖ ≤ 1 := by
  rcases N.eq_zero_or_pos with rfl|hN
  · simp [cutoff]
  rw [cutoff, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
  calc
    _ ≤ (N : ℝ)⁻¹ * ∑ _r ∈ Finset.range N, (1 : ℝ) := by
      gcongr
      exact (norm_sum_le ..).trans (Finset.sum_le_sum (fun r _ => (K r).starProjection_norm_le))
    _ = _ := by simp [Nat.ne_of_gt hN]

include hComplete in
lemma cutoff_selfAdjoint (N : ℕ) : IsSelfAdjoint (cutoff K N) := by
  rw [cutoff]
  apply IsSelfAdjoint.smul (IsSelfAdjoint.all _)
  change star (∑ r ∈ Finset.range N, (K r).starProjection) = _
  simp only [star_sum, (isSelfAdjoint_starProjection _).star_eq]

include hComplete in
lemma cutoff_commutes_approx {A : H →L[ℝ] H} (hK : Monotone K)
    (hA : ∀ r, K r ≤ (K (r + 1)).comap A.toLinearMap)
    (hAt : ∀ r, K r ≤ (K (r + 1)).comap A.adjoint.toLinearMap) (N : ℕ) :
    ‖A * cutoff K N - cutoff K N * A‖ ≤ (N : ℝ)⁻¹ * (2 * Real.sqrt N * ‖A‖) := by
  have he (r : ℕ) : A * (K r).starProjection - (K r).starProjection * A =
      off K A r - star (off K (star A) r) := by
    simp only [off, star_mul, star_sub, star_one, star_star,
      (isSelfAdjoint_starProjection _).star_eq]
    noncomm_ring
  have he' : A * cutoff K N - cutoff K N * A =
      (N : ℝ)⁻¹ • ((∑ r ∈ Finset.range N, off K A r) -
        star (∑ r ∈ Finset.range N, off K (star A) r)) := by
    simp only [cutoff, mul_smul_comm, smul_mul_assoc, ← smul_sub, Finset.mul_sum,
      Finset.sum_mul, ← Finset.sum_sub_distrib, he, star_sum]
  rw [he', norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
  gcongr
  apply (norm_sub_le ..).trans
  change ‖_‖ + ‖ContinuousLinearMap.adjoint (∑ r ∈ Finset.range N, off K (star A) r)‖ ≤ _
  rw [ContinuousLinearMap.adjoint.norm_map]
  have h1 := off_sum_norm K hK hA N
  have h2 := off_sum_norm K hK hAt N
  change ‖∑ r ∈ Finset.range N, off K (star A) r‖ ≤ _ at h2
  rw [show ‖A.adjoint‖ = ‖A‖ from ContinuousLinearMap.adjoint.norm_map _] at h2
  linarith

end TopologyByExample.OpenProblems.Solutions.AffineRotations
