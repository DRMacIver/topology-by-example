/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWWildCylinder

/-!
# An interval map with unbounded finite fibres

Twice the distance to the closed sequence of dyadic powers gives a self-map
of the unit interval fixing both endpoints. Each positive level meets only
finitely many teeth, but sufficiently low levels meet arbitrarily many.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Metric Topology
open scoped unitInterval

namespace TopologyByExample.Wild

private def a (n : ℕ) : ℝ := (1/2 : ℝ) ^ (n + 1)

private theorem pos (n : ℕ) : 0 < a n := by unfold a; positivity

private theorem half (n : ℕ) : a n = 2 * a (n + 1) := by
  unfold a
  rw [pow_succ _ (n + 1)]
  ring

private theorem anti : StrictAnti a :=
  strictAnti_nat_of_succ_lt fun n ↦ by linarith [half n, pos (n + 1)]

private theorem small (n : ℕ) : a n ≤ 1/2 := by
  simpa [a] using anti.antitone (Nat.zero_le n)

private theorem tends : Tendsto a atTop (𝓝 0) :=
  (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1/2)
    (by norm_num)).comp (tendsto_add_atTop_nat 1)

private def K := insert (0 : ℝ) (range a)

private theorem zero_mem : (0 : ℝ) ∈ K := Or.inl rfl

private theorem a_mem (n : ℕ) : a n ∈ K := Or.inr ⟨n, rfl⟩

private theorem bound (t : I) : infDist t.val K ≤ 1/2 := by
  apply (infDist_le_dist_of_mem (a_mem 0)).trans
  rw [Real.dist_eq, abs_le]
  have ha : a 0 = 1/2 := by norm_num [a]
  constructor <;> linarith [t.property.1, t.property.2]

/-- Twice the distance to the closed sequence of dyadic powers. -/
def teeth : C(I, I) :=
  ⟨fun t ↦ ⟨2 * infDist t.val K, by
    constructor
    · exact mul_nonneg (by norm_num) infDist_nonneg
    · linarith [bound t]⟩,
    by
      apply Continuous.subtype_mk
      exact continuous_const.mul ((continuous_infDist_pt (s := K)).comp continuous_subtypeVal)⟩

@[simp]
theorem teeth_zero : teeth 0 = 0 := by
  apply Subtype.ext
  change 2 * infDist 0 K = 0
  rw [infDist_zero_of_mem zero_mem, mul_zero]

@[simp]
theorem teeth_one : teeth 1 = 1 := by
  apply Subtype.ext
  apply le_antisymm (teeth 1).property.2
  have hl : 1/2 ≤ infDist (1 : ℝ) K := by
    apply (le_infDist ⟨0, zero_mem⟩).mpr
    rintro _ (rfl | ⟨n, rfl⟩)
    · norm_num
    rw [Real.dist_eq]
    exact le_trans (by linarith [small n] : 1/2 ≤ 1 - a n) (le_abs_self _)
  change (1 : ℝ) ≤ 2 * infDist 1 K
  linarith

private theorem finite_level {ε : ℝ} (hε : 0 < ε) :
    {t : I | infDist t.val K = ε}.Finite := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 (tends.eventually (gt_mem_nhds
    (by linarith : (0 : ℝ) < ε/2)))
  let S := insert (0 : ℝ) (a '' Iio N)
  have hs : S.Finite := ((finite_Iio N).image a).insert 0
  have hf := ((hs.image (· + ε)).union (hs.image (· - ε))).preimage
    (Subtype.val_injective (p := (· ∈ I))).injOn
  refine hf.subset ?_
  intro t ht
  change infDist t.val K = ε at ht
  obtain ⟨y, hy, he⟩ := tends.isCompact_insert_range.exists_infDist_eq_dist ⟨0, zero_mem⟩ t.val
  change infDist t.val K = dist t.val y at he
  rw [ht, Real.dist_eq] at he
  have hym : y ∈ S := by
    rcases hy with rfl | ⟨n, rfl⟩
    · exact Or.inl rfl
    refine Or.inr ⟨n, ?_, rfl⟩
    by_contra hn
    have hn' : a n < ε/2 := hN n (not_lt.mp hn)
    have h₀ := infDist_le_dist_of_mem (x := t.val) zero_mem
    rw [ht, Real.dist_eq, sub_zero, abs_of_nonneg t.property.1] at h₀
    cases n with
    | zero =>
      have hhalf : a 0 = 1/2 := by norm_num [a]
      linarith [t.property.2]
    | succ n =>
      have h₁ := infDist_le_dist_of_mem (x := t.val) (a_mem n)
      rw [ht, Real.dist_eq, abs_of_nonneg (by linarith [half n])] at h₁
      linarith [pos (n + 1), half n, le_abs_self (t.val - a (n + 1))]
  rcases le_total 0 (t.val - y) with h | h
  · rw [abs_of_nonneg h] at he
    exact Or.inl ⟨y, hym, by linarith⟩
  · rw [abs_of_nonpos h] at he
    exact Or.inr ⟨y, hym, by linarith⟩

