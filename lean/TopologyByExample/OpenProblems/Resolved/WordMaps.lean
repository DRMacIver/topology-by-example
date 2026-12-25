/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GoodMaps
public import TopologyByExample.OpenProblems.Resolved.CircleFold
public import TopologyByExample.OpenProblems.Resolved.WordPaths
import Mathlib.Tactic

/-!
# Words which define good maps of the circle

A word of up and down steps with positive sum defines a map of the circle of degree one. We show
that the words whose maps are good have the closure properties which are needed for the reduction
of cyclic words.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set hiding up
open Function Topology

namespace TopologyByExample.OpenProblems.Resolved.GoodMaps

open CircleLogs CyclicWords FoldLift

/-! ### The map of a word -/

/-- The map of the circle which is given by the path of a word. -/
public structure IsWordMap (w : List ℝ) (g : Circle → Circle) : Prop where
  /-- The map has degree one. -/
  degOne : DegOne g
  /-- The map is given by the path. -/
  eq : ∀ s ∈ Icc (0 : ℝ) w.length, g (wrap w.length s) = wrap w.sum (path w s)

public theorem wrap_mul (r s t : ℝ) : wrap r s * wrap r t = wrap r (s + t) := by
  unfold wrap
  rw [← Circle.exp_add]
  congr 1
  ring

public theorem wrap_zero (r : ℝ) : wrap r 0 = 1 := by
  unfold wrap
  rw [zero_div, mul_zero, Circle.exp_zero]

theorem wrap_mul_neg (r s : ℝ) : wrap r s * wrap r (-s) = 1 := by
  rw [wrap_mul, add_neg_cancel, wrap_zero]

