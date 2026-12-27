/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreLSpace.Oscillation

/-!
# Initial segments of oscillation words

Sorting separated finite sets turns their union into a concatenation. To count changes
across a join we include the first point of the second word in the prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.DowkerBounded

open OpenProblems.Solutions.MooreLSpace

/-- The first coordinate in a sorted lower trace. Only used on nonempty traces. -/
def first (S : Finset Ω) : Ω := (S.sort (· ≤ ·)).headD ⊥

theorem first_sort {S : Finset Ω} (h : S.Nonempty) :
    ∃ l, S.sort (· ≤ ·) = first S :: l := by
  unfold first
  cases he : S.sort (· ≤ ·) with
  | nil => exact (sort_ne_nil h he).elim
  | cons x l => exact ⟨l, rfl⟩

theorem first_mem {S : Finset Ω} (h : S.Nonempty) : first S ∈ S := by
  obtain ⟨l, hl⟩ := first_sort h
  exact (Finset.mem_sort (· ≤ ·)).mp (by rw [hl]; exact List.mem_cons_self)

theorem first_union {S T : Finset Ω} (h : S.Nonempty)
    (hs : ∀ x ∈ S, ∀ y ∈ T, x < y) : first (S ∪ T) = first S := by
  obtain ⟨l, hl⟩ := first_sort h
  unfold first at *
  rw [sort_union_of_lt _ _ hs, hl]
  rfl

theorem first_endExtension {S T : Finset Ω} (h : S.Nonempty) (hsub : S ⊆ T)
    (hs : ∀ x ∈ S, ∀ y ∈ T \ S, x < y) : first T = first S := by
  simpa only [Finset.union_sdiff_of_subset hsub] using first_union h hs

/-- The count splits additively when the two words share their boundary point. -/
theorem split_word (s t : Ω → ℕ) (l : List Ω) (x : Ω) (r : List Ω) :
    oscList s t (l ++ x :: r) = oscList s t (l ++ [x]) + oscList s t (x :: r) := by
  rw [oscList_append, oscList_append, show oscList s t [x] = 0 from rfl]
  omega

/-- A fixed trace and the upper function on that trace. -/
abbrev Profile := Finset Ω × (Ω → ℕ)

/-- Increase in the count from prepending the profile to a trace starting at `x`. -/
def shift (f : Ω → ℕ) (x : Ω) (c : ℕ) (p : Profile) : ℕ :=
  oscList f (fun y ↦ if y = x then c else p.2 y) (p.1.sort (· ≤ ·) ++ [x])

theorem shift_zero {f : Ω → ℕ} {x : Ω} {c : ℕ} {p : Profile}
    (h : ∀ y ∈ p.1, p.2 y < f y) (hs : ∀ y ∈ p.1, y < x) :
    shift f x c p = 0 := by
  unfold shift
  rw [oscList_append_of_last_gt]
  · rw [oscList_eq_zero_of_lt, show oscList _ _ [x] = 0 from rfl]
    intro y hy
    have hm := (Finset.mem_sort _).mp hy
    rw [ite_eq_right (hs y hm).ne]
    exact h y hm
  intro y hy
  have hm := (getLast?_sort hy).1
  rw [ite_eq_right (hs y hm).ne]
  exact h y hm

end TopologyByExample.DowkerBounded
