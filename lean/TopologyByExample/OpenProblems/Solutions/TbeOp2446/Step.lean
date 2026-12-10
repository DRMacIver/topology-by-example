/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2446.Subgroup

/-!
# One block of the block-sum construction

Let `S` be the subgroup of `ℕ →ᵇ UnitAddCircle` attached to `u`, assume `S` uncountable and
`|u n|` unbounded, and let `0 < e < η / 2`, `η ≤ 1 / 8`. Given an index `b`, we produce
`g ∈ S` and `b' > b` with `‖g‖ ≤ 2η`, all coordinates of index `< b` or `≥ b'` of norm `< e`,
and some coordinate of index in `[b, b')` of norm `> η / 2`.

Take `M = ∑_{k < b} |coef u k|` and `n'` with `L = |u n'| > max(1, 2η(M + 1) / e)`, and a
nonzero `z ∈ S` with `‖z‖ = ν < min(η, 1 / (2L))`. Then `L‖z 0‖ = ‖z (n' + 1)‖ ≤ ν`. With
`K = ⌈η / ν⌉`, the element `g = K • z` has `η ≤ Kν < 2η` and every coordinate multiplied
exactly by `K`, so `‖g 0‖ < 2η / L < e / (M + 1)`, which bounds the first `b` coordinates by
`e`; a coordinate of `z` of norm `> ν / 2` gives a coordinate of `g` of norm `> η / 2`; and the
tail bound holds since `g k → 0`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology BoundedContinuousFunction

namespace TopologyByExample.CharacterizedFSigma

