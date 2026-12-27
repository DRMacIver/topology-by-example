/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Centers.Start

@[expose] public section

/-! # Centers, Passage Bounds

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-! ## The passage from the center of `H⁻` to the center of `H`, for a pair in the basin of `0` -/

/-- number of half-disk steps: `J` with `2^{-J} ≤ 1/X` and `C^{J+1}` polynomial in `X` -/
lemma step_count (C : ℝ) (hC : 1 ≤ C) : ∃ (K : ℝ) (E : ℕ), 1 ≤ K ∧ ∀ X : ℝ, 1 ≤ X → ∃ J : ℕ, 1 / 2 ^ J ≤ 1 / X ∧ C ^ (J + 1) ≤ K * X ^ E := by
  obtain ⟨E, hE⟩ := pow_unbounded_of_one_lt C (one_lt_two (α := ℝ))
  have h2E : (1 : ℝ) ≤ 2 ^ E := one_le_pow₀ one_le_two
  refine ⟨C * 2 ^ E, E, by nlinarith, fun X hX => ?_⟩
  have hex : ∃ j : ℕ, X ≤ 2 ^ j := by obtain ⟨j, hj⟩ := pow_unbounded_of_one_lt X (one_lt_two (α := ℝ)); exact ⟨j, hj.le⟩
  classical
  set J := Nat.find hex with hJ
  have h1 : X ≤ 2 ^ J := Nat.find_spec hex
  have h2 : (2 : ℝ) ^ J ≤ 2 * X := by
    rcases Nat.eq_zero_or_pos J with h | h
    · rw [h, pow_zero]; linarith
    · have h3 := Nat.find_min hex (m := J - 1) (by omega)
      have h4 : (2 : ℝ) ^ J = 2 * 2 ^ (J - 1) := by rw [← pow_succ']; congr 1; omega
      rw [h4]; linarith [not_le.1 h3]
  refine ⟨J, one_div_le_one_div_of_le (by linarith) h1, ?_⟩
  calc C ^ (J + 1) = C * C ^ J := by ring
    _ ≤ C * (2 ^ E) ^ J := by gcongr
    _ = C * (2 ^ J) ^ E := by rw [← pow_mul, ← pow_mul, mul_comm E J]
    _ ≤ C * (2 * X) ^ E := by gcongr
    _ = _ := by rw [mul_pow]; ring

/-- composition of bounds that are polynomial in `N` -/
lemma poly_comp {a b N ℓ ℓ' ℓ'' : ℝ} {m m' : ℕ} (ha : 1 ≤ a) (hb : 1 ≤ b) (hN : 1 ≤ N) (hℓ : 0 ≤ ℓ) (h1 : ℓ' ≤ a * N ^ m * (1 + ℓ))
    (h2 : ℓ'' ≤ b * N ^ m' * (1 + ℓ')) : ℓ'' ≤ (2 * a * b) * N ^ (m + m') * (1 + ℓ) := by
  have hm : 1 ≤ N ^ m := one_le_pow₀ hN
  have hm' : 1 ≤ N ^ m' := one_le_pow₀ hN
  have h3 : 1 ≤ a * N ^ m * (1 + ℓ) := by
    have h4 : 1 ≤ a * N ^ m := by nlinarith
    nlinarith
  calc ℓ'' ≤ b * N ^ m' * (1 + ℓ') := h2
    _ ≤ b * N ^ m' * (2 * (a * N ^ m * (1 + ℓ))) := by gcongr; linarith
    _ = _ := by rw [pow_add]; ring

/-- `0` is not in the basin of `∞` over the open disk -/
lemma G_zero {κ εF : ℝ} (hε : 0 < εF) (h41 : L41 κ εF) {ψ : ℂ → ℂ} {n : ℕ} (h : Comp κ ψ n) {μ : ℂ} (hμ : ‖μ‖ < 1) : Gr (ψ μ) 0 = 0 := by
  refine le_antisymm (le_of_forall_pos_lt_add fun δ hδ => ?_) (Gr_nonneg _ _)
  obtain ⟨j, hj⟩ := exists_pow_lt_of_lt_one hδ (show (1 / 2 : ℝ) < 1 by norm_num)
  have h0 : 0 < εF / ((j + 2 : ℕ) : ℝ) ^ 2 := by positivity
  have h1 := (h41 ψ n h (j + 2) μ (by omega) (by linarith)).1
  have h2 : ((2 : ℝ) ^ ((j + 2) * n))⁻¹ ≤ (1 / 2) ^ j := by
    rw [one_div, inv_pow]
    refine inv_anti₀ (by positivity) (pow_le_pow_right₀ one_le_two ?_)
    have := h.n_pos; nlinarith
  linarith

lemma inj_disk {κ εF : ℝ} (hε : 0 < εF) (h41 : L41 κ εF) {ψ : ℂ → ℂ} {n : ℕ} (h : Comp κ ψ n) {μ : ℂ} (hμ : ‖μ‖ < 1) :
    InjOn (fun i : ℕ => (f (ψ μ))^[i] 0) (Iio n) := by
  rcases eq_or_ne μ 0 with rfl | h0
  · have h1 := center_cycle h
    have h2 := Function.iterate_injOn_Iio_minimalPeriod (f := f (ψ 0)) (x := 0)
    rwa [h1.per] at h2
  · have h1 : 0 < εF / ((2 : ℕ) : ℝ) ^ 2 := by positivity
    refine ((h41 ψ n h 2 μ le_rfl (by linarith)).2 h0).mono fun i hi => ?_
    have := mem_Iio.1 hi; exact mem_Iic.2 (by omega)

lemma qr_nonneg (ρ : ℝ) : 0 ≤ qr ρ := Real.sqrt_nonneg _
lemma qr_le_one {ρ : ℝ} (h0 : 0 ≤ ρ) : qr ρ ≤ 1 := by
  rw [qr]; exact Real.sqrt_le_one.2 (by rw [div_le_one (by linarith)]; linarith)

lemma marks_eq {c : ℂ} {n : ℕ} {B : ℕ → ℂ → ℂ} (hB : Coord c n B) : Sys.marks n B = Es c n := by
  ext z; constructor
  · rintro ⟨i, hi, rfl⟩; exact ⟨⟨i, hi⟩, (hB.zero i hi).symm⟩
  · rintro ⟨i, rfl⟩; exact ⟨i, i.2, (hB.zero i i.2).symm⟩

/-- the constants of `pass` -/
lemma consts {CB CC CD CE CF KB KD εF N k ℓ ℓ₁ ℓ₃ : ℝ} {EB ED JB JD : ℕ} (hCB : 1 ≤ CB) (hCC : 1 ≤ CC) (hCE : 1 ≤ CE) (hCF : 1 ≤ CF)
    (hKB : 1 ≤ KB) (hKD : 1 ≤ KD) (hε1' : 1 ≤ (1 / εF) ^ ED) (hN1 : 1 ≤ N) (hk0 : 2 ≤ k) (hkN : k ≤ N) (hℓ : 0 ≤ ℓ) (h10 : 0 ≤ ℓ₁)
    (h11' : ℓ₁ ≤ (2 * CB) ^ JB * (1 + ℓ)) (h31 : ℓ₃ ≤ CD ^ (JD + 1) * (1 + CC / (1 / (100 * k ^ 2)) ^ 4 * (1 + ℓ₁)))
    (hJB' : (2 * CB) ^ (JB + 1) ≤ KB * (10000 * N ^ 4) ^ EB) (hJD' : CD ^ (JD + 1) ≤ KD * (N ^ 2 / εF) ^ ED) :
    CF * (CE * (1 + ℓ₃)) ≤ CF * (2 * (2 * (2 * (KB * 10000 ^ EB) * (1 * (CC * 100 ^ 4))) * (KD * (1 / εF) ^ ED)) * CE) *
      N ^ (4 * EB + 8 + 2 * ED + 0) * (1 + ℓ) := by
  have b1 : ℓ₁ ≤ (KB * 10000 ^ EB) * N ^ (4 * EB) * (1 + ℓ) := by
    refine h11'.trans ?_
    have h1 : (2 * CB) ^ JB ≤ (2 * CB) ^ (JB + 1) := pow_le_pow_right₀ (by linarith) (by omega)
    have h2 : (10000 * N ^ 4) ^ EB = 10000 ^ EB * N ^ (4 * EB) := by rw [mul_pow, ← pow_mul]
    rw [h2] at hJB'
    have h3 := h1.trans hJB'
    calc _ ≤ KB * (10000 ^ EB * N ^ (4 * EB)) * (1 + ℓ) := by gcongr
      _ = _ := by ring
  have b2 : CC / (1 / (100 * k ^ 2)) ^ 4 * (1 + ℓ₁) ≤ (1 * (CC * 100 ^ 4)) * N ^ 8 * (1 + ℓ₁) := by
    have h1 : CC / (1 / (100 * k ^ 2)) ^ 4 = CC * 100 ^ 4 * k ^ 8 := by field_simp
    rw [h1, one_mul]; gcongr
  have b3 : ℓ₃ ≤ (KD * (1 / εF) ^ ED) * N ^ (2 * ED) * (1 + CC / (1 / (100 * k ^ 2)) ^ 4 * (1 + ℓ₁)) := by
    refine h31.trans ?_
    have h2 : (N ^ 2 / εF) ^ ED = (1 / εF) ^ ED * N ^ (2 * ED) := by rw [div_eq_mul_one_div, mul_pow, ← pow_mul]; ring
    rw [h2] at hJD'
    calc _ ≤ KD * ((1 / εF) ^ ED * N ^ (2 * ED)) * (1 + CC / (1 / (100 * k ^ 2)) ^ 4 * (1 + ℓ₁)) := by gcongr
      _ = _ := by ring
  have b4 : CE * (1 + ℓ₃) ≤ CE * N ^ 0 * (1 + ℓ₃) := by rw [pow_zero, mul_one]
  have a1 : (1 : ℝ) ≤ KB * 10000 ^ EB := by have h1 : (1 : ℝ) ≤ 10000 ^ EB := one_le_pow₀ (by norm_num); nlinarith
  have a2 : (1 : ℝ) ≤ 1 * (CC * 100 ^ 4) := by nlinarith
  have a3 : (1 : ℝ) ≤ KD * (1 / εF) ^ ED := by nlinarith
  have e1 := poly_comp a1 a2 hN1 hℓ b1 b2
  have a4 : (1 : ℝ) ≤ 2 * (KB * 10000 ^ EB) * (1 * (CC * 100 ^ 4)) := by nlinarith
  have e2 := poly_comp a4 a3 hN1 hℓ e1 b3
  have a5 : (1 : ℝ) ≤ 2 * (2 * (KB * 10000 ^ EB) * (1 * (CC * 100 ^ 4))) * (KD * (1 / εF) ^ ED) := by nlinarith
  have e3 := poly_comp a5 hCE hN1 hℓ e2 b4
  calc _ ≤ CF * (2 * (2 * (2 * (KB * 10000 ^ EB) * (1 * (CC * 100 ^ 4))) * (KD * (1 / εF) ^ ED)) * CE * N ^ (4 * EB + 8 + 2 * ED + 0) * (1 + ℓ)) :=
        mul_le_mul_of_nonneg_left e3 (by linarith)
    _ = _ := by ring

end MLC.Centers
end