private theorem level (n : ℕ) {ε : ℝ} (hε : 0 < ε) (h : 2 * ε ≤ a (n + 1)) :
    infDist (a (n + 1) + ε) K = ε := by
  apply le_antisymm
  · apply (infDist_le_dist_of_mem (a_mem (n + 1))).trans
    rw [Real.dist_eq, add_sub_cancel_left, abs_of_pos hε]
  apply (le_infDist ⟨0, zero_mem⟩).mpr
  rintro y hy
  rw [Real.dist_eq]
  rcases hy with rfl | ⟨m, rfl⟩
  · exact le_trans (by linarith) (le_abs_self _)
  rcases le_or_gt m n with hm | hm
  · exact le_trans (by linarith [half n, anti.antitone hm]) (neg_le_abs _)
  · exact le_trans (by linarith [anti.antitone (show n + 1 ≤ m from hm)]) (le_abs_self _)

/-- Arbitrarily large finite fibres occur at positive levels. -/
theorem large_fibres (k : ℕ) : ∃ (x : I) (s : Finset I),
    0 < x ∧ x < 1 ∧ (∀ t, t ∈ s ↔ teeth t = x) ∧ (∀ t ∈ s, 0 < t ∧ t < 1) ∧ k ≤ s.card := by
  classical
  let ε := a k / 3
  have he : 0 < ε := by unfold ε; exact div_pos (pos k) (by norm_num)
  have hs : 2 * ε < 1 := by unfold ε; linarith [small k]
  let x : I := ⟨2 * ε, by constructor <;> linarith⟩
  have h₀ : 0 < x := show (0 : ℝ) < 2 * ε by linarith
  have h₁ : x < 1 := hs
  let s := (finite_level he).toFinset
  have hm (t : I) : t ∈ s ↔ teeth t = x := by
    rw [Set.Finite.mem_toFinset, Subtype.ext_iff]
    change infDist t.val K = ε ↔ 2 * infDist t.val K = 2 * ε
    exact (mul_right_inj' (by norm_num : (2 : ℝ) ≠ 0)).symm
  refine ⟨x, s, h₀, h₁, hm, ?_, ?_⟩
  · intro t ht
    have eq := (hm t).mp ht
    constructor
    · exact lt_of_le_of_ne unitInterval.nonneg' fun e ↦ h₀.ne
        (teeth_zero.symm.trans ((congrArg teeth e).trans eq))
    · exact lt_of_le_of_ne unitInterval.le_one' fun e ↦ h₁.ne
        (eq.symm.trans ((congrArg teeth e).trans teeth_one))
  let t : Fin k → I := fun i ↦ ⟨a (i.val+1) + ε, by
    constructor <;> linarith [small (i.val+1), pos (i.val+1)]⟩
  have hmem (i : Fin k) : t i ∈ s := by
    rw [Set.Finite.mem_toFinset]
    apply level i.val he
    unfold ε
    linarith [anti.antitone (show i.val + 1 ≤ k from i.isLt), pos k]
  have hinj : Function.Injective t := by
    intro i j hij
    have heq : a (i.val+1) + ε = a (j.val+1) + ε := congrArg Subtype.val hij
    exact Fin.ext (Nat.succ.inj (anti.injective (add_right_cancel heq)))
  simpa using Fintype.card_le_of_injective (fun i ↦ (⟨t i, hmem i⟩ : ↥s))
    (fun _ _ h ↦ hinj (congrArg Subtype.val h))

end TopologyByExample.Wild