/-- A periodic function defines a function on the circle. -/
public theorem exists_descend {M : ℝ} (hM : 0 < M) {q : ℝ → ℝ} (hq : Continuous q) (h : q 0 = q M) :
    ∃ p : Circle → ℝ, Continuous p ∧ ∀ s ∈ Icc 0 M, p (wrap M s) = q s := by
  let W : Icc 0 M → Circle := fun s ↦ wrap M s
  have hW : Continuous W := by fun_prop
  have hWs : Surjective W := fun z ↦ by
    obtain ⟨s, h1, h2, h3⟩ := exists_wrap hM z 0
    exact ⟨⟨s, h1, by linarith⟩, h3⟩
  have hQ : IsQuotientMap W := hW.isClosedMap.isQuotientMap hW hWs
  have hqW : ∀ s t : Icc 0 M, W s = W t → q s = q t := by
    rintro ⟨s, hs0, hsM⟩ ⟨t, ht0, htM⟩ hst
    obtain ⟨m, hm⟩ := (wrap_eq_iff hM.ne').1 hst
    replace hm : s = t + m * M := hm
    have h1 : (m : ℝ) ≤ 1 := by
      by_contra! h1
      nlinarith
    have h2 : (-1 : ℝ) ≤ m := by
      by_contra! h2
      nlinarith
    have h3 : m ≤ 1 := by exact_mod_cast h1
    have h4 : -1 ≤ m := by exact_mod_cast h2
    clear hst
    change q s = q t
    obtain rfl | rfl | rfl : m = 0 ∨ m = 1 ∨ m = -1 := by omega
    · rw [Int.cast_zero, zero_mul, add_zero] at hm
      rw [hm]
    · push_cast at hm
      rw [show s = M by linarith, show t = 0 by linarith, h]
    · push_cast at hm
      rw [show s = 0 by linarith, show t = M by linarith, h]
  choose σ hσ using hWs
  refine ⟨fun z ↦ q (σ z), hQ.continuous_iff.2 ?_, fun s hs ↦ hqW (σ (wrap M s)) ⟨s, hs⟩ (hσ _)⟩
  exact (hq.comp continuous_subtypeVal).congr fun s ↦ (hqW (σ (W s)) s (hσ _)).symm

theorem length_pos_of_sum {w : List ℝ} (h : 0 < w.sum) : (0 : ℝ) < w.length := by
  rcases w with _ | ⟨x, w⟩
  · simp at h
  · rw [List.length_cons]
    positivity

theorem exists_isWordMap {w : List ℝ} (h : 0 < w.sum) : ∃ g, IsWordMap w g := by
  have hM := length_pos_of_sum h
  obtain ⟨p, hp, hp1⟩ := exists_descend hM
    (q := fun s ↦ 2 * Real.pi * (path w s / w.sum) - 2 * Real.pi * (s / w.length)) (by fun_prop)
    (by
      rw [path_of_nonpos w le_rfl, path_of_ge w le_rfl, div_self h.ne', div_self hM.ne']
      ring)
  refine ⟨fun z ↦ z * Circle.exp (p z), ⟨p, hp, fun z ↦ rfl⟩, fun s hs ↦ ?_⟩
  rw [hp1 s hs]
  unfold wrap
  rw [← Circle.exp_add]
  congr 1
  ring

theorem IsWordMap.unique {w : List ℝ} (h : 0 < w.sum) {g g' : Circle → Circle}
    (hg : IsWordMap w g) (hg' : IsWordMap w g') : g = g' := by
  funext z
  obtain ⟨s, h1, h2, rfl⟩ := exists_wrap (length_pos_of_sum h) z 0
  have hs : s ∈ Icc (0 : ℝ) w.length := ⟨h1, by linarith⟩
  rw [hg.eq s hs, hg'.eq s hs]

/-- The words whose maps are good. -/
@[expose] public def GoodWord (w : List ℝ) : Prop := 0 < w.sum ∧ ∃ g, IsWordMap w g ∧ Good g

/-! ### Rotations -/

theorem GoodWord.rotate {v w : List ℝ} (h : GoodWord (v ++ w)) : GoodWord (w ++ v) := by
  obtain ⟨h0, g, hg, hgood⟩ := h
  have hs : (w ++ v).sum = (v ++ w).sum := by rw [List.sum_append, List.sum_append, add_comm]
  have hl : (w ++ v).length = (v ++ w).length := by
    rw [List.length_append, List.length_append, add_comm]
  have hM := length_pos_of_sum h0
  have hlr : ((v ++ w).length : ℝ) = v.length + w.length := by
    rw [List.length_append, Nat.cast_add]
  have hsr : (v ++ w).sum = v.sum + w.sum := List.sum_append
  have hG := (good_mul_right (wrap (v ++ w).sum (-v.sum))).comp
    (hgood.comp (good_mul_right (wrap (v ++ w).length v.length)))
  refine ⟨hs ▸ h0, _, ⟨hG.1, fun s hs1 ↦ ?_⟩, hG⟩
  rw [hl] at hs1 ⊢
  rw [hs]
  simp only [comp_apply]
  rw [wrap_mul]
  have hv : (0 : ℝ) ≤ v.length := v.length.cast_nonneg
  have hw : (0 : ℝ) ≤ w.length := w.length.cast_nonneg
  rcases le_total s w.length with h1 | h1
  · rw [hg.eq _ ⟨by linarith [hs1.1], by linarith⟩, wrap_mul, path_append, path_append,
      path_of_ge v (by linarith [hs1.1]), path_of_nonpos v (t := s - w.length) (by linarith)]
    congr 1
    rw [add_sub_cancel_right]
    ring
  · rw [show s + v.length = s - w.length + (v ++ w).length by rw [hlr]; ring, wrap_add hM.ne',
      hg.eq _ ⟨by linarith, by linarith [hs1.2]⟩, wrap_mul, path_append, path_append,
      path_of_ge w h1, path_of_nonpos w (t := s - w.length - v.length) (by linarith [hs1.2]),
      ← wrap_add h0.ne', hsr]
    congr 1
    ring

/-! ### Folds -/

/-- The word of a fold. -/
noncomputable def foldWord (m l : ℕ) : List ℝ := up (m + l) ++ down l ++ up l

theorem sum_foldWord (m l : ℕ) : (foldWord m l).sum = m + l := by
  simp [foldWord, up, down]

theorem length_foldWord (m l : ℕ) : ((foldWord m l).length : ℝ) = m + 3 * l := by
  simp [foldWord, up, down]
  ring

theorem path_foldWord {m l : ℕ} {s : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ m + 3 * l) :
    path (foldWord m l) s = fold (m + l) (m + 2 * l) s := by
  have hm : (0 : ℝ) ≤ m := m.cast_nonneg
  have hl : (0 : ℝ) ≤ l := l.cast_nonneg
  have e1 : ((up (m + l)).length : ℝ) = m + l := by simp [up]
  have e2 : ((up (m + l) ++ down l).length : ℝ) = m + 2 * l := by simp [up, down]; ring
  have e3 : (up (m + l)).sum = m + l := by simp [up]
  have e4 : (down l).sum = -l := by simp [down]
  rw [foldWord, path_append, path_append, e1, e2]
  rcases le_total s (m + l) with h2 | h2
  · rw [path_of_nonpos (down l) (by linarith), path_of_nonpos (up l) (by linarith), up,
      path_replicate _ _ h0 (by push_cast; exact h2), fold_low (by linarith) h2]
    ring
  rw [path_of_ge (up (m + l)) (by rw [e1]; exact h2), e3]
  rcases le_total s (m + 2 * l) with h3 | h3
  · rw [path_of_nonpos (up l) (by linarith), down,
      path_replicate _ _ (by linarith) (by linarith), fold_mid h2 h3]
    ring
  · rw [path_of_ge (down l) (by simp only [down, List.length_replicate]; linarith), e4, up,
      path_replicate _ _ (by linarith) (by linarith), fold_high (by linarith) h3]
    ring

theorem good_foldWord {m l : ℕ} (hm : 0 < m) (hl : 0 < l) {k : Circle → Circle}
    (hk : IsWordMap (foldWord m l) k) : Good k := by
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  have hl' : (0 : ℝ) < l := by exact_mod_cast hl
  obtain ⟨M, hM⟩ : ∃ M : ℝ, M = m + 3 * l := ⟨_, rfl⟩
  obtain ⟨N, hN⟩ : ∃ N : ℝ, N = m + l := ⟨_, rfl⟩
  have hk1 : ∀ s ∈ Icc 0 M, k (wrap M s) = wrap N (fold (m + l) (m + 2 * l) s) := fun s hs ↦ by
    have := hk.eq s (by rw [length_foldWord, ← hM]; exact hs)
    rwa [length_foldWord, sum_foldWord, ← hM, ← hN, path_foldWord hs.1 (hM ▸ hs.2)] at this
  let c : ℝ := m / 2
  let k' : Circle → Circle := (fun z ↦ z * wrap N (-c)) ∘ k ∘ fun z ↦ z * wrap M c
  have hk'1 : DegOne k' :=
    (good_mul_right (wrap N (-c))).1.comp (hk.degOne.comp (good_mul_right (wrap M c)).1)
  have hMN : N + 2 * ((m / 2 + 2 * l) - (m / 2 + l) : ℝ) = M := by rw [hM, hN]; ring
  have hk' : Good k' := by
    refine good_fold (p := m / 2 + l) (q := m / 2 + 2 * l) (N := N) (by linarith) (by linarith)
      (by linarith) hk'1 fun s hs ↦ ?_
    rw [hMN] at hs ⊢
    change k (wrap M s * wrap M c) * wrap N (-c) = _
    rw [wrap_mul]
    have hc : c = m / 2 := rfl
    rcases le_total (s + c) M with h1 | h1
    · rw [hk1 _ ⟨by linarith [hs.1], h1⟩, wrap_mul]
      congr 1
      rcases le_total s (m / 2 + l) with h2 | h2
      · rw [fold_low (by linarith) (by linarith), fold_low (by linarith) h2]
        ring
      rcases le_total s (m / 2 + 2 * l) with h3 | h3
      · rw [fold_mid (by linarith) (by linarith), fold_mid h2 h3, hc]
        ring
      · rw [fold_high (by linarith) (by linarith), fold_high (by linarith) h3]
        ring
    · rw [show s + c = s + c - M + M by ring, wrap_add (by linarith : 0 < M).ne',
        hk1 _ ⟨by linarith, by linarith [hs.2]⟩, wrap_mul,
        fold_low (by linarith) (by linarith [hs.2]), fold_high (by linarith) (by linarith),
        ← wrap_add (by linarith : 0 < N).ne']
      congr 1
      rw [hM, hN]
      ring
  have h1 := (good_mul_right (wrap N c)).comp (hk'.comp (good_mul_right (wrap M (-c))))
  convert h1 using 1
  funext z
  simp only [k', comp_apply]
  rw [mul_assoc, wrap_mul, neg_add_cancel, wrap_zero, mul_one, mul_assoc, wrap_mul, neg_add_cancel,
    wrap_zero, mul_one]

/-- The map of a word with a part which is run through three times factors through a fold. -/
theorem IsWordMap.comp_fold {v w : List ℝ} {g k : Circle → Circle}
    (hg : IsWordMap (v ++ w) g) (hk : IsWordMap (foldWord v.length w.length) k) :
    IsWordMap (v ++ w ++ inv w ++ w) (g ∘ k) := by
  refine ⟨hg.degOne.comp hk.degOne, fun s hs ↦ ?_⟩
  obtain ⟨m, hm⟩ : ∃ m : ℝ, m = v.length := ⟨_, rfl⟩
  obtain ⟨l, hl⟩ : ∃ l : ℝ, l = w.length := ⟨_, rfl⟩
  have hm0 : 0 ≤ m := hm ▸ v.length.cast_nonneg
  have hl0 : 0 ≤ l := hl ▸ w.length.cast_nonneg
  have e1 : ((v ++ w ++ inv w ++ w).length : ℝ) = m + 3 * l := by
    simp only [List.length_append, length_inv, Nat.cast_add, ← hm, ← hl]
    ring
  have e2 : (v ++ w ++ inv w ++ w).sum = (v ++ w).sum := by
    simp only [List.sum_append, sum_inv]
    ring
  have e3 : ((v ++ w).length : ℝ) = m + l := by rw [List.length_append, Nat.cast_add, hm, hl]
  have e4 : ((v ++ w ++ inv w).length : ℝ) = m + 2 * l := by
    simp only [List.length_append, length_inv, Nat.cast_add, ← hm, ← hl]
    ring
  rw [e1] at hs ⊢
  have h1 := hk.eq s (by rw [length_foldWord, ← hm, ← hl]; exact hs)
  rw [length_foldWord, sum_foldWord, path_foldWord hs.1 (by rw [← hm, ← hl]; exact hs.2), ← hm,
    ← hl] at h1
  have hf : fold (m + l) (m + 2 * l) s ∈ Icc 0 (m + l) := by
    rcases fold_cases (by linarith : m + l ≤ m + 2 * l) s with ⟨h, h2⟩ | ⟨h, h', h2⟩ | ⟨h, h2⟩ <;>
      rw [h2] <;> constructor <;> linarith [hs.1, hs.2]
  have h2 := hg.eq _ (by rw [e3]; exact hf)
  rw [e3] at h2
  rw [comp_apply, h1, h2, e2, path_append (v ++ w ++ inv w), path_append (v ++ w) (inv w), e3, e4]
  congr 1
  rcases le_total s (m + l) with h3 | h3
  · rw [fold_low (by linarith) h3, path_of_nonpos (inv w) (by linarith),
      path_of_nonpos w (t := s - (m + 2 * l)) (by linarith), add_zero, add_zero]
  rw [path_of_ge (v ++ w) (t := s) (by rw [e3]; exact h3), path_append v w, List.sum_append]
  rcases le_total s (m + 2 * l) with h4 | h4
  · rw [fold_mid h3 h4, path_of_ge v (by linarith), path_inv,
      path_of_nonpos w (t := s - (m + 2 * l)) (by linarith), ← hm, ← hl,
      show l - (s - (m + l)) = 2 * (m + l) - s - m by ring]
    ring
  · rw [fold_high (by linarith) h4, path_of_ge v (by linarith),
      path_of_ge (inv w) (by rw [length_inv]; linarith), sum_inv, ← hm,
      show s - 2 * (m + 2 * l - (m + l)) - m = s - (m + 2 * l) by ring]
    ring

private theorem exists_foldMap {v w : List ℝ} (hv : v ≠ []) (hw : w ≠ []) :
    ∃ k, IsWordMap (foldWord v.length w.length) k ∧ Good k := by
  have h1 := List.length_pos_iff.2 hv
  have h2 := List.length_pos_iff.2 hw
  obtain ⟨k, hk⟩ := exists_isWordMap (w := foldWord v.length w.length) (by
    rw [sum_foldWord]
    positivity)
  exact ⟨k, hk, good_foldWord h1 h2 hk⟩

private theorem sum_triple (v w : List ℝ) : (v ++ w ++ inv w ++ w).sum = (v ++ w).sum := by
  simp only [List.sum_append, sum_inv]
  ring

public theorem stable_goodWord : Stable GoodWord where
  rotate _ _ h := h.rotate
  fold v w hv := by
    rintro ⟨h0, g, hg, hgood⟩
    rcases eq_or_ne w [] with rfl | hw
    · have h1 : GoodWord (v ++ []) := ⟨h0, g, hg, hgood⟩
      simpa [inv] using h1
    obtain ⟨k, hk, hk'⟩ := exists_foldMap hv hw
    exact ⟨by rwa [sum_triple], _, hg.comp_fold hk, hgood.comp hk'⟩
  unfold v w hv := by
    rintro ⟨h0, g, hg, hgood⟩
    rcases eq_or_ne w [] with rfl | hw
    · have h1 : GoodWord (v ++ [] ++ inv [] ++ []) := ⟨h0, g, hg, hgood⟩
      simpa [inv] using h1
    obtain ⟨k, hk, hk'⟩ := exists_foldMap hv hw
    have h1 : 0 < (v ++ w).sum := by rwa [sum_triple] at h0
    obtain ⟨g', hg'⟩ := exists_isWordMap h1
    refine ⟨h1, g', hg', .of_comp hg'.degOne hk' ?_⟩
    rwa [(hg'.comp_fold hk).unique h0 hg]

public theorem goodWord_up {n : ℕ} (hn : 0 < n) : GoodWord (up n) := by
  have hs : (up n).sum = n := by simp [up]
  have hl : ((up n).length : ℝ) = n := by simp [up]
  refine ⟨by rw [hs]; exact_mod_cast hn, _, ⟨(good_mul_right 1).1, fun s hsn ↦ ?_⟩,
    good_mul_right 1⟩
  rw [hl] at hsn
  rw [mul_one, hs, hl, up, path_replicate _ _ hsn.1 hsn.2, one_mul]

end TopologyByExample.OpenProblems.Resolved.GoodMaps
