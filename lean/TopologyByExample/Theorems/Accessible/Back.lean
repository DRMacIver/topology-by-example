/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Accessible.Contour
import Mathlib.Data.Finset.Max

/-!
# Reading a contour backwards

The straight run ending at a first visit traverses every label seen
thus far. Counting backwards from that visit gives the last occurrence
of any earlier label.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

/-- Count back from a fresh depth to a given label. -/
def back (p : ℕ → ℤ) (j : ℕ) (x : ℤ) := j - (p j - x).natAbs

variable {p : ℕ → ℤ} {i j n : ℕ} {x y : ℤ}

@[simp] theorem back_self (p : ℕ → ℤ) (j : ℕ) : back p j (p j) = j := by simp [back]

theorem back_le (p : ℕ → ℤ) (j : ℕ) (x : ℤ) : back p j x ≤ j := Nat.sub_le _ _

theorem back_step (p : ℕ → ℤ) (j : ℕ) (h : (x - y).natAbs ≤ 1) :
    ((back p j x : ℤ) - back p j y).natAbs ≤ 1 := by
  unfold back
  omega

theorem Leg.le_back (h : Leg p) (hi : i ≤ j) : i ≤ back p j (p i) := by
  have := h.lip hi
  unfold back
  omega

private theorem flip_contour (h : Contour p n) : Contour (fun k ↦ -p k) n := by
  refine ⟨⟨by simp [h.zero], fun k ↦ ?_⟩, fun k hk ↦ congrArg Neg.neg (h.toStops k hk),
    fun k hk ↦ neg_injective.ne (h.last k hk), fun k hk ↦ neg_injective.ne (h.move k hk),
    fun k hk he l hl ↦ neg_injective.ne (h.turn _ hk (neg_injective he) l hl)⟩
  have := h.step k
  omega

private theorem rising (h : Contour p n) (hf : Fresh p j) (hp : 0 < p j)
    (hi : i < j)
    (hc : (∀ k, i < k → k < j → ¬ Fresh p k) ∨ (∀ k, i < k → k < j → p k ≠ p i)) :
    (p j - p i).natAbs = j - i := by
  let Q (k : ℕ) := p (k - 1) + 1 = p k ∧ p j - p k = (j : ℤ) - k ∧
    ((∀ l, i < l → l < j → p l ≠ p i) → p i < p k)
  have he : Q (i + 1) := by
    apply Nat.decreasingInduction (motive := fun k _ ↦ i < k → Q k) (n := j) _ _ hi i.lt_succ_self
    · rintro (_ | k) hk ih hik
      · omega
      have ⟨h₁, h₂, h₃⟩ := ih (by omega)
      have hprev : p (k + 1) + 1 = p (k + 1 + 1) := h₁
      have ht : (∀ l, i < l → l < j → p l ≠ p i) → p i < p (k + 1) := by
        intro hneq
        have := h₃ hneq
        have := hneq _ hik hk
        omega
      refine ⟨?_, by omega, ht⟩
      have hu := h.move k (by have := h.fresh_le hf; omega)
      have hv := h.step k
      change p k + 1 = p (k + 1)
      by_contra hne
      have hsame : p (k + 2) = p k := (show p (k + 2) = p (k + 1) + 1 from hprev.symm).trans
        (by omega)
      have hkf := h.turn k (hk.trans_le (h.fresh_le hf)) hsame
      rcases hc with hc | hc
      · exact hc _ hik hk hkf
      have hpi := ht hc
      rcases lt_trichotomy (p (k + 1)) 0 with hlt | he | hgt
      · have := h.fresh_neg hkf hlt hik; omega
      · exact h.fresh_ne hkf (by omega) he
      have := h.fresh_pos hkf hgt (Nat.lt_succ_self k)
      omega
    · intro hl
      have hh := h.fresh_pos hf hp (show j - 1 < j by omega)
      have hv := h.lip (show j - 1 ≤ j by omega)
      exact ⟨by omega, by omega, fun _ ↦ h.fresh_pos hf hp hl⟩
  obtain ⟨ha, hb, _⟩ := he
  change p i + 1 = p (i + 1) at ha
  omega

theorem Contour.back_eq (h : Contour p n) (hf : Fresh p j) (hi : i ≤ j)
    (hc : (∀ k, i < k → k < j → ¬ Fresh p k) ∨ (∀ k, i < k → k < j → p k ≠ p i)) :
    back p j (p i) = i := by
  rcases hi.eq_or_lt with rfl | hi
  · exact back_self _ _
  unfold back
  rcases (h.fresh_ne hf (by omega)).lt_or_gt with hn | hn
  · have hh : Fresh (fun k ↦ -p k) j := fun k hk ↦ neg_injective.ne (hf _ hk)
    have ht := rising (flip_contour h) hh (by omega) hi
      (hc.imp (fun ha k hk hkj he ↦ ha k hk hkj fun l hl heq ↦ he l hl (congrArg Neg.neg heq))
        (fun hb k hk hkj ↦ neg_injective.ne (hb k hk hkj)))
    omega
  have := rising h hf hn hi hc
  omega

theorem Contour.value_back (h : Contour p n) (hf : Fresh p j) (hx : x ∈ seen p j) :
    p (back p j x) = x := by
  let S := (Finset.range (j + 1)).filter (fun k ↦ p k = x)
  obtain ⟨k, hk, he⟩ := seen_iff.mp hx
  have hne : S.Nonempty :=
    ⟨k, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), he⟩⟩
  obtain ⟨hm, hm'⟩ := Finset.mem_filter.mp (S.max'_mem hne)
  have hl := Finset.mem_range.mp hm
  have hb := h.back_eq hf (Nat.le_of_lt_succ hl) (Or.inr (by
    intro l h₁ h₂ he'
    exact h₁.not_ge (Finset.le_max' S l (Finset.mem_filter.mpr
      ⟨Finset.mem_range.mpr (by omega), he'.trans hm'⟩))))
  rw [← hm', hb]

end TopologyByExample.Accessible