/-- One block of the construction. -/
theorem exists_step {u : ℕ → ℤ}
    (hS : ¬ (seqSubgroup u : Set (ℕ →ᵇ UnitAddCircle)).Countable)
    (hunb : ∀ B : ℝ, ∃ n, B < |(u n : ℝ)|) {η e : ℝ} (hη : 0 < η) (hη8 : η ≤ 1 / 8)
    (he : 0 < e) (heη : e < η / 2) (b : ℕ) :
    ∃ g ∈ seqSubgroup u, ∃ b', b < b' ∧ ‖g‖ ≤ 2 * η ∧ (∀ k < b, ‖g k‖ < e) ∧
      (∀ k, b' ≤ k → ‖g k‖ < e) ∧ ∃ k, b ≤ k ∧ k < b' ∧ η / 2 < ‖g k‖ := by
  set M : ℝ := ∑ k ∈ Finset.range b, |(coef u k : ℝ)| with hMdef
  have hM0 : 0 ≤ M := Finset.sum_nonneg fun _ _ => abs_nonneg _
  obtain ⟨n', hn'⟩ := hunb (max 1 (2 * η * (M + 1) / e))
  set L : ℝ := |(u n' : ℝ)| with hLdef
  have hL1 : 1 < L := (le_max_left _ _).trans_lt hn'
  have hL0 : 0 < L := one_pos.trans hL1
  have hLbig : 2 * η * (M + 1) < L * e := (div_lt_iff₀ he).1 ((le_max_right _ _).trans_lt hn')
  obtain ⟨z, hzS, hz0, hzρ⟩ := exists_small_ne_zero hS (ρ := min η (1 / (2 * L))) (by positivity)
  set ν : ℝ := ‖z‖ with hνdef
  have hν : 0 < ν := norm_pos_iff.2 hz0
  have hνη : ν < η := hzρ.trans_le (min_le_left _ _)
  have hνL : L * ν < 1 / 2 := by
    have h := hzρ.trans_le (min_le_right _ _)
    rw [lt_div_iff₀ (by positivity)] at h
    linarith
  have hz0le : L * ‖z 0‖ ≤ ν := by
    have h1 : ‖z 0‖ ≤ ν := norm_coe_le_norm z 0
    have h2 : |(u n' : ℝ)| * ‖z 0‖ ≤ 1 / 2 := by
      have := mul_le_mul_of_nonneg_left h1 hL0.le
      linarith
    rw [hLdef, ← norm_zsmul_eq_of_le h2]
    have h3 : z (n' + 1) = u n' • z 0 := (mem_seqSubgroup.1 hzS).1 (n' + 1)
    rw [← h3]
    exact norm_coe_le_norm z _
  set K : ℕ := ⌈η / ν⌉₊ with hKdef
  have hKν1 : η ≤ K * ν := (div_le_iff₀ hν).1 (Nat.le_ceil _)
  have hKν2 : K * ν < 2 * η := by
    have h := Nat.ceil_lt_add_one (div_nonneg hη.le hν.le) (R := ℝ)
    rw [← hKdef] at h
    have h' : (K : ℝ) * ν < (η / ν + 1) * ν := mul_lt_mul_of_pos_right h hν
    rw [add_mul, div_mul_cancel₀ _ hν.ne', one_mul] at h'
    linarith
  have hKpos : (0 : ℝ) < K := by
    by_contra! h
    have : (K : ℝ) * ν ≤ 0 := mul_nonpos_of_nonpos_of_nonneg h hν.le
    linarith
  set g := K • z with hgdef
  have hgS : g ∈ seqSubgroup u := AddSubgroup.nsmul_mem _ hzS K
  have hg_apply : ∀ k, g k = K • z k := fun k => by simp [hgdef]
  have hg_coord : ∀ k, ‖g k‖ = K * ‖z k‖ := fun k => by
    rw [hg_apply]
    refine norm_nsmul_eq_of_le ?_
    have := mul_le_mul_of_nonneg_left (norm_coe_le_norm z k) hKpos.le
    linarith
  have hg_norm : ‖g‖ ≤ 2 * η := (norm_nsmul_le (n := K) (a := z)).trans hKν2.le
  have hg0 : (M + 1) * ‖g 0‖ < e := by
    rw [hg_coord]
    have hB : (M + 1) * (K * ‖z 0‖) * L ≤ (M + 1) * (K * ν) := by
      have := mul_le_mul_of_nonneg_left hz0le (by positivity : (0 : ℝ) ≤ (M + 1) * K)
      nlinarith
    have hC : (M + 1) * (K * ν) < (M + 1) * (2 * η) :=
      mul_lt_mul_of_pos_left hKν2 (by positivity)
    have hD : (M + 1) * (K * ‖z 0‖) * L < e * L := by nlinarith
    exact lt_of_mul_lt_mul_right hD hL0.le
  have hhead : ∀ k < b, ‖g k‖ < e := by
    intro k hk
    rw [(mem_seqSubgroup.1 hgS).1 k]
    have hcoef : |(coef u k : ℝ)| ≤ M :=
      Finset.single_le_sum (f := fun k => |(coef u k : ℝ)|) (fun _ _ => abs_nonneg _)
        (Finset.mem_range.2 hk)
    have := norm_zsmul_le_abs (coef u k) (g 0)
    have := mul_le_mul_of_nonneg_right hcoef (norm_nonneg (g 0))
    nlinarith [norm_nonneg (g 0)]
  obtain ⟨k0, hk0⟩ := exists_lt_norm_apply (f := z) (c := ν / 2) (by positivity) (by linarith)
  have hgk0 : η / 2 < ‖g k0‖ := by
    rw [hg_coord]
    have := mul_lt_mul_of_pos_left hk0 hKpos
    linarith
  have hk0b : b ≤ k0 := by
    by_contra! h
    linarith [hhead k0 h]
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 (mem_seqSubgroup.1 hgS).2 e he
  refine ⟨g, hgS, max N (max (b + 1) (k0 + 1)), by omega, hg_norm, hhead, fun k hk => ?_,
    k0, hk0b, by omega, hgk0⟩
  simpa using hN k (le_trans (le_max_left _ _) hk)

end TopologyByExample.CharacterizedFSigma
