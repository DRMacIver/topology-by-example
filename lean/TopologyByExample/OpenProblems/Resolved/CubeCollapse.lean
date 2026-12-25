/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Basic.Sign.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Elementary collapses of cubes, and codes of real numbers

If a set in three-space contains a closed unit cube and avoids the open cube next to one of its
faces, then projecting the cube from the centre of that neighbouring cube shows that the set can be
retracted to the set without the open cube and the open face (`collapse_step`). We also record the
elementary properties of the integer `⌊x⌋ + ⌈x⌉`, which determines the position of the real number
`x` relative to the integers.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CubicalHouse

/-- A retraction onto a set can be continued by the central projection of a cube. -/
public theorem collapse_step {K : Set (Fin 3 → ℝ)} {a b c : Fin 3} (hab : b ≠ a) (hac : c ≠ a)
    (hcov : ∀ i, i = a ∨ i = b ∨ i = c) (m : Fin 3 → ℝ) {σ : ℝ} (hσ : σ = 1 ∨ σ = -1)
    (hC : ∀ x : Fin 3 → ℝ, (∀ i, |x i - m i| ≤ 1 / 2) → x ∈ K)
    (hK : ∀ x ∈ K, |x b - m b| < 1 / 2 → |x c - m c| < 1 / 2 → σ * (x a - m a) < 3 / 2 →
      σ * (x a - m a) ≤ 1 / 2)
    {r : (Fin 3 → ℝ) → Fin 3 → ℝ} (hr : Continuous r) (hrK : ∀ x, r x ∈ K)
    (hrid : ∀ x ∈ K, r x = x) :
    ∃ r' : (Fin 3 → ℝ) → Fin 3 → ℝ, Continuous r' ∧
      (∀ x, r' x ∈ K ∧ ¬ (|r' x b - m b| < 1 / 2 ∧ |r' x c - m c| < 1 / 2 ∧
        -(1 / 2) < σ * (r' x a - m a) ∧ σ * (r' x a - m a) < 3 / 2)) ∧
      ∀ x ∈ K, ¬ (|x b - m b| < 1 / 2 ∧ |x c - m c| < 1 / 2 ∧
        -(1 / 2) < σ * (x a - m a) ∧ σ * (x a - m a) < 3 / 2) → r' x = x := by
  have hσσ : σ * σ = 1 := by rcases hσ with rfl | rfl <;> norm_num
  let M : (Fin 3 → ℝ) → ℝ := fun x ↦ max (max (2 * |x b - m b|) (2 * |x c - m c|))
    (max (2 / 3 * (1 - σ * (x a - m a))) (2 * (σ * (x a - m a) - 1)))
  let O : Fin 3 → ℝ := fun i ↦ if i = a then m a + σ else m i
  have hOa : O a = m a + σ := by simp [O]
  have hOb : O b = m b := by simp [O, hab]
  have hOc : O c = m c := by simp [O, hac]
  have hM : Continuous M := by fun_prop
  have hM1 : ∀ x, M x < 1 ↔ |x b - m b| < 1 / 2 ∧ |x c - m c| < 1 / 2 ∧
      -(1 / 2) < σ * (x a - m a) ∧ σ * (x a - m a) < 3 / 2 := by
    intro x
    simp only [M, max_lt_iff]
    constructor
    · rintro ⟨⟨h1, h2⟩, h3, h4⟩
      exact ⟨by linarith, by linarith, by linarith, by linarith⟩
    · rintro ⟨h1, h2, h3, h4⟩
      exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩
  have hM0 : ∀ x ∈ K, 1 / 3 ≤ M x := by
    intro x hx
    by_contra! h
    have h1 := (hM1 x).1 (by linarith)
    have h2 := hK x hx h1.1 h1.2.1 h1.2.2.2
    have h3 : 2 / 3 * (1 - σ * (x a - m a)) ≤ M x := (le_max_left _ _).trans (le_max_right _ _)
    linarith
  let ρ : (Fin 3 → ℝ) → Fin 3 → ℝ := fun x i ↦ O i + (x i - O i) / min 1 (M x)
  have hN0 : ∀ x ∈ K, 0 < min 1 (M x) := fun x hx ↦
    lt_min one_pos (by linarith [hM0 x hx])
  have hρid : ∀ x, 1 ≤ M x → ρ x = x := by
    intro x hx
    funext i
    simp [ρ, min_eq_left hx]
  have hρc : Continuous fun x ↦ ρ (r x) := by
    refine continuous_pi fun i ↦ ?_
    have h1 : Continuous fun x ↦ r x i := (continuous_apply i).comp hr
    exact continuous_const.add ((h1.sub continuous_const).div (continuous_const.min (hM.comp hr))
      fun x ↦ (hN0 _ (hrK x)).ne')
  refine ⟨fun x ↦ ρ (r x), hρc, fun x ↦ ?_, fun x hx h ↦ ?_⟩
  · rw [← hM1]
    change ρ (r x) ∈ K ∧ ¬ M (ρ (r x)) < 1
    have hyK := hrK x
    generalize r x = y at hyK ⊢
    rcases le_or_gt 1 (M y) with h | h
    · rw [hρid y h]
      exact ⟨hyK, not_lt.2 h⟩
    have hN : min 1 (M y) = M y := min_eq_right h.le
    have hpos : 0 < M y := hN ▸ hN0 y hyK
    obtain ⟨h1, h2, h3, h4⟩ := (hM1 y).1 h
    have h5 := hK y hyK h1 h2 h4
    have e1 : ρ y b - m b = (y b - m b) / M y := by simp only [ρ, hN, hOb]; ring
    have e2 : ρ y c - m c = (y c - m c) / M y := by simp only [ρ, hN, hOc]; ring
    have e3 : 1 - σ * (ρ y a - m a) = (1 - σ * (y a - m a)) / M y := by
      have : ρ y a - m a = σ + (y a - m a - σ) / M y := by simp only [ρ, hN, hOa]; ring
      rw [this, mul_add, hσσ]
      field_simp
      linear_combination hσσ
    have l1 : 2 * |y b - m b| ≤ M y := (le_max_left _ _).trans (le_max_left _ _)
    have l2 : 2 * |y c - m c| ≤ M y := (le_max_right _ _).trans (le_max_left _ _)
    have l3 : 2 / 3 * (1 - σ * (y a - m a)) ≤ M y := (le_max_left _ _).trans (le_max_right _ _)
    have k1 : |ρ y b - m b| ≤ 1 / 2 := by
      rw [e1, abs_div, abs_of_pos hpos, div_le_iff₀ hpos]
      linarith
    have k2 : |ρ y c - m c| ≤ 1 / 2 := by
      rw [e2, abs_div, abs_of_pos hpos, div_le_iff₀ hpos]
      linarith
    have k3 : (1 - σ * (y a - m a)) / M y ≤ 3 / 2 := by
      rw [div_le_iff₀ hpos]
      linarith
    have k4 : 1 / 2 ≤ (1 - σ * (y a - m a)) / M y := by
      rw [le_div_iff₀ hpos]
      linarith
    have k5 : |ρ y a - m a| ≤ 1 / 2 := by
      have : |σ * (ρ y a - m a)| ≤ 1 / 2 := abs_le.2 ⟨by linarith, by linarith⟩
      rcases hσ with rfl | rfl
      · simpa using this
      · simpa only [neg_mul, one_mul, abs_neg] using this
    refine ⟨hC _ fun i ↦ ?_, ?_⟩
    · rcases hcov i with rfl | rfl | rfl <;> assumption
    · intro h'
      rw [hM1, e1, e2, abs_div, abs_div, abs_of_pos hpos, div_lt_iff₀ hpos,
        div_lt_iff₀ hpos] at h'
      obtain ⟨q1, q2, q3, -⟩ := h'
      have q4 : (1 - σ * (y a - m a)) / M y < 3 / 2 := by linarith
      rw [div_lt_iff₀ hpos] at q4
      have : M y < M y := by
        refine max_lt (max_lt (by linarith) (by linarith)) (max_lt (by linarith) ?_)
        linarith
      exact this.false
  · change ρ (r x) = x
    rw [hrid x hx]
    exact hρid x (not_lt.1 fun h' ↦ h ((hM1 x).1 h'))

