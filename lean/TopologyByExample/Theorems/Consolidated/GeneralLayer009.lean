/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.Consolidated.GeneralLayer022

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer009`

DAG-level domain-clustered bundle of 1 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp1487/Density.lean
section _Consolidated_001

/-!
# Every nonzero cyclic subgroup is dense for the norm `normN`

`exists_normN_zsmul_sub_lt`: for `t ≠ 0`, every real `s` and every `ε > 0` there is an integer
`k` with `normN (k t - s) < ε`.

We reduce to `t > 0` and `s ∈ [0, t]`, and choose a stage `n ≥ 3` with `t ∈ [T n⁻¹, T n]` and
`ε n ≤ ε`. The uniform bound of stage `n` gives `k ≤ K n` and an index `j₀` such that
`‖(k t - s) c‖ < ε n / 4` at every atom `c` of stage `n` other than `c n j₀`; that atom has
weight `2⁻ⁿ ≤ ε n / 2`, so `D n (k t - s) ≤ ε n / 2`. As `|k t - s| ≤ (K n + 1) T n`, the error
`|normN (k t - s) - D n (k t - s)| ≤ 4 |k t - s| η (n + 1)` is at most `ε n / 3` by the choice
of `η (n + 1)`.

This file is part of our own argument for Open Problem 1.4.4 of Arhangel'skii and Tkachenko
(see `TopologyByExample.OpenProblems.Solutions.TbeOp1487`); it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1487

/-- `2 (n + 1) ≤ 2 ⁿ` for `n ≥ 3`. -/
theorem two_mul_succ_le_two_pow {n : ℕ} (hn : 3 ≤ n) : 2 * (n + 1) ≤ 2 ^ n := by
  induction n, hn using Nat.le_induction with
  | base => norm_num
  | succ n hn ih => rw [pow_succ]; omega

/-- The density statement for `t > 0` and `s ∈ [0, t]`, with a natural number `k`. -/
theorem exists_normN_sub_lt_of_pos {t : ℝ} (ht : 0 < t) {s : ℝ} (hs0 : 0 ≤ s) (hst : s ≤ t)
    {ε : ℝ} (hε : 0 < ε) : ∃ k : ℕ, normN (k * t - s) < ε := by
  set n : ℕ := ⌈t⌉₊ + ⌈t⁻¹⌉₊ + ⌈ε⁻¹⌉₊ + 3 with hn_def
  have hn3 : 3 ≤ n := by omega
  have hnR : (n : ℝ) = ⌈t⌉₊ + ⌈t⁻¹⌉₊ + ⌈ε⁻¹⌉₊ + 3 := by rw [hn_def]; push_cast; ring
  have h1 := Nat.le_ceil t
  have h2 := Nat.le_ceil t⁻¹
  have h3 := Nat.le_ceil ε⁻¹
  have hc1 : (0 : ℝ) ≤ ⌈t⌉₊ := Nat.cast_nonneg _
  have hc2 : (0 : ℝ) ≤ ⌈t⁻¹⌉₊ := Nat.cast_nonneg _
  have hc3 : (0 : ℝ) ≤ ⌈ε⁻¹⌉₊ := Nat.cast_nonneg _
  have htT : t ≤ boxT n := by unfold boxT; linarith
  have htT' : (boxT n)⁻¹ ≤ t := by
    rw [inv_le_comm₀ (boxT_pos n) ht]
    unfold boxT; linarith
  have heps : eps n ≤ ε := by
    unfold eps
    rw [div_le_iff₀ (by positivity), ← div_le_iff₀' hε, one_div]
    linarith
  obtain ⟨k, hk, j₀, hj⟩ := (stage n).K_spec t ⟨htT', htT⟩ s ⟨hs0, hst.trans htT⟩
  refine ⟨k, ?_⟩
  set y : ℝ := k * t - s with hy
  -- the average at stage `n`
  have hD : D n y ≤ eps n / 2 := by
    have hsum : ∑ j, circNorm (y * atom n j) ≤
        ∑ j : Fin (2 ^ n), (eps n / 4 + if j = j₀ then 1 / 2 else 0) := by
      refine Finset.sum_le_sum fun j _ ↦ ?_
      by_cases hjj : j = j₀
      · simp only [hjj, ite_true]
        linarith [circNorm_le_half (y * atom n j₀), eps_pos n]
      · simp only [hjj, ite_false, add_zero]
        exact (hj j hjj).le
    rw [Finset.sum_add_distrib, Finset.sum_ite_eq' Finset.univ j₀,
      ite_eq_left_iff.mpr (fun h ↦ absurd (Finset.mem_univ _) h), Finset.sum_const,
      Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at hsum
    have hpow : (2 : ℝ) * (n + 1) ≤ 2 ^ n := by exact_mod_cast two_mul_succ_le_two_pow hn3
    have h2n : (0 : ℝ) < 2 ^ n := by positivity
    rw [D]
    calc ((2 : ℝ) ^ n)⁻¹ * ∑ j, circNorm (y * atom n j)
        ≤ ((2 : ℝ) ^ n)⁻¹ * ((2 : ℝ) ^ n * (eps n / 4) + 1 / 2) := by
          gcongr
          push_cast at hsum
          exact hsum
      _ = eps n / 4 + ((2 : ℝ) ^ n)⁻¹ / 2 := by field_simp
      _ ≤ eps n / 4 + eps n / 4 := by
          have : ((2 : ℝ) ^ n)⁻¹ / 2 ≤ eps n / 4 := by
            have hi : ((2 : ℝ) ^ n)⁻¹ ≤ (2 * ((n : ℝ) + 1))⁻¹ := inv_anti₀ (by positivity) hpow
            unfold eps
            calc ((2 : ℝ) ^ n)⁻¹ / 2 ≤ (2 * ((n : ℝ) + 1))⁻¹ / 2 := by gcongr
              _ = 1 / ((n : ℝ) + 1) / 4 := by field_simp; ring
          linarith
      _ = eps n / 2 := by ring
  -- the size of `y`
  have hyb : |y| ≤ ((stage n).K + 1) * boxT n := by
    have hkK : (k : ℝ) ≤ (stage n).K := by exact_mod_cast hk
    have hk0 : (0 : ℝ) ≤ k := Nat.cast_nonneg _
    rw [abs_le]
    constructor <;> nlinarith [boxT_pos n]
  have htail := abs_normN_sub_D_le n y
  have hsc := scale_succ_le_eps n
  have hK : (0 : ℝ) < ((stage n).K + 1) * boxT n := mul_pos (by positivity) (boxT_pos n)
  have hsc' : 4 * |y| * scale (n + 1) ≤ eps n / 3 := by
    rw [le_div_iff₀ (by rw [mul_assoc]; exact mul_pos (by norm_num) hK)] at hsc
    have := scale_pos (n + 1)
    have h4 : 4 * |y| * scale (n + 1) ≤ 4 * (((stage n).K + 1) * boxT n) * scale (n + 1) := by
      gcongr
    nlinarith
  rw [abs_le] at htail
  linarith [eps_pos n]

/-- **Density of cyclic subgroups.** For `t ≠ 0`, every real `s` and `ε > 0` there is an
integer `k` with `normN (k t - s) < ε`. -/
theorem exists_normN_zsmul_sub_lt {t : ℝ} (ht : t ≠ 0) (s : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ k : ℤ, normN (k * t - s) < ε := by
  have pos : ∀ t : ℝ, 0 < t → ∃ k : ℤ, normN (k * t - s) < ε := by
    intro t ht
    have hf0 := Int.fract_nonneg (s / t)
    have hf1 := Int.fract_lt_one (s / t)
    obtain ⟨k, hk⟩ := exists_normN_sub_lt_of_pos ht (s := Int.fract (s / t) * t)
      (mul_nonneg hf0 ht.le) (by nlinarith) hε
    refine ⟨k + ⌊s / t⌋, ?_⟩
    convert hk using 2
    rw [Int.fract]
    push_cast
    field_simp
    ring
  rcases ht.lt_or_gt with hneg | hpos
  · obtain ⟨k, hk⟩ := pos (-t) (neg_pos.mpr hneg)
    exact ⟨-k, by convert hk using 2; push_cast; ring⟩
  · exact pos t hpos

end TopologyByExample.OpenProblems.Solutions.TbeOp1487

end

end _Consolidated_001
