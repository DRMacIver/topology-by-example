/-
Copyright (c) 2026 Conrad Conrad. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Conrad Conrad
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic


/-!
# Polygonal walks through a sequence of vertices

`walk V N` is the continuous function `ℝ → ℝ` which equals `V 0` on `(-∞, 0]`,
runs linearly from `V i` to `V (i+1)` on `[i, i+1]` for `i < N`, and equals `V N` on `[N, ∞)`.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Conrad Conrad.
-/

@[expose] public section


open Set

namespace TopologyByExample.OpenProblems.Resolved.KuratowskiComposants

/-- Clamp a real number to `[0, 1]`. -/
noncomputable def clamp (u : ℝ) : ℝ := max 0 (min 1 u)

lemma clamp_of_nonpos {u : ℝ} (h : u ≤ 0) : clamp u = 0 := by
  unfold clamp
  exact max_eq_left (le_trans (min_le_right _ _) h)

lemma clamp_of_one_le {u : ℝ} (h : 1 ≤ u) : clamp u = 1 := by
  unfold clamp
  rw [min_eq_left h]
  exact max_eq_right zero_le_one

lemma clamp_of_mem {u : ℝ} (h0 : 0 ≤ u) (h1 : u ≤ 1) : clamp u = u := by
  unfold clamp
  rw [min_eq_right h1, max_eq_right h0]

lemma continuous_clamp : Continuous clamp :=
  continuous_const.max (continuous_const.min continuous_id)

/-- The polygonal walk through the vertices `V 0, V 1, …, V N` with unit-time laps. -/
noncomputable def walk (V : ℕ → ℝ) : ℕ → ℝ → ℝ
  | 0, _ => V 0
  | N + 1, t => walk V N t + (V (N + 1) - V N) * clamp (t - N)

lemma walk_succ (V : ℕ → ℝ) (N : ℕ) (t : ℝ) :
    walk V (N + 1) t = walk V N t + (V (N + 1) - V N) * clamp (t - N) := rfl

lemma continuous_walk (V : ℕ → ℝ) (N : ℕ) : Continuous (walk V N) := by
  induction N with
  | zero => exact continuous_const
  | succ N ih =>
    have : walk V (N + 1) = fun t => walk V N t + (V (N + 1) - V N) * clamp (t - N) := by
      funext t; rfl
    rw [this]
    exact ih.add (continuous_const.mul
      (continuous_clamp.comp (continuous_id.sub continuous_const)))

lemma walk_of_ge (V : ℕ → ℝ) (N : ℕ) (t : ℝ) (h : (N : ℝ) ≤ t) : walk V N t = V N := by
  induction N with
  | zero => rfl
  | succ N ih =>
    have h' : (N : ℝ) + 1 ≤ t := by exact_mod_cast h
    rw [walk_succ, ih (by linarith), clamp_of_one_le (by linarith)]
    ring

lemma walk_of_le (V : ℕ → ℝ) (M : ℕ) (t : ℝ) (ht : t ≤ M) (N : ℕ) (hN : M ≤ N) :
    walk V N t = walk V M t := by
  induction N, hN using Nat.le_induction with
  | base => rfl
  | succ N hN ih =>
    have : (M : ℝ) ≤ N := by exact_mod_cast hN
    rw [walk_succ, ih, clamp_of_nonpos (by linarith)]
    ring

lemma walk_nonpos (V : ℕ → ℝ) (N : ℕ) (t : ℝ) (ht : t ≤ 0) : walk V N t = V 0 := by
  rw [walk_of_le V 0 t (by simpa using ht) N (Nat.zero_le _)]
  rfl

lemma walk_lap (V : ℕ → ℝ) {i N : ℕ} (hi : i < N) {t : ℝ} (h0 : (i : ℝ) ≤ t)
    (h1 : t ≤ i + 1) : walk V N t = V i + (V (i + 1) - V i) * (t - i) := by
  rw [walk_of_le V (i + 1) t (by push_cast; exact h1) N hi, walk_succ, walk_of_ge V i t h0,
    clamp_of_mem (by linarith) (by linarith)]

lemma walk_vertex (V : ℕ → ℝ) {i N : ℕ} (hi : i ≤ N) : walk V N i = V i := by
  rw [walk_of_le V i i le_rfl N hi, walk_of_ge V i i le_rfl]

lemma exists_lap {t : ℝ} {m : ℕ} (h0 : 0 < t) (h1 : t ≤ m) :
    ∃ i : ℕ, i < m ∧ (i : ℝ) ≤ t ∧ t ≤ i + 1 := by
  obtain ⟨i, hi⟩ : ∃ i, ⌈t⌉₊ = i + 1 :=
    Nat.exists_eq_succ_of_ne_zero (Nat.ceil_pos.mpr h0).ne'
  refine ⟨i, ?_, ?_, ?_⟩
  · have := Nat.ceil_le.mpr h1
    omega
  · have := Nat.ceil_lt_add_one h0.le
    rw [hi] at this
    push_cast at this
    linarith
  · have := Nat.le_ceil t
    rw [hi] at this
    push_cast at this
    exact this