/-- The position of a real number relative to the integers. -/
@[expose] public noncomputable def code (x : ℝ) : ℤ := ⌊x⌋ + ⌈x⌉

public theorem two_mul_lt_code {n : ℤ} {x : ℝ} : 2 * n < code x ↔ (n : ℝ) < x := by
  constructor
  · intro h
    by_contra! h'
    have h1 : ⌊x⌋ ≤ n := Int.floor_le_iff.2 (by linarith)
    have h2 : ⌈x⌉ ≤ n := Int.ceil_le.2 h'
    unfold code at h
    omega
  · intro h
    have h1 : n ≤ ⌊x⌋ := Int.le_floor.2 h.le
    have h2 : n < ⌈x⌉ := Int.lt_ceil.2 h
    unfold code
    omega

public theorem code_lt_two_mul {n : ℤ} {x : ℝ} : code x < 2 * n ↔ x < n := by
  constructor
  · intro h
    by_contra! h'
    have h1 : n ≤ ⌊x⌋ := Int.le_floor.2 h'
    have h2 : n ≤ ⌈x⌉ := h1.trans (Int.floor_le_ceil x)
    unfold code at h
    omega
  · intro h
    have h1 : ⌊x⌋ < n := Int.floor_lt.2 h
    have h2 : ⌈x⌉ ≤ n := Int.ceil_le.2 h.le
    unfold code
    omega

