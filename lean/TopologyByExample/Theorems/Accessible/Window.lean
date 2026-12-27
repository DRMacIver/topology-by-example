/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Accessible.Peaks

/-!
# Which excursions can be lifted on the right?

To turn a negative excursion over to the right, all its labels must
be available on the right contour in the right order. It suffices
that the right leg has reached at least as deep before the same
running maximum was exceeded.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

/-- The labels on the segment from `-d` to `j`. -/
def window (t : ℤ → ℤ) (d j : ℤ) : Set ℤ := t '' Icc (-d) j

/-- The labels through left depth `d` all occur on the right. -/
def Available (t : ℤ → ℤ) (d : ℤ) : Prop :=
  ∃ m, window t d 0 ⊆ seen (right t) m

/-- The first depth on the right covering the given left segment. -/
def reach (t : ℤ → ℤ) (d : ℤ) : ℕ := by
  classical
  exact if h : Available t d then Nat.find h else 0

variable {t : ℤ → ℤ} {p : ℕ → ℤ} {d e j k : ℤ} {l r i : ℕ}

theorem window_mono (t : ℤ → ℤ) (h : d ≤ e) (h' : j ≤ k) :
    window t d j ⊆ window t e k :=
  image_mono (Icc_subset_Icc (by omega) h')

theorem window_zero (t : ℤ → ℤ) (hj : 0 ≤ j) : window t 0 j = seen (right t) j.toNat := by
  ext x
  constructor
  · rintro ⟨a, ⟨ha, ha'⟩, rfl⟩
    exact seen_iff.mpr ⟨a.toNat, by omega, by unfold right; rw [Int.toNat_of_nonneg (by omega)]⟩
  rintro ⟨a, ha, rfl⟩
  replace ha := mem_Iic.mp ha
  exact ⟨a, ⟨by omega, by omega⟩, rfl⟩

theorem window_union (t : ℤ → ℤ) (hj : 0 ≤ j) (hd : 0 ≤ d) :
    window t d j = window t d 0 ∪ seen (right t) j.toNat := by
  rw [← window_zero t hj]
  refine Subset.antisymm ?_ (union_subset (window_mono _ le_rfl hj) (window_mono _ hd le_rfl))
  rintro _ ⟨a, ⟨ha, ha'⟩, rfl⟩
  rcases le_total a 0 with h | h
  · exact Or.inl ⟨a, ⟨ha, h⟩, rfl⟩
  exact Or.inr ⟨a, ⟨by omega, ha'⟩, rfl⟩

theorem window_add (t : ℤ → ℤ) (h' : e ≤ d + 1) (j : ℤ) :
    window t e j ⊆ insert (t (-e)) (window t d j) := by
  rintro _ ⟨a, ⟨ha, ha'⟩, rfl⟩
  rcases eq_or_ne a (-e) with he | he
  · exact Or.inl (congrArg t he)
  exact Or.inr ⟨a, ⟨by omega, ha'⟩, rfl⟩

theorem Available.covers (h : Available t d) :
    window t d 0 ⊆ seen (right t) (reach t d) := by
  classical
  rw [reach, dite_eq_left h]
  exact Nat.find_spec h

theorem reach_min (h : window t d 0 ⊆ seen (right t) i) : reach t d ≤ i := by
  classical
  have he : Available t d := ⟨i, h⟩
  rw [reach, dite_eq_left he]
  exact Nat.find_min' he h

theorem Available.mono (h : Available t e) (hd : d ≤ e) : Available t d :=
  ⟨_, (window_mono t hd le_rfl).trans h.covers⟩

theorem Available.reach_mono (h : Available t e) (hd : d ≤ e) : reach t d ≤ reach t e :=
  reach_min ((window_mono t hd le_rfl).trans h.covers)

theorem Available.last (h : Available t d) (hd : 0 ≤ d) :
    right t (reach t d) ∈ window t d 0 := by
  by_contra hn
  have hp : 0 < reach t d := by
    by_contra! hz
    rw [Nat.eq_zero_of_le_zero hz] at hn
    exact hn ⟨0, ⟨by omega, le_rfl⟩, rfl⟩
  suffices hs : window t d 0 ⊆ seen (right t) (reach t d - 1) by
    have := reach_min hs
    omega
  intro y hy
  obtain ⟨k, hk, he⟩ := seen_iff.mp (h.covers hy)
  rcases hk.eq_or_lt with rfl | hk
  · exact False.elim (hn (he.symm ▸ hy))
  exact seen_iff.mpr ⟨k, by omega, he⟩

theorem Available.fresh (h : Available t d) : Fresh (right t) (reach t d) := by
  intro i hi he
  have hs : window t d 0 ⊆ seen (right t) (reach t d - 1) := by
    intro y hy
    obtain ⟨k, hk, he'⟩ := seen_iff.mp (h.covers hy)
    rcases hk.eq_or_lt with rfl | hk
    · exact seen_iff.mpr ⟨i, by omega, he.trans he'⟩
    exact seen_iff.mpr ⟨k, by omega, he'⟩
  have := reach_min hs
  omega

theorem Band.window_trace (h : Band p l r) (he : trace (right t) = trace (t ∘ p))
    (hk : 0 ≤ k) (hj : k ≤ j) (hd : 0 ≤ d) (hd' : d ≤ depth p k) :
    window t d j ∈ trace (right t) := by
  obtain ⟨i, hf, hi, hi'⟩ := h.reach_depth hk hd hd'
  have hs : window t d j = seen (t ∘ p) i ∪ seen (right t) j.toNat := by
    rw [seen_comp, window_union t (hk.trans hj) hd]
    refine Subset.antisymm (union_subset_union_left _ (image_mono ?_)) ?_
    · rintro x ⟨hx, hx'⟩
      exact h.between (by omega) (by omega)
    rw [← window_union t (hk.trans hj) hd]
    refine union_subset (image_mono ?_) ?_
    · rintro _ ⟨a, ha, rfl⟩
      replace ha := mem_Iic.mp ha
      refine ⟨?_, (h.le_peak ha).trans (hi.trans hj)⟩
      rcases ha.eq_or_lt with rfl | ha
      · exact hi'.ge
      rcases hd.eq_or_lt with rfl | hd
      · have := h.fresh_ne hf (show 0 < i by omega)
        omega
      have := h.fresh_neg hf (by omega) ha
      omega
    rw [← window_zero t (hk.trans hj)]
    exact window_mono _ hd le_rfl
  rw [hs]
  exact trace_union (he.symm ▸ seen_mem_trace (t ∘ p) i) (seen_mem_trace _ _)

theorem Band.available (h : Band p l r) (he : trace (right t) = trace (t ∘ p))
    (hk : 0 ≤ k) (hd : 0 ≤ d) (hd' : d ≤ depth p k) : Available t d := by
  obtain ⟨i, hi⟩ := h.window_trace he hk le_rfl hd hd'
  exact ⟨i, hi.symm ▸ window_mono t le_rfl hk⟩

end TopologyByExample.Accessible