/-- A walk stays in any interval containing the vertices visited so far. -/
lemma walk_mem_hull (V : ℕ → ℝ) {m N : ℕ} (hm : m ≤ N) {c d : ℝ}
    (hV : ∀ i, i ≤ m → V i ∈ Icc c d) {t : ℝ} (ht : t ≤ m) : walk V N t ∈ Icc c d := by
  rcases le_or_gt t 0 with h0 | h0
  · rw [walk_nonpos V N t h0]
    exact hV 0 (Nat.zero_le _)
  · obtain ⟨i, him, hit, hti⟩ := exists_lap h0 ht
    rw [walk_lap V (lt_of_lt_of_le him hm) hit hti]
    have h1 := hV i (by omega)
    have h2 := hV (i + 1) (by omega)
    have hl0 : 0 ≤ t - i := by linarith
    have hl1 : 0 ≤ 1 - (t - i) := by linarith
    constructor
    · nlinarith [mul_nonneg hl0 (sub_nonneg.mpr h2.1), mul_nonneg hl1 (sub_nonneg.mpr h1.1)]
    · nlinarith [mul_nonneg hl0 (sub_nonneg.mpr h2.2), mul_nonneg hl1 (sub_nonneg.mpr h1.2)]

/-- Inside one lap, any interval `[c, d]` of values around the current value which lies in the
range of the lap is exactly the image of a time interval around the current time. -/
lemma lap_interval (V : ℕ → ℝ) {i N : ℕ} (hi : i < N) {t c d : ℝ} (ht0 : (i : ℝ) ≤ t)
    (ht1 : t ≤ i + 1) (hc : c ≤ walk V N t) (hd : walk V N t ≤ d)
    (hcV : c ∈ uIcc (V i) (V (i + 1))) (hdV : d ∈ uIcc (V i) (V (i + 1))) :
    ∃ u v, (i : ℝ) ≤ u ∧ u ≤ t ∧ t ≤ v ∧ v ≤ i + 1 ∧
      walk V N '' Icc u v ⊆ Icc c d ∧ Icc c d ⊆ walk V N '' Icc u v := by
  have hcont : Continuous (walk V N) := continuous_walk V N
  have hgi : walk V N i = V i := walk_vertex V hi.le
  have hgi1 : walk V N ((i : ℝ) + 1) = V (i + 1) := by
    have := walk_vertex V (N := N) (i := i + 1) hi
    push_cast at this
    exact this
  have hform : ∀ s : ℝ, (i : ℝ) ≤ s → s ≤ i + 1 →
      walk V N s = V i + (V (i + 1) - V i) * (s - i) := fun s h0 h1 => walk_lap V hi h0 h1
  rcases le_total (V i) (V (i + 1)) with hle | hle
  · rw [uIcc_of_le hle] at hcV hdV
    have hmono : ∀ s s' : ℝ, (i : ℝ) ≤ s → s ≤ s' → s' ≤ i + 1 →
        walk V N s ≤ walk V N s' := by
      intro s s' h0 h h1
      rw [hform s h0 (h.trans h1), hform s' (h0.trans h) h1]
      nlinarith [mul_le_mul_of_nonneg_left (sub_le_sub_right h (i : ℝ)) (sub_nonneg.mpr hle)]
    obtain ⟨u, hu, hgu⟩ : c ∈ walk V N '' Icc (i : ℝ) t :=
      intermediate_value_Icc ht0 hcont.continuousOn ⟨by rw [hgi]; exact hcV.1, hc⟩
    obtain ⟨v, hv, hgv⟩ : d ∈ walk V N '' Icc t ((i : ℝ) + 1) :=
      intermediate_value_Icc ht1 hcont.continuousOn ⟨hd, by rw [hgi1]; exact hdV.2⟩
    refine ⟨u, v, hu.1, hu.2, hv.1, hv.2, ?_, ?_⟩
    · rintro _ ⟨s, hs, rfl⟩
      exact ⟨hgu ▸ hmono u s hu.1 hs.1 (hs.2.trans hv.2),
        hgv ▸ hmono s v (hu.1.trans hs.1) hs.2 hv.2⟩
    · have := intermediate_value_Icc (hu.2.trans hv.1) (hcont.continuousOn (s := Icc u v))
      rwa [hgu, hgv] at this
  · rw [uIcc_of_ge hle] at hcV hdV
    have hanti : ∀ s s' : ℝ, (i : ℝ) ≤ s → s ≤ s' → s' ≤ i + 1 →
        walk V N s' ≤ walk V N s := by
      intro s s' h0 h h1
      rw [hform s h0 (h.trans h1), hform s' (h0.trans h) h1]
      nlinarith [mul_le_mul_of_nonneg_left (sub_le_sub_right h (i : ℝ)) (sub_nonneg.mpr hle)]
    obtain ⟨u, hu, hgu⟩ : d ∈ walk V N '' Icc (i : ℝ) t :=
      intermediate_value_Icc' ht0 hcont.continuousOn ⟨hd, by rw [hgi]; exact hdV.2⟩
    obtain ⟨v, hv, hgv⟩ : c ∈ walk V N '' Icc t ((i : ℝ) + 1) :=
      intermediate_value_Icc' ht1 hcont.continuousOn ⟨by rw [hgi1]; exact hcV.1, hc⟩
    refine ⟨u, v, hu.1, hu.2, hv.1, hv.2, ?_, ?_⟩
    · rintro _ ⟨s, hs, rfl⟩
      exact ⟨hgv ▸ hanti s v (hu.1.trans hs.1) hs.2 hv.2,
        hgu ▸ hanti u s hu.1 hs.1 (hs.2.trans hv.2)⟩
    · have := intermediate_value_Icc' (hu.2.trans hv.1) (hcont.continuousOn (s := Icc u v))
      rwa [hgu, hgv] at this

end TopologyByExample.OpenProblems.Resolved.KuratowskiComposants