/-- The code of a number near `x`. -/
public theorem exists_code_add (x : ℝ) : ∃ d : ℝ, 0 < d ∧ ∀ v : ℝ, |v| < d →
    code (x + v) = if code x % 2 = 0 then code x + SignType.sign v else code x := by
  rcases eq_or_ne (⌊x⌋ : ℝ) x with h | h
  · refine ⟨1, one_pos, fun v hv ↦ ?_⟩
    obtain ⟨hv1, hv2⟩ := abs_lt.1 hv
    have h1 : ¬ 2 * ⌊x⌋ < code x := by rw [two_mul_lt_code, h]; exact lt_irrefl _
    have h2 : ¬ code x < 2 * ⌊x⌋ := by rw [code_lt_two_mul, h]; exact lt_irrefl _
    have h3 : code x = 2 * ⌊x⌋ := by omega
    rw [ite_eq_left (by omega), h3]
    rcases lt_trichotomy v 0 with h0 | h0 | h0
    · have h4 : code (x + v) < 2 * ⌊x⌋ := code_lt_two_mul.2 (by linarith)
      have h5 : 2 * (⌊x⌋ - 1) < code (x + v) := two_mul_lt_code.2 (by push_cast; linarith)
      rw [sign_neg h0, SignType.coe_neg, SignType.coe_one]
      omega
    · rw [h0, add_zero, sign_zero, SignType.coe_zero, h3, add_zero]
    · have h4 : 2 * ⌊x⌋ < code (x + v) := two_mul_lt_code.2 (by linarith)
      have h5 : code (x + v) < 2 * (⌊x⌋ + 1) := code_lt_two_mul.2 (by push_cast; linarith)
      rw [sign_pos h0, SignType.coe_one]
      omega
  · have h1 : (⌊x⌋ : ℝ) < x := lt_of_le_of_ne (Int.floor_le x) h
    have h2 : x < ⌊x⌋ + 1 := Int.lt_floor_add_one x
    refine ⟨min (x - ⌊x⌋) (⌊x⌋ + 1 - x), lt_min (by linarith) (by linarith), fun v hv ↦ ?_⟩
    obtain ⟨hv1, hv2⟩ := lt_min_iff.1 hv
    have h3 : 2 * ⌊x⌋ < code x := two_mul_lt_code.2 h1
    have h4 : code x < 2 * (⌊x⌋ + 1) := code_lt_two_mul.2 (by push_cast; exact h2)
    have h5 : 2 * ⌊x⌋ < code (x + v) := two_mul_lt_code.2 (by linarith [(abs_lt.1 hv1).1])
    have h6 : code (x + v) < 2 * (⌊x⌋ + 1) :=
      code_lt_two_mul.2 (by push_cast; linarith [(abs_lt.1 hv2).2])
    rw [ite_eq_right (by omega)]
    omega

end TopologyByExample.OpenProblems.Resolved.CubicalHouse
