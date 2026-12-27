/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Asplund.Binary

/-!
# Rosenthal spaces and bounded interpolation

An isomorphic copy of ℓ¹ can be detected by interpolating finite binary
patterns on a bounded sequence using functionals of uniformly bounded
norm. In particular every Asplund space is Rosenthal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A sequence is equivalent to the usual ℓ¹ basis if all its finite
linear combinations satisfy the same two-sided bounds. -/
def IsL1Basis (e : ℕ → E) : Prop :=
  ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ n (a : Fin n → ℝ),
    c * ∑ i, |a i| ≤ ‖∑ i, a i • e i.val‖ ∧ ‖∑ i, a i • e i.val‖ ≤ C * ∑ i, |a i|

/-- A Rosenthal space contains no isomorphic copy of ℓ¹. -/
def IsRosenthal (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] : Prop :=
  ¬ ∃ e : ℕ → E, IsL1Basis e

/-- A sequence admits uniformly bounded interpolation if every finite
set of binary data extends to a linear functional of uniformly bounded norm. -/
def HasBinaryInterpolation (e : ℕ → E) : Prop :=
  ∃ C : ℝ, ∀ t : ℕ → ℝ, (∀ i, t i = 0 ∨ t i = 1) →
    ∀ F : Finset ℕ, ∃ f : StrongDual ℝ E, ‖f‖ ≤ C ∧ ∀ i ∈ F, f (e i) = t i

/-- The upper ℓ¹ bound on a sequence bounds the individual vectors. -/
theorem IsL1Basis.bounded {e : ℕ → E} (h : IsL1Basis e) :
    ∃ R : ℝ, ∀ i, ‖e i‖ ≤ R := by
  obtain ⟨_, C, _, _, h⟩ := h
  refine ⟨C, fun i ↦ ?_⟩
  let j : Fin (i + 1) := ⟨i, i.lt_succ_self⟩
  simpa [ite_smul, apply_ite abs, j] using (h (i + 1) fun k ↦ if k = j then 1 else 0).2

