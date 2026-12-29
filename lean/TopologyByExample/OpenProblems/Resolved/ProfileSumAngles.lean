/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileSumChars
import Mathlib.Tactic

/-!
# Small partial products control the sum of chords

After replacing some terms by their inverses we can suppose the
imaginary parts are nonnegative. If every partial product belongs to
a small arc at the identity, each multiplication increases the
imaginary part by at least a quarter of the new chord length.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.SummableTests


@[expose] public noncomputable section

open Solutions.CompactAbelian

theorem re_pos_of_len {z : Circle} (h : len z ≤ 1) : 0 ≤ (z : ℂ).re := by
  nlinarith [len_sq z,len_pos z]

theorem re_pos_of_double {z : Circle} (h : 0 ≤ (z : ℂ).re)
    (h' : 0 ≤ ((z ^ 2 : Circle) : ℂ).re) : 0 < (z : ℂ).re := by
  rw [pow_two,Circle.coe_mul,Complex.mul_re] at h'
  rcases h.eq_or_lt with he | he
  · rw [← he] at h'
    have h₁ := unit_sq z
    rw [← he] at h₁
    nlinarith
  exact he

theorem len_pow (z : Circle) (m : ℕ) : len (z ^ m) ≤ m * len z := by
  induction m with
  | zero => simp [len_one]
  | succ m ih =>
    rw [pow_succ,Nat.cast_succ,add_mul,one_mul]
    exact (len_mul _ _).trans (add_le_add_left ih _)

theorem small_power {z : Circle} {m : ℕ} (h : len z ≤ r m) {i : ℕ} (hi : i ≤ m) :
    0 ≤ ((z ^ i : Circle) : ℂ).re := by
  apply re_pos_of_len
  apply (len_pow z i).trans
  have h₁ : (i : ℝ) ≤ m + (1:ℝ) := by
    exact (Nat.cast_le.mpr hi).trans (le_add_of_nonneg_right zero_le_one)
  refine (mul_le_mul h₁ h (len_pos z) (by positivity)).trans ?_
  simp only [r, mul_one_div]
  exact div_le_one_of_le₀ le_rfl (by positivity)

theorem detect (δ : ℝ) (hδ : 0 < δ) :
    ∃ m : ℕ, ∀ z : Circle, (∀ i : ℕ, i ≤ m → 0 ≤ ((z ^ i : Circle) : ℂ).re) → len z ≤ δ := by
  obtain ⟨n,hn⟩ := exists_nat_gt (Real.pi / (2 * δ))
  have hn' : (0 : ℝ) < n := lt_trans (by positivity) hn
  have hn₁ : 1 ≤ n := Nat.one_le_iff_ne_zero.mpr (by exact_mod_cast hn'.ne')
  refine ⟨n * 2,fun z hz => ?_⟩
  have h (j : ℕ) (_ : 1 ≤ j) (hj : j ≤ n) : z ^ j ∈ halfPlane := by
    apply re_pos_of_double (hz j (by omega))
    rw [← pow_mul]
    exact hz _ (by omega)
  refine (norm_sub_one_le_of_pow_mem_halfPlane z hn₁ h).trans ?_
  rw [div_le_iff₀ (by positivity)]
  rw [div_lt_iff₀ (by positivity)] at hn
  linarith

theorem im_lower {z : Circle} (h : 0 ≤ (z : ℂ).im) (h' : len z ≤ 1) :
    len z ≤ 2 * (z : ℂ).im := by
  have h₁ := re_pos_of_len h'
  have h₂ := len_sq z
  have h₃ : (z : ℂ).re ≤ 1 := by linarith [sq_nonneg (len z)]
  have h₄ := mul_nonneg h₁ (sub_nonneg.mpr h₃)
  nlinarith [unit_sq z, sq_nonneg (z : ℂ).im]

theorem increment {a z : Circle} (ha : len a ≤ 1 / 4) (hz : len z ≤ 1)
    (h : 0 ≤ (z : ℂ).im) :
    len z ≤ 4 * (((a * z : Circle) : ℂ).im - (a : ℂ).im) := by
  have h₁ := Complex.abs_im_le_norm (((a : ℂ) - 1) * ((z : ℂ) - 1))
  rw [norm_mul] at h₁
  have h₂ := (abs_le.mp h₁).1
  have h₃ : ((a : ℂ) - 1) * ((z : ℂ) - 1) = (a : ℂ) * z - a - z + 1 := by ring
  rw [h₃,Complex.add_im,Complex.sub_im,Complex.sub_im,Complex.one_im] at h₂
  rw [Circle.coe_mul]
  change -(len a * len z) ≤ _ at h₂
  linarith [im_lower h hz, mul_le_mul_of_nonneg_right ha (len_pos z)]

theorem len_prod (z : ℕ → Circle) (s : Finset ℕ) :
    len (∏ i ∈ s, z i) ≤ ∑ i ∈ s, len (z i) := by
  induction s using Finset.induction_on with
  | empty => simp [len_one]
  | @insert i s hi ih =>
    rw [Finset.prod_insert hi,Finset.sum_insert hi]
    exact (len_mul _ _).trans (add_le_add_right ih _)

theorem sum_bound (z : ℕ → Circle) (h : ∀ i, 0 ≤ (z i : ℂ).im)
    {δ : ℝ} (hδ : δ ≤ 1 / 4) (h' : ∀ s : Finset ℕ, len (∏ i ∈ s, z i) ≤ δ) (s : Finset ℕ) :
    (∑ i ∈ s, len (z i)) ≤ 4 * δ := by
  have hi : (∑ i ∈ s, len (z i)) ≤ 4 * ((∏ i ∈ s, z i : Circle) : ℂ).im := by
    induction s using Finset.induction_on with
    | empty => simp
    | @insert i s hu ih =>
      have hz : len (z i) ≤ 1 := by
        have hh := h' {i}
        simp only [Finset.prod_singleton] at hh
        linarith
      rw [Finset.prod_insert hu,Finset.sum_insert hu,mul_comm (z i)]
      linarith [increment ((h' s).trans hδ) hz (h i)]
  refine hi.trans (mul_le_mul_of_nonneg_left (le_trans ?_ (h' s)) (by norm_num))
  have hb := Complex.abs_im_le_norm (((∏ i ∈ s, z i : Circle) : ℂ) - 1)
  rw [Complex.sub_im,Complex.one_im,sub_zero] at hb
  exact (le_abs_self _).trans hb

end

end TopologyByExample.OpenProblems.Resolved.SummableTests
