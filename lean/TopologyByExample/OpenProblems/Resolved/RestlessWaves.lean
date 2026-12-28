/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Data.Nat.Pairing
import Mathlib.Data.Rat.Encodable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Field

/-!
# A wave with asymmetric double peaks

We construct a function on the line with values in the unit interval which vanishes at the natural
numbers and has two peaks between any two consecutive natural numbers, the first one higher than
the second. The heights of the peaks and of the valley between them run through all rational
triples, each triple infinitely often. The pattern of such a double peak, read backwards, does not
occur in the wave, neither as it is nor upside down.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.RestlessWaves

/-- A wave in the unit interval with double peaks of all sizes, whose first peak is higher than the
second. -/
structure Restless (w : ℝ → ℝ) : Prop where
  /-- The wave is continuous. -/
  continuous : Continuous w
  /-- The values are in the unit interval. -/
  mem (t : ℝ) : w t ∈ Icc (0 : ℝ) 1
  /-- The wave has zeros at the natural numbers. -/
  zero (n : ℕ) : w n = 0
  /-- Every double peak in a given interval occurs arbitrarily late. -/
  pattern {a b : ℝ} : 0 < a → a < b → b ≤ 1 → ∃ c₁ c₂ c₃, a < c₁ ∧ c₁ < c₂ ∧ c₂ < c₃ ∧ c₃ < b ∧
    ∀ S, ∃ p₀ p₁ p₂ p₃ p₄, S ≤ p₀ ∧ p₀ < p₁ ∧ p₁ < p₂ ∧ p₂ < p₃ ∧ p₃ < p₄ ∧ w p₀ = a ∧ w p₁ = c₃ ∧
      w p₂ = c₁ ∧ w p₃ = c₂ ∧ w p₄ = a ∧ (∀ s ∈ Icc p₀ p₄, w s ∈ Icc a c₃) ∧
      ∀ s ∈ Icc p₂ p₄, w s ∈ Icc a c₂
  /-- Between zeros, a peak and a valley are not followed by a peak which is higher than all values
  before the valley. -/
  not_low {r₁ r₂ r₃ r₄ : ℝ} : 0 ≤ r₁ → r₁ < r₂ → r₂ < r₃ → r₃ < r₄ → (∀ s ∈ Icc r₁ r₄, w s ≠ 0) →
    w r₁ < w r₃ → w r₃ < w r₂ → ¬ ∀ s ∈ Icc r₁ r₃, w s < w r₄
  /-- Between zeros there are no two valleys. -/
  not_high {r₁ r₂ r₃ r₄ r₅ : ℝ} : 0 ≤ r₁ → r₁ < r₂ → r₂ < r₃ → r₃ < r₄ → r₄ < r₅ →
    (∀ s ∈ Icc r₁ r₅, w s ≠ 0) → w r₂ < w r₁ → w r₂ < w r₃ → w r₄ < w r₃ → ¬ w r₄ < w r₅

/-- A path from `0` to `c₃`, `c₁`, `c₂` and `0`. -/
private noncomputable def peaks (c₁ c₂ c₃ u : ℝ) : ℝ :=
  if u ≤ 1 / 4 then 4 * c₃ * max u 0 else if u ≤ 1 / 2 then c₃ - 4 * (c₃ - c₁) * (u - 1 / 4) else
    if u ≤ 3 / 4 then c₁ + 4 * (c₂ - c₁) * (u - 1 / 2) else 4 * c₂ * (1 - u)

section Peaks

variable {c₁ c₂ c₃ u : ℝ}

private theorem continuous_peaks : Continuous (peaks c₁ c₂ c₃) := by
  refine .if_le (by fun_prop) (.if_le (by fun_prop) (.if_le (by fun_prop) (by fun_prop)
    continuous_id continuous_const ?_) continuous_id continuous_const ?_) continuous_id
    continuous_const ?_
  · rintro _ rfl
    ring
  · rintro _ rfl
    norm_num
    ring
  · rintro _ rfl
    norm_num
    ring

private theorem peaks_nonpos (h : u ≤ 0) : peaks c₁ c₂ c₃ u = 0 := by
  rw [peaks, ite_eq_left (by linarith), max_eq_right h, mul_zero]

private theorem peaks_one (h : u ∈ Icc (0 : ℝ) (1 / 4)) : peaks c₁ c₂ c₃ u = 4 * c₃ * u := by
  rw [peaks, ite_eq_left h.2, max_eq_left h.1]