/-- A lower ℓ¹ bound on a finite family gives interpolation for arbitrary
data in the unit interval, with a uniform estimate on the dual norm. -/
theorem exists_interpolant_of_lower_bound {n : ℕ} (x : Fin n → E)
    {c : ℝ} (hc : 0 < c) (hl : ∀ a : Fin n → ℝ, c * ∑ i, |a i| ≤ ‖∑ i, a i • x i‖)
    (t : Fin n → ℝ) (ht : ∀ i, |t i| ≤ 1) :
    ∃ f : StrongDual ℝ E, ‖f‖ ≤ c⁻¹ ∧ ∀ i, f (x i) = t i := by
  let L : (Fin n → ℝ) →ₗ[ℝ] E :=
    { toFun a := ∑ i, a i • x i
      map_add' a b := by simp [add_smul, Finset.sum_add_distrib]
      map_smul' r a := by simp [Finset.smul_sum, smul_smul] }
  have hi : Injective L := by
    refine (injective_iff_map_eq_zero L).mpr fun a ha ↦ ?_
    have h : c * ∑ i, |a i| ≤ ‖L a‖ := hl a
    rw [ha, norm_zero] at h
    have hz : ∑ i, |a i| ≤ 0 := nonpos_of_mul_nonpos_right h hc
    ext i
    exact abs_nonpos_iff.mp ((Finset.single_le_sum
      (f := fun j ↦ |a j|) (fun _ _ ↦ abs_nonneg _) (Finset.mem_univ i)).trans hz)
  let B := LinearEquiv.ofInjective L hi
  let T : (Fin n → ℝ) →ₗ[ℝ] ℝ :=
    { toFun a := ∑ i, a i * t i
      map_add' a b := by simp [add_mul, Finset.sum_add_distrib]
      map_smul' r a := by simp [Finset.mul_sum, mul_assoc] }
  let U := T.comp B.symm.toLinearMap
  have hu (y : LinearMap.range L) : ‖U y‖ ≤ c⁻¹ * ‖y‖ := by
    obtain ⟨a, rfl⟩ := B.surjective y
    change ‖T (B.symm (B a))‖ ≤ _
    rw [B.symm_apply_apply]
    calc
      _ ≤ ∑ i, ‖a i * t i‖ := norm_sum_le _ _
      _ ≤ ∑ i, |a i| := Finset.sum_le_sum fun i _ ↦ by
        rw [Real.norm_eq_abs, abs_mul]
        exact mul_le_of_le_one_right (abs_nonneg _) (ht i)
      _ ≤ _ := (le_inv_mul_iff₀ hc).mpr (hl a)
  obtain ⟨f, he, hn⟩ := exists_extension_norm_eq (LinearMap.range L) (U.mkContinuous c⁻¹ hu)
  refine ⟨f, hn.le.trans (U.mkContinuous_norm_le (by positivity) hu), fun i ↦ ?_⟩
  let a (j : Fin n) : ℝ := if j = i then 1 else 0
  have h := he (B a)
  change f (L a) = T (B.symm (B a)) at h
  rw [B.symm_apply_apply] at h
  simpa [L, T, a, ite_smul, ite_mul] using h

/-- A sequence equivalent to the ℓ¹ basis admits uniformly bounded binary
interpolation. -/
theorem IsL1Basis.hasBinaryInterpolation {e : ℕ → E} (h : IsL1Basis e) :
    HasBinaryInterpolation e := by
  obtain ⟨c, _, hc, _, h⟩ := h
  refine ⟨c⁻¹, fun t ht F ↦ ?_⟩
  let n := F.sup id + 1
  obtain ⟨f, hf, he⟩ := exists_interpolant_of_lower_bound (fun i : Fin n ↦ e i.val)
    hc (fun a ↦ (h n a).1) (fun i ↦ t i.val) (fun i ↦ by
      rcases ht i.val with h | h <;> simp [h])
  exact ⟨f, hf, fun i hi ↦ he ⟨i, Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)⟩⟩

/-- Interpolants for the signs of coefficients detect the lower ℓ¹ bound. -/
theorem HasBinaryInterpolation.isL1Basis {e : ℕ → E} (h : HasBinaryInterpolation e)
    {R : ℝ} (hR : ∀ i, ‖e i‖ ≤ R) : IsL1Basis e := by
  obtain ⟨C, h⟩ := h
  let M := 2 * |C| + 1
  have hm : 0 < M := by unfold M; positivity
  refine ⟨M⁻¹, |R| + 1, by positivity, by positivity, fun n a ↦ ⟨?_, ?_⟩⟩
  · let t (i : ℕ) : ℝ := if hi : i < n then if 0 ≤ a ⟨i, hi⟩ then 1 else 0 else 0
    have ht (i : ℕ) : t i = 0 ∨ t i = 1 := by unfold t; split_ifs <;> simp
    obtain ⟨f, hf, he⟩ := h t ht (Finset.range n)
    obtain ⟨g, hg, hd⟩ := h (fun i ↦ 1 - t i) (fun i ↦ by
      rcases ht i with hi | hi <;> simp [hi]) (Finset.range n)
    have heq : ∑ i, |a i| = (f - g) (∑ i, a i • e i.val) := by
      rw [map_sum]
      refine Finset.sum_congr rfl fun i _ ↦ ?_
      rw [map_smul, sub_apply, he _ (Finset.mem_range.mpr i.isLt),
        hd _ (Finset.mem_range.mpr i.isLt), smul_eq_mul]
      simp only [t, dite_eq_left i.isLt]
      split_ifs with hi
      · simp [abs_of_nonneg hi]
      · simp [abs_of_neg (not_le.mp hi)]
    rw [inv_mul_le_iff₀ hm, heq]
    exact (le_abs_self _).trans ((f - g).le_of_opNorm_le
      ((norm_sub_le _ _).trans (by unfold M; linarith [le_abs_self C])) _)
  · rw [Finset.mul_sum]
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ ↦ ?_)
    rw [norm_smul, Real.norm_eq_abs, mul_comm]
    exact mul_le_mul_of_nonneg_right ((hR _).trans (by linarith [le_abs_self R])) (abs_nonneg _)

/-- Binary interpolation characterizes isomorphic copies of ℓ¹. -/
theorem isL1Basis_iff {e : ℕ → E} :
    IsL1Basis e ↔ (∃ R : ℝ, ∀ i, ‖e i‖ ≤ R) ∧ HasBinaryInterpolation e := by
  refine ⟨fun h ↦ ⟨h.bounded, h.hasBinaryInterpolation⟩, ?_⟩
  rintro ⟨⟨_, hR⟩, h⟩
  exact h.isL1Basis hR

/-- Every Asplund space is Rosenthal. -/
theorem IsAsplund.isRosenthal (h : IsAsplund E) : IsRosenthal E := by
  rintro ⟨e, he⟩
  obtain ⟨⟨_, hR⟩, C, hC⟩ := isL1Basis_iff.mp he
  exact not_isAsplund_of_binary_interpolation e hR C hC h

end TopologyByExample.Banach
