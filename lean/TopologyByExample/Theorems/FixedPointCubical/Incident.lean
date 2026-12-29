/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Exact

/-!
# Columns of the face matrix

The column of an edge consists of the indicator of exactly those
faces incident on the edge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Steps

variable {α : Type*} {s : Steps α} {q : Marks α}

open Squares

theorem enlarge_single (e : Seg s q) (i : Axis) (x : α) :
    enlarge (s.edges q) (single e) i x = single e.val (i, x) := by
  by_cases h : (i, x) = e.val
  · obtain ⟨⟨a, y⟩, he⟩ := e
    cases h
    rw [enlarge_here _ he, single_self, single_self]
  rw [single_other h]
  by_cases hx : s.edges q i x
  · rw [enlarge_here _ hx]
    exact single_other (fun he ↦ h (congrArg Subtype.val he))
  simp only [enlarge, hx, ↓reduceDIte]

private theorem sum_four {ι : Type*} {a b c d e : ι}
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) :
    single e a + single e b + (single e c + single e d) = 1 ↔
      e = a ∨ e = b ∨ e = c ∨ e = d := by
  by_cases ea : e = a
  · subst e
    simp only [single_self, single_other (Ne.symm hab), single_other (Ne.symm hac),
      single_other (Ne.symm had), add_zero, true_or]
  by_cases eb : e = b
  · subst e
    simp only [single_self, single_other hab, single_other (Ne.symm hbc),
      single_other (Ne.symm hbd), add_zero, zero_add, true_or, or_true]
  by_cases ec : e = c
  · subst e
    simp only [single_self, single_other hac, single_other hbc, single_other (Ne.symm hcd),
      add_zero, zero_add, true_or, or_true]
  by_cases ed : e = d
  · subst e
    simp only [single_self, single_other had, single_other hbd, single_other hcd, zero_add,
      or_true]
  simp only [single_other (Ne.symm ea), single_other (Ne.symm eb), single_other (Ne.symm ec),
    single_other (Ne.symm ed), zero_add, zero_ne_one, ea, eb, ec, ed, or_self]

theorem Genuine.incident (h : s.Genuine q) (e : Seg s q) (b : Chosen q) :
    s.d₁ q (single e) b = 1 ↔ s.onEdge e.val b.val := by
  rcases b with ⟨⟨i, x⟩, hi⟩
  have hn : nextAxis i ≠ i := (show ∀ i, nextAxis i ≠ i by decide) i
  have hp : prevAxis i ≠ i := (show ∀ i, prevAxis i ≠ i by decide) i
  have ht : prevAxis i ≠ nextAxis i := (show ∀ i, prevAxis i ≠ nextAxis i by decide) i
  simp only [d₁_apply, curl, diff, enlarge_single, onEdge]
  exact sum_four (by simp [Ne.symm (h.move hi _ hn)]) (by simp [ht]) (by simp [ht])
    (by simp [ht]) (by simp [ht]) (by simp [Ne.symm (h.move hi _ hp)])

theorem bit_eq {a b : Bit} (h : a = 1 ↔ b = 1) : a = b := by
  have h₂ : ∀ x : Bit, x = 0 ∨ x = 1 := by decide
  rcases h₂ a with ha | ha <;> rcases h₂ b with hb | hb <;> grind

theorem Genuine.column (h : s.Genuine q) {e : Seg s q} {a : Chosen q}
    (he : ∀ b : Chosen q, s.onEdge e.val b.val ↔ b = a) : s.d₁ q (single e) = single a := by
  ext b
  apply bit_eq
  rw [h.incident, he]
  by_cases h' : b = a
  · rw [h', single_self]
    exact iff_of_true rfl rfl
  rw [single_other h']
  exact iff_of_false h' zero_ne_one

theorem Genuine.column_two (h : s.Genuine q) {e : Seg s q} {a c : Chosen q} (hne : a ≠ c)
    (he : ∀ b : Chosen q, s.onEdge e.val b.val ↔ b = a ∨ b = c) :
    s.d₁ q (single e) = single a + single c := by
  ext b
  apply bit_eq
  rw [h.incident, he, Pi.add_apply]
  by_cases ha : b = a
  · rw [ha, single_self, single_other hne, add_zero]
    exact iff_of_true (.inl rfl) rfl
  by_cases hc : b = c
  · rw [hc, single_self, single_other hne.symm, zero_add]
    exact iff_of_true (.inr rfl) rfl
  rw [single_other ha, single_other hc, zero_add]
  exact iff_of_false (not_or.mpr ⟨ha, hc⟩) zero_ne_one

end TopologyByExample.FixedPointIndex.Cubical.Steps
