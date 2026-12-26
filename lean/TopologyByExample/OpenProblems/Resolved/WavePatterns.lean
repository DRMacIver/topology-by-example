/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.WaveShift
import Mathlib.Tactic

/-!
# Patterns in the wave

If the wave runs, up to a small error, through `1, x, 1, y, 1` with `x > 0 > y` and without
other turns, then `x` is close to one of the levels and `y` is close to `x - 1`. It does not run
through `-1, x, -1, y, -1` with `x < 0 < y`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.ZigzagPath

section Pattern

private theorem block_right (i : ℕ) {t : ℝ} (h0 : -2 ≤ t) (h1 : t ≤ 8 - 4 * ex (expo (i + 1))) :
    wave (12 * ((i + 1 : ℕ) : ℝ) + t) =
      1 - min |t| (min |t - (2 - 2 * ex (expo (i + 1)))| |t - (6 - 4 * ex (expo (i + 1)))|) := by
  have e0 := ex_pos (expo (i + 1))
  have e1 := ex_lt_one (expo (i + 1))
  rcases le_total 0 t with h | h
  · rw [wave_add _ h (by linarith)]
    rcases le_or_gt t (6 - 4 * ex (expo (i + 1))) with h2 | h2
    · rw [zig, ite_eq_left h2]
    · rw [zig_five e0.le e1.le h2.le h1, abs_of_nonneg h, abs_of_nonneg (by linarith),
        abs_of_nonneg (by linarith : 0 ≤ t - (6 - 4 * _)), min_eq_right (a := t - _) (by linarith),
        min_eq_right (by linarith)]
      ring
  · have h3 : 12 * ((i + 1 : ℕ) : ℝ) + t = 12 * (i : ℝ) + (12 + t) := by push_cast; ring
    rw [h3, wave_add _ (by linarith) (by linarith), zig_ten (ex_pos _).le (by linarith),
      min_eq_left, abs_of_nonpos h]
    · ring
    · refine le_min ?_ ?_ <;>
      · rw [abs_of_nonpos h, abs_of_nonpos (by linarith)]
        linarith

private theorem block_left (i : ℕ) {t : ℝ} (h0 : 6 - 4 * ex (expo i) ≤ t) (h1 : t ≤ 12) :
    wave (12 * (i : ℝ) + t) =
      -1 + min |t - (8 - 4 * ex (expo i))| (min |t - (10 - 2 * ex (expo i))| |t - 10|) := by
  have e0 := ex_pos (expo i)
  have e1 := ex_lt_one (expo i)
  rw [wave_add _ (by linarith) h1]
  rcases h0.eq_or_lt with h2 | h2
  · rw [zig_five e0.le e1.le h0 (by linarith), min_eq_left, abs_of_nonpos (by linarith)]
    · ring
    · refine le_min ?_ ?_ <;>
      · rw [abs_of_nonpos (by linarith), abs_of_nonpos (by linarith)]
        linarith
  · rw [zig, ite_eq_right (not_le.2 h2)]