private theorem peaks_two (h : u ∈ Icc (1 / 4 : ℝ) (1 / 2)) :
    peaks c₁ c₂ c₃ u = c₃ - 4 * (c₃ - c₁) * (u - 1 / 4) := by
  rcases h.1.eq_or_lt with rfl | h1
  · rw [peaks_one ⟨by norm_num, le_rfl⟩]
    ring
  · rw [peaks, ite_eq_right h1.not_ge, ite_eq_left h.2]

private theorem peaks_three (h : u ∈ Icc (1 / 2 : ℝ) (3 / 4)) :
    peaks c₁ c₂ c₃ u = c₁ + 4 * (c₂ - c₁) * (u - 1 / 2) := by
  rcases h.1.eq_or_lt with rfl | h1
  · rw [peaks_two ⟨by norm_num, le_rfl⟩]
    ring
  · rw [peaks, ite_eq_right (by linarith), ite_eq_right h1.not_ge, ite_eq_left h.2]

private theorem peaks_four (h : (3 / 4 : ℝ) ≤ u) : peaks c₁ c₂ c₃ u = 4 * c₂ * (1 - u) := by
  rcases h.eq_or_lt with rfl | h1
  · rw [peaks_three ⟨by norm_num, le_rfl⟩]
    ring
  · rw [peaks, ite_eq_right (by linarith), ite_eq_right (by linarith), ite_eq_right h1.not_ge]

private theorem peaks_mem (h1 : 0 < c₁) (h2 : c₁ < c₂) (h3 : c₂ < c₃) (h4 : c₃ < 1) (hu : u ≤ 1) :
    peaks c₁ c₂ c₃ u ∈ Icc (0 : ℝ) 1 := by
  rcases le_total u 0 with h | h
  · rw [peaks_nonpos h]
    norm_num
  rcases le_total u (1 / 4) with h5 | h5
  · rw [peaks_one ⟨h, h5⟩]
    constructor <;> nlinarith
  rcases le_total u (1 / 2) with h6 | h6
  · rw [peaks_two ⟨h5, h6⟩]
    constructor <;> nlinarith
  rcases le_total u (3 / 4) with h7 | h7
  · rw [peaks_three ⟨h6, h7⟩]
    constructor <;> nlinarith
  · rw [peaks_four h7]
    constructor <;> nlinarith

end Peaks