/-- Core of the first pattern lemma, inside one block. -/
private theorem core_right {e x y ε t₀ t₁ t₂ t₃ t₄ : ℝ} {m : ℝ → ℝ}
    (hm : ∀ t, m t = min |t| (min |t - (2 - 2 * e)| |t - (6 - 4 * e)|)) (e0 : 0 < e) (e1 : e < 1)
    (hε : 0 < ε) (h01 : t₀ < t₁) (h12 : t₁ < t₂) (h23 : t₂ < t₃) (h34 : t₃ < t₄)
    (hx1 : x + 4 * ε < 1) (hy0 : y + ε < 0) (hε1 : ε < 1 / 10)
    (m0 : m t₀ ≤ ε) (m1 : 1 - x - ε ≤ m t₁) (m2 : m t₂ ≤ ε) (m3 : 1 - y - ε ≤ m t₃)
    (m4 : m t₄ ≤ ε) (H1 : ∀ t ∈ Icc t₀ t₂, m t ≤ 1 - x + ε)
    (H2 : ∀ t ∈ Icc t₂ t₄, m t ≤ 1 - y + ε) : |x - e| ≤ 2 * ε ∧ |y - (e - 1)| ≤ 2 * ε := by
  have small {t : ℝ} (h : m t ≤ ε) : |t| ≤ ε ∨ |t - (2 - 2 * e)| ≤ ε ∨ |t - (6 - 4 * e)| ≤ ε := by
    rwa [hm, min_le_iff, min_le_iff] at h
  have large {t c : ℝ} (h : c ≤ m t) :
      c ≤ |t| ∧ c ≤ |t - (2 - 2 * e)| ∧ c ≤ |t - (6 - 4 * e)| := by
    rwa [hm, le_min_iff, le_min_iff] at h
  obtain ⟨a1, a2, a3⟩ := large m3
  obtain ⟨b1, b2, -⟩ := large m1
  have s0 : -ε ≤ t₀ := by
    rcases small m0 with h | h | h <;> linarith [(abs_le.1 h).1]
  have s4 : t₄ ≤ 6 - 4 * e + ε := by
    rcases small m4 with h | h | h <;> linarith [(abs_le.1 h).2]
  have c3 : t₃ < 5 - 4 * e := by
    rcases le_abs.1 a3 with h | h <;> linarith
  have c3' : 3 - 2 * e < t₃ := by
    rcases le_abs.1 a1 with h | h
    · rcases le_abs.1 a2 with h' | h' <;> linarith
    · linarith
  have s2 : t₂ ≤ 2 - 2 * e + ε := by
    rcases small m2 with h | h | h
    · linarith [(abs_le.1 h).2]
    · linarith [(abs_le.1 h).2]
    · linarith [(abs_le.1 h).1]
  have s4' : 6 - 4 * e - ε ≤ t₄ := by
    rcases small m4 with h | h | h
    · linarith [(abs_le.1 h).2]
    · linarith [(abs_le.1 h).2]
    · linarith [(abs_le.1 h).1]
  have c1 : 3 * ε < t₁ := by
    rcases le_abs.1 b1 with h | h <;> linarith
  have c1' : t₁ < 2 - 2 * e - 3 * ε := by
    rcases le_abs.1 b2 with h | h <;> linarith
  have s0' : t₀ ≤ ε := by
    rcases small m0 with h | h | h
    · linarith [(abs_le.1 h).2]
    · linarith [(abs_le.1 h).1]
    · linarith [(abs_le.1 h).1]
  have s2' : 2 - 2 * e - ε ≤ t₂ := by
    rcases small m2 with h | h | h
    · linarith [(abs_le.1 h).2]
    · linarith [(abs_le.1 h).1]
    · linarith [(abs_le.1 h).1]
  have k1 : 1 - e ≤ 1 - x + ε := by
    refine le_trans ?_ (H1 (1 - e) ⟨by linarith, by linarith⟩)
    rw [hm]
    refine le_min ?_ (le_min ?_ ?_)
    · exact le_abs_self _
    · exact le_abs.2 (Or.inr (by linarith))
    · exact le_abs.2 (Or.inr (by linarith))
  have k2 : 2 - e ≤ 1 - y + ε := by
    refine le_trans ?_ (H2 (4 - 3 * e) ⟨by linarith, by linarith⟩)
    rw [hm]
    refine le_min ?_ (le_min ?_ ?_)
    · exact le_abs.2 (Or.inl (by linarith))
    · exact le_abs.2 (Or.inl (by linarith))
    · exact le_abs.2 (Or.inr (by linarith))
  have k3 : 1 - x - ε ≤ 1 - e := by
    rw [abs_of_nonneg (by linarith)] at b1
    rw [abs_of_nonpos (by linarith)] at b2
    linarith
  have k4 : 1 - y - ε ≤ 2 - e := by
    rw [abs_of_nonneg (by linarith)] at a2
    rw [abs_of_nonpos (by linarith)] at a3
    linarith
  constructor <;> rw [abs_le] <;> constructor <;> linarith

/-- The pattern `1, x, 1, y, 1` with `x > 0 > y` in the wave. -/
public theorem pattern_right {s₀ s₁ s₂ s₃ s₄ x y ε : ℝ} (hs : 12 ≤ s₀) (hε : 0 < ε)
    (h01 : s₀ < s₁) (h12 : s₁ < s₂) (h23 : s₂ < s₃) (h34 : s₃ < s₄) (hx0 : 0 < x)
    (hx1 : x + 4 * ε < 1) (hy0 : y + ε < 0) (hy1 : -1 < y - ε) (hε1 : ε < 1 / 10)
    (m0 : 1 - ε ≤ wave s₀) (m1 : wave s₁ ≤ x + ε) (m2 : 1 - ε ≤ wave s₂) (m3 : wave s₃ ≤ y + ε)
    (m4 : 1 - ε ≤ wave s₄) (H1 : ∀ s ∈ Icc s₀ s₂, x - ε ≤ wave s)
    (H2 : ∀ s ∈ Icc s₂ s₄, y - ε ≤ wave s) :
    ∃ j, |x - ex j| ≤ 2 * ε ∧ |y - (ex j - 1)| ≤ 2 * ε := by
  have hno {s : ℝ} (h : s ∈ Icc s₀ s₄) : wave s ≠ -1 := by
    rcases le_total s s₂ with h' | h'
    · have := H1 s ⟨h.1, h'⟩; linarith
    · have := H2 s ⟨h', h.2⟩; linarith
  have right (i : ℕ) (h0 : 12 * ((i + 1 : ℕ) : ℝ) - 2 ≤ s₀)
      (h4 : s₄ ≤ 12 * ((i + 1 : ℕ) : ℝ) + (8 - 4 * ex (expo (i + 1)))) :
      ∃ j, |x - ex j| ≤ 2 * ε ∧ |y - (ex j - 1)| ≤ 2 * ε := by
    obtain ⟨c, hc⟩ : ∃ c : ℝ, c = 12 * ((i + 1 : ℕ) : ℝ) := ⟨_, rfl⟩
    rw [← hc] at h0 h4
    let e := ex (expo (i + 1))
    let m : ℝ → ℝ := fun t ↦ min |t| (min |t - (2 - 2 * e)| |t - (6 - 4 * e)|)
    have hw {s : ℝ} (h : s ∈ Icc s₀ s₄) : wave s = 1 - m (s - c) := by
      have := block_right i (t := s - c) (by linarith [h.1]) (by linarith [h.2])
      rwa [← hc, add_sub_cancel] at this
    refine ⟨expo (i + 1), core_right (m := m) (t₀ := s₀ - c) (t₁ := s₁ - c) (t₂ := s₂ - c)
      (t₃ := s₃ - c) (t₄ := s₄ - c) (fun _ ↦ rfl) (ex_pos _) (ex_lt_one _) hε (by linarith)
      (by linarith) (by linarith) (by linarith) hx1 hy0 hε1 ?_ ?_ ?_ ?_ ?_ (fun t ht ↦ ?_)
      fun t ht ↦ ?_⟩
    · rw [hw ⟨by linarith, by linarith⟩] at m0; linarith
    · rw [hw ⟨by linarith, by linarith⟩] at m1; linarith
    · rw [hw ⟨by linarith, by linarith⟩] at m2; linarith
    · rw [hw ⟨by linarith, by linarith⟩] at m3; linarith
    · rw [hw ⟨by linarith, by linarith⟩] at m4; linarith
    · have := H1 (t + c) ⟨by linarith [ht.1], by linarith [ht.2]⟩
      rw [hw ⟨by linarith [ht.1], by linarith [ht.2]⟩, add_sub_cancel_right] at this
      linarith
    · have := H2 (t + c) ⟨by linarith [ht.1], by linarith [ht.2]⟩
      rw [hw ⟨by linarith [ht.1], by linarith [ht.2]⟩, add_sub_cancel_right] at this
      linarith
  obtain ⟨i, t, ht0, ht1, rfl⟩ := exists_block (by linarith : 0 ≤ s₀)
  have e0 := ex_pos (expo i)
  have e1 := ex_lt_one (expo i)
  have node {v : ℝ} (hv : v ≤ 12) (hv' : t ≤ v) (hz : zig (ex (expo i)) v = -1) :
      s₄ < 12 * i + v := by
    by_contra! h
    exact hno ⟨by linarith, h⟩ (by rw [wave_add i (by linarith) hv, hz])
  rcases le_or_gt t (8 - 4 * ex (expo i)) with h1 | h1
  · have h2 := node (by linarith) h1 (by
      rw [zig_five e0.le e1.le (by linarith) le_rfl]; ring)
    obtain ⟨i', rfl⟩ : ∃ i', i = i' + 1 := by
      refine Nat.exists_eq_succ_of_ne_zero ?_
      rintro rfl
      norm_num at hs; linarith
    exact right i' (by linarith) h2.le
  rcases le_or_gt t (10 - 2 * ex (expo i)) with h2 | h2
  · exfalso
    have h3 := node (by linarith) h2 (by rw [zig_seven e0.le (by linarith) le_rfl]; ring)
    have hw {s : ℝ} (h : s ∈ Icc (12 * (i : ℝ) + t) s₄) :
        wave s = -1 + min (s - 12 * i - (8 - 4 * ex (expo i)))
          (10 - 2 * ex (expo i) - (s - 12 * i)) := by
      have := block_left i (t := s - 12 * i) (by linarith [h.1]) (by linarith [h.2])
      rw [add_sub_cancel] at this
      rw [this, abs_of_nonneg (by linarith [h.1]),
        min_eq_left (a := |s - 12 * i - (10 - 2 * ex (expo i))|), abs_of_nonpos (by linarith [h.2])]
      · ring_nf
      · rw [abs_of_nonpos (by linarith [h.2]), abs_of_nonpos (by linarith [h.2])]; linarith
    rw [hw ⟨by linarith, by linarith⟩] at m0 m1 m2
    have k0 := min_le_left (12 * (i : ℝ) + t - 12 * i - (8 - 4 * ex (expo i)))
      (10 - 2 * ex (expo i) - (12 * i + t - 12 * i))
    have k2 := min_le_right (s₂ - 12 * i - (8 - 4 * ex (expo i)))
      (10 - 2 * ex (expo i) - (s₂ - 12 * i))
    have k1 : 2 - ε ≤ min (s₁ - 12 * i - (8 - 4 * ex (expo i)))
      (10 - 2 * ex (expo i) - (s₁ - 12 * i)) := le_min (by linarith) (by linarith)
    linarith
  rcases le_or_gt t 10 with h3 | h3
  · exfalso
    rw [block_left i (by linarith) (by linarith)] at m0
    have k1 := (min_le_right |t - (8 - 4 * ex (expo i))|
      (min |t - (10 - 2 * ex (expo i))| |t - 10|)).trans (min_le_left _ _) |>.trans_eq
        (abs_of_nonneg (by linarith : 0 ≤ t - (10 - 2 * ex (expo i))))
    have k2 := (min_le_right |t - (8 - 4 * ex (expo i))|
      (min |t - (10 - 2 * ex (expo i))| |t - 10|)).trans (min_le_right _ _) |>.trans_eq
        (abs_of_nonpos (by linarith : t - 10 ≤ 0))
    linarith
  · have h4 : s₄ < 12 * ((i + 1 : ℕ) : ℝ) + (8 - 4 * ex (expo (i + 1))) := by
      by_contra! h
      have f0 := ex_pos (expo (i + 1))
      have f1 := ex_lt_one (expo (i + 1))
      refine hno ⟨?_, h⟩ ?_
      · push_cast; linarith
      · rw [wave_add _ (by linarith) (by linarith), zig_five f0.le f1.le (by linarith) le_rfl]; ring
    exact right i (by push_cast; linarith) h4.le

/-- The pattern `-1, x, -1, y, -1` with `x < 0 < y` does not occur. -/
public theorem pattern_left {s₀ s₁ s₂ s₃ s₄ x y ε : ℝ} (hs : 0 ≤ s₀) (hε : 0 < ε)
    (h01 : s₀ < s₁) (h12 : s₁ < s₂) (h23 : s₂ < s₃) (h34 : s₃ < s₄) (hx0 : x + ε < 0)
    (hx1 : -1 + 3 * ε < x) (hy0 : 0 < y - ε) (hy1 : y + ε < 1) (hε1 : ε < 1 / 10)
    (m0 : wave s₀ ≤ -1 + ε) (m1 : x - ε ≤ wave s₁) (m2 : wave s₂ ≤ -1 + ε) (m3 : y - ε ≤ wave s₃)
    (m4 : wave s₄ ≤ -1 + ε) (H1 : ∀ s ∈ Icc s₀ s₂, wave s ≤ x + ε)
    (H2 : ∀ s ∈ Icc s₂ s₄, wave s ≤ y + ε) : False := by
  have hno {s : ℝ} (h : s ∈ Icc s₀ s₄) : wave s ≠ 1 := by
    rcases le_total s s₂ with h' | h'
    · have := H1 s ⟨h.1, h'⟩; linarith
    · have := H2 s ⟨h', h.2⟩; linarith
  obtain ⟨i, t, ht0, ht1, rfl⟩ := exists_block hs
  have e0 := ex_pos (expo i)
  have e1 := ex_lt_one (expo i)
  obtain ⟨e, he⟩ : ∃ e, e = ex (expo i) := ⟨_, rfl⟩
  rw [← he] at e0 e1
  have node {v : ℝ} (hv : v ≤ 12) (hv' : t ≤ v) (hz : zig e v = 1) : s₄ < 12 * i + v := by
    by_contra! h
    exact hno ⟨by linarith, h⟩ (by rw [wave_add i (by linarith) hv, ← he, hz])
  rcases le_or_gt t (2 - 2 * e) with h1 | h1
  · rw [wave_add i ht0 ht1.le, ← he] at m0
    rcases le_total t (1 - e) with h | h
    · rw [zig_one e1.le ht0 h] at m0; linarith
    · rw [zig_two e1.le h h1] at m0; linarith
  rcases le_or_gt t (6 - 4 * e) with h2 | h2
  · have h3 := node (by linarith) h2 (by rw [zig_four e1.le (by linarith) le_rfl]; ring)
    have hw {s : ℝ} (h : s ∈ Icc (12 * (i : ℝ) + t) s₄) :
        (s - 12 * i ≤ 4 - 3 * e ∧ wave s = 3 - 2 * e - (s - 12 * i)) ∨
        (4 - 3 * e ≤ s - 12 * i ∧ wave s = s - 12 * i - 5 + 4 * e) := by
      have h4 := wave_add i (t := s - 12 * i) (by linarith [h.1]) (by linarith [h.2])
      rw [add_sub_cancel, ← he] at h4
      rcases le_total (s - 12 * i) (4 - 3 * e) with h' | h'
      · exact Or.inl ⟨h', by rw [h4, zig_three e1.le (by linarith [h.1]) h']⟩
      · exact Or.inr ⟨h', by rw [h4, zig_four e1.le h' (by linarith [h.2])]⟩
    rcases hw (s := 12 * i + t) ⟨le_rfl, by linarith⟩ with ⟨a, b⟩ | ⟨a, b⟩ <;>
    rcases hw (s := s₁) ⟨by linarith, by linarith⟩ with ⟨a', b'⟩ | ⟨a', b'⟩ <;>
    rcases hw (s := s₂) ⟨by linarith, by linarith⟩ with ⟨a'', b''⟩ | ⟨a'', b''⟩ <;>
    linarith
  · have h3 := node le_rfl ht1.le (zig_twelve e0.le)
    let m : ℝ → ℝ := fun t ↦ min |t - (8 - 4 * e)| (min |t - (10 - 2 * e)| |t - 10|)
    have hw {s : ℝ} (h : s ∈ Icc (12 * (i : ℝ) + t) s₄) : wave s = -1 + m (s - 12 * i) := by
      have := block_left i (t := s - 12 * i) (by linarith [h.1]) (by linarith [h.2])
      rwa [add_sub_cancel, ← he] at this
    have small {t : ℝ} (h : m t ≤ ε) :
        |t - (8 - 4 * e)| ≤ ε ∨ |t - (10 - 2 * e)| ≤ ε ∨ |t - 10| ≤ ε := by
      rwa [min_le_iff, min_le_iff] at h
    have large {t c : ℝ} (h : c ≤ m t) :
        c ≤ |t - (8 - 4 * e)| ∧ c ≤ |t - (10 - 2 * e)| ∧ c ≤ |t - 10| := by
      rwa [le_min_iff, le_min_iff] at h
    rw [hw ⟨by linarith, by linarith⟩] at m0 m1 m2 m3 m4
    obtain ⟨-, a2, a3⟩ := large (by linarith : 1 + y - ε ≤ m (s₃ - 12 * i))
    obtain ⟨b1, -, -⟩ := large (by linarith : 1 + x - ε ≤ m (s₁ - 12 * i))
    have c4 : s₄ - 12 * i ≤ 10 + ε := by
      rcases small (by linarith : m (s₄ - 12 * i) ≤ ε) with h | h | h <;>
        linarith [(abs_le.1 h).2]
    have c3 : s₃ - 12 * i < 9 := by
      rcases le_abs.1 a3 with h | h <;> linarith
    have c3' : s₃ - 12 * i < 9 - 2 * e := by
      rcases le_abs.1 a2 with h | h <;> linarith
    have c2 : s₂ - 12 * i ≤ 8 - 4 * e + ε := by
      rcases small (by linarith : m (s₂ - 12 * i) ≤ ε) with h | h | h
      · linarith [(abs_le.1 h).2]
      · linarith [(abs_le.1 h).1]
      · linarith [(abs_le.1 h).1]
    have c0 : 8 - 4 * e - ε ≤ 12 * i + t - 12 * i := by
      rcases small (by linarith : m (12 * i + t - 12 * i) ≤ ε) with h | h | h <;>
        linarith [(abs_le.1 h).1]
    rcases le_abs.1 b1 with h | h <;> linarith

end Pattern

end TopologyByExample.OpenProblems.Resolved.ZigzagPath