/-- Rational triples of heights. -/
private abbrev Triple : Type :=
  {c : ℚ × ℚ × ℚ // 0 < c.1 ∧ c.1 < c.2.1 ∧ c.2.1 < c.2.2 ∧ c.2.2 < 1}

private theorem exists_sequence : ∃ g : ℕ → Triple, ∀ c (N : ℕ), ∃ n ≥ N, g n = c := by
  have : Nonempty Triple := ⟨(1 / 5, 1 / 4, 1 / 3), by norm_num⟩
  obtain ⟨h, hh⟩ := exists_surjective_nat Triple
  refine ⟨fun n ↦ h n.unpair.1, fun c N ↦ ?_⟩
  obtain ⟨k, rfl⟩ := hh c
  exact ⟨Nat.pair k N, Nat.right_le_pair k N, by simp⟩

private noncomputable def block (c : Triple) : ℝ → ℝ := peaks c.val.1 c.val.2.1 c.val.2.2

private noncomputable def wave (g : ℕ → Triple) (t : ℝ) : ℝ := block (g ⌊t⌋₊) (t - ⌊t⌋₊)

private theorem wave_eq (g : ℕ → Triple) {n : ℕ} {t : ℝ} (h : t ∈ Icc (n : ℝ) (n + 1)) :
    wave g t = block (g n) (t - n) := by
  rcases h.2.eq_or_lt with rfl | h1
  · have h2 : ⌊(n : ℝ) + 1⌋₊ = n + 1 := by exact_mod_cast Nat.floor_natCast (R := ℝ) (n + 1)
    rw [wave, h2, Nat.cast_add_one, sub_self, add_sub_cancel_left, block, peaks_nonpos le_rfl,
      block, peaks_four (by norm_num), sub_self, mul_zero]
  · rw [wave, Nat.floor_eq_on_Ico n t ⟨h.1, h1⟩]

private theorem wave_nonpos (g : ℕ → Triple) {t : ℝ} (h : t ≤ 0) : wave g t = 0 := by
  rw [wave, Nat.floor_of_nonpos h, Nat.cast_zero, sub_zero, block, peaks_nonpos h]

private theorem continuous_wave (g : ℕ → Triple) : Continuous (wave g) := by
  rw [← continuousOn_univ, ← Iic_union_Ici (a := (0 : ℝ))]
  refine ContinuousOn.union_of_isClosed (continuousOn_const.congr fun t ht ↦ wave_nonpos g ht) ?_
    isClosed_Iic isClosed_Ici
  have hl : LocallyFinite fun n : ℕ ↦ Icc (n : ℝ) (n + 1) := by
    intro x
    refine ⟨Iio (x + 1), Iio_mem_nhds (by linarith), (finite_Iic ⌈x + 1⌉₊).subset ?_⟩
    rintro n ⟨y, hy, hyx⟩
    exact Nat.cast_le.mp (hy.1.trans ((mem_Iio.mp hyx).le.trans (Nat.le_ceil _)))
  refine (hl.continuousOn_iUnion (fun _ ↦ isClosed_Icc) fun n ↦ ?_).mono fun t ht ↦
    mem_iUnion.mpr ⟨⌊t⌋₊, Nat.floor_le ht, (Nat.lt_floor_add_one t).le⟩
  exact ContinuousOn.congr (continuous_peaks.comp (by fun_prop)).continuousOn fun t ht ↦
    wave_eq g ht

private theorem exists_shape (g : ℕ → Triple) {r r' : ℝ} (h0 : 0 ≤ r)
    (h : ∀ s ∈ Icc r r', wave g s ≠ 0) : ∃ n : ℝ, n ≤ r ∧ r' ≤ n + 1 ∧
      MonotoneOn (wave g) (Icc n (n + 1 / 4)) ∧
      AntitoneOn (wave g) (Icc (n + 1 / 4) (n + 1 / 2)) ∧
      MonotoneOn (wave g) (Icc (n + 1 / 2) (n + 3 / 4)) ∧
      AntitoneOn (wave g) (Icc (n + 3 / 4) (n + 1)) ∧ wave g (n + 3 / 4) < wave g (n + 1 / 4) := by
  rcases hg : g ⌊r⌋₊ with ⟨⟨c₁, c₂, c₃⟩, h1, h2, h3, h4⟩
  dsimp only at h1 h2 h3
  have h1 : (0 : ℝ) < c₁ := by exact_mod_cast h1
  have h2 : (c₁ : ℝ) < c₂ := by exact_mod_cast h2
  have h3 : (c₂ : ℝ) < c₃ := by exact_mod_cast h3
  have hw {t : ℝ} (ht : t ∈ Icc (⌊r⌋₊ : ℝ) (⌊r⌋₊ + 1)) :
      wave g t = peaks c₁ c₂ c₃ (t - ⌊r⌋₊) := by rw [wave_eq g ht, hg]; rfl
  refine ⟨⌊r⌋₊, Nat.floor_le h0, ?_, fun s hs t ht hst ↦ ?_, fun s hs t ht hst ↦ ?_,
    fun s hs t ht hst ↦ ?_, fun s hs t ht hst ↦ ?_, ?_⟩
  · by_contra! h4
    refine h (⌊r⌋₊ + 1) ⟨(Nat.lt_floor_add_one r).le, h4.le⟩ ?_
    rw [hw ⟨by linarith, le_rfl⟩, add_sub_cancel_left, peaks_four (by norm_num), sub_self, mul_zero]
  · rw [hw ⟨hs.1, by linarith [hs.2]⟩, hw ⟨ht.1, by linarith [ht.2]⟩,
      peaks_one ⟨by linarith [hs.1], by linarith [hs.2]⟩,
      peaks_one ⟨by linarith [ht.1], by linarith [ht.2]⟩]
    nlinarith
  · rw [hw ⟨by linarith [ht.1], by linarith [ht.2]⟩, hw ⟨by linarith [hs.1], by linarith [hs.2]⟩,
      peaks_two ⟨by linarith [ht.1], by linarith [ht.2]⟩,
      peaks_two ⟨by linarith [hs.1], by linarith [hs.2]⟩]
    nlinarith
  · rw [hw ⟨by linarith [hs.1], by linarith [hs.2]⟩, hw ⟨by linarith [ht.1], by linarith [ht.2]⟩,
      peaks_three ⟨by linarith [hs.1], by linarith [hs.2]⟩,
      peaks_three ⟨by linarith [ht.1], by linarith [ht.2]⟩]
    nlinarith
  · rw [hw ⟨by linarith [ht.1], ht.2⟩, hw ⟨by linarith [hs.1], hs.2⟩,
      peaks_four (by linarith [ht.1]), peaks_four (by linarith [hs.1])]
    nlinarith
  · rw [hw ⟨by linarith, by linarith⟩, hw ⟨by linarith, by linarith⟩, add_sub_cancel_left,
      add_sub_cancel_left, peaks_four le_rfl, peaks_one ⟨by norm_num, le_rfl⟩]
    linarith

/-- There is a wave with asymmetric double peaks of all sizes. -/
theorem exists_restless : ∃ w, Restless w := by
  obtain ⟨g, hg⟩ := exists_sequence
  refine ⟨wave g, continuous_wave g, fun t ↦ ?_, fun n ↦ ?_, fun {a b} ha hab hb ↦ ?_,
    fun {r₁ r₂ r₃ r₄} h0 h12 h23 h34 hne h13 h32 hlt ↦ ?_,
    fun {r₁ r₂ r₃ r₄ r₅} h0 h12 h23 h34 h45 hne h21 h23' h43 h45' ↦ ?_⟩
  · obtain ⟨h1, h2, h3, h4⟩ := (g ⌊t⌋₊).property
    exact peaks_mem (by exact_mod_cast h1) (by exact_mod_cast h2) (by exact_mod_cast h3)
      (by exact_mod_cast h4) (by linarith [Nat.lt_floor_add_one t])
  · rw [wave_eq g ⟨le_rfl, by linarith⟩, sub_self, block, peaks_nonpos le_rfl]
  · obtain ⟨c₁, h1, h1b⟩ := exists_rat_btwn hab
    obtain ⟨c₂, h2, h2b⟩ := exists_rat_btwn h1b
    obtain ⟨c₃, h3, h3b⟩ := exists_rat_btwn h2b
    refine ⟨c₁, c₂, c₃, h1, h2, h3, h3b, fun S ↦ ?_⟩
    have h10 : (0 : ℝ) < c₁ := by linarith
    have h31 : (c₃ : ℝ) < 1 := by linarith
    obtain ⟨n, hn, hgn⟩ := hg ⟨(c₁, c₂, c₃), by exact_mod_cast h10, by exact_mod_cast h2,
      by exact_mod_cast h3, by exact_mod_cast h31⟩ ⌈S⌉₊
    have hS : S ≤ n := (Nat.le_ceil S).trans (by exact_mod_cast hn)
    have hw {t : ℝ} (ht : t ∈ Icc (n : ℝ) (n + 1)) : wave g t = peaks c₁ c₂ c₃ (t - n) := by
      rw [wave_eq g ht, hgn]; rfl
    have hx {c : ℝ} (hc : a < c) : 0 < a / (4 * c) ∧ a / (4 * c) < 1 / 4 ∧
        4 * c * (a / (4 * c)) = a := by
      have hc0 : 0 < c := ha.trans hc
      refine ⟨by positivity, ?_, by field⟩
      rw [div_lt_div_iff₀ (by linarith) (by norm_num)]
      linarith
    obtain ⟨hx0, hx1, hx2⟩ := hx (show a < c₃ by linarith)
    obtain ⟨hy0, hy1, hy2⟩ := hx (show a < c₂ by linarith)
    set x := a / (4 * (c₃ : ℝ))
    set y := a / (4 * (c₂ : ℝ))
    refine ⟨n + x, n + 1 / 4, n + 1 / 2, n + 3 / 4, n + (1 - y), by linarith, by linarith,
      by linarith, by linarith, by linarith, ?_, ?_, ?_, ?_, ?_, fun s hs ↦ ?_, fun s hs ↦ ?_⟩
    · rw [hw ⟨by linarith, by linarith⟩, add_sub_cancel_left, peaks_one ⟨hx0.le, hx1.le⟩, hx2]
    · rw [hw ⟨by linarith, by linarith⟩, add_sub_cancel_left, peaks_one ⟨by norm_num, le_rfl⟩]
      ring
    · rw [hw ⟨by linarith, by linarith⟩, add_sub_cancel_left, peaks_three ⟨le_rfl, by norm_num⟩]
      ring
    · rw [hw ⟨by linarith, by linarith⟩, add_sub_cancel_left, peaks_four le_rfl]
      ring
    · rw [hw ⟨by linarith, by linarith⟩, add_sub_cancel_left, peaks_four (by linarith),
        sub_sub_cancel, hy2]
    · have hs1 := hs.1
      have hs2 := hs.2
      rw [hw ⟨by linarith, by linarith⟩]
      rcases le_total (s - n) (1 / 4) with h5 | h5
      · rw [peaks_one ⟨by linarith, h5⟩]
        constructor <;> nlinarith
      rcases le_total (s - n) (1 / 2) with h6 | h6
      · rw [peaks_two ⟨h5, h6⟩]
        constructor <;> nlinarith
      rcases le_total (s - n) (3 / 4) with h7 | h7
      · rw [peaks_three ⟨h6, h7⟩]
        constructor <;> nlinarith
      · rw [peaks_four h7]
        constructor <;> nlinarith
    · have hs1 := hs.1
      have hs2 := hs.2
      rw [hw ⟨by linarith, by linarith⟩]
      rcases le_total (s - n) (3 / 4) with h7 | h7
      · rw [peaks_three ⟨by linarith, h7⟩]
        constructor <;> nlinarith
      · rw [peaks_four h7]
        constructor <;> nlinarith
  · obtain ⟨n, hn, hn', hm1, ha1, hm2, ha2, hlow⟩ :=
      exists_shape g h0 hne
    have h3 : n + 1 / 4 < r₃ := by
      by_contra! h
      exact h32.not_ge (hm1 ⟨by linarith, by linarith⟩ ⟨by linarith, h⟩ h23.le)
    have h34' := hlt r₃ ⟨by linarith, le_rfl⟩
    have h4 : n + 1 / 2 < r₄ := by
      by_contra! h
      exact h34'.not_ge (ha1 ⟨h3.le, by linarith⟩ ⟨by linarith, h⟩ h34.le)
    have h4' : wave g r₄ ≤ wave g (n + 3 / 4) := by
      rcases le_total r₄ (n + 3 / 4) with h | h
      · exact hm2 ⟨h4.le, h⟩ ⟨by linarith, le_rfl⟩ h
      · exact ha2 ⟨le_rfl, by linarith⟩ ⟨h, by linarith⟩ h
    have h1 : n + 1 / 4 < r₁ := by
      by_contra! h
      linarith [hlt _ ⟨h, h3.le⟩]
    have h3' : n + 1 / 2 < r₃ := by
      by_contra! h
      exact h13.not_ge (ha1 ⟨h1.le, by linarith⟩ ⟨h3.le, h⟩ (by linarith))
    have h3'' : n + 3 / 4 < r₃ := by
      by_contra! h
      rcases le_total r₂ (n + 1 / 2) with h5 | h5
      · linarith [ha1 ⟨h1.le, by linarith⟩ ⟨by linarith, h5⟩ h12.le]
      · exact h32.not_ge (hm2 ⟨h5, by linarith⟩ ⟨h3'.le, h⟩ h23.le)
    exact h34'.not_ge (ha2 ⟨h3''.le, by linarith⟩ ⟨by linarith, by linarith⟩ h34.le)
  · obtain ⟨n, hn, hn', hm1, ha1, hm2, ha2, -⟩ := exists_shape g h0 hne
    have h2 : n + 1 / 4 < r₂ := by
      by_contra! h
      exact h21.not_ge (hm1 ⟨by linarith, by linarith⟩ ⟨by linarith, h⟩ h12.le)
    have h3 : n + 1 / 2 < r₃ := by
      by_contra! h
      exact h23'.not_ge (ha1 ⟨h2.le, by linarith⟩ ⟨by linarith, h⟩ h23.le)
    have h4 : n + 3 / 4 < r₄ := by
      by_contra! h
      exact h43.not_ge (hm2 ⟨h3.le, by linarith⟩ ⟨by linarith, h⟩ h34.le)
    exact h45'.not_ge (ha2 ⟨h4.le, by linarith⟩ ⟨by linarith, by linarith⟩ h45.le)

/-- The wave comes close to each number in the unit interval arbitrarily late. -/
theorem Restless.exists_near {w : ℝ → ℝ} (hw : Restless w) {y : ℝ} (hy : y ∈ Icc (0 : ℝ) 1)
    {δ : ℝ} (hδ : 0 < δ) (S : ℝ) : ∃ s ≥ S, |w s - y| < δ := by
  rw [← closure_Ioo zero_ne_one] at hy
  obtain ⟨a, ha, hya⟩ := Metric.mem_closure_iff.mp hy (δ / 2) (by linarith)
  obtain ⟨c₁, c₂, c₃, h1, h2, h3, h4, h⟩ := hw.pattern ha.1
    (lt_min ha.2 (lt_add_of_pos_right a (half_pos hδ))) (min_le_left _ _)
  obtain ⟨p₀, p₁, p₂, p₃, p₄, hS, h01, -, -, -, -, hp₁, -⟩ := h S
  refine ⟨p₁, by linarith, ?_⟩
  have h5 := h4.trans_le (min_le_right _ _)
  rw [Real.dist_eq, abs_sub_lt_iff] at hya
  rw [hp₁, abs_sub_lt_iff]
  constructor <;> linarith [hya.1, hya.2]

end TopologyByExample.RestlessWaves
