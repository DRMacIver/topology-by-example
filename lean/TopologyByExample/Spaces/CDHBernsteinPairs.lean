/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin022

/-!
# Selecting fresh pairs in a prescribed family of relations

Fewer than continuum many stages use fewer than continuum many points,
including when the continuum is singular. Each earlier first coordinate
is forbidden to every later second coordinate and conversely.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.CDHBernstein

open Cardinal BernsteinRecursion

variable {V : Type}

/-- Every small set can be avoided simultaneously in both coordinates
by some off-diagonal pair. -/
def Ample (T : Set (V × V)) : Prop :=
  ∀ A : Set V, #A < 𝔠 → ∃ p ∈ T, p.1 ≠ p.2 ∧ p.1 ∉ A ∧ p.2 ∉ A

/-- The square of a continuum-sized set offers fresh choices. -/
theorem ample_square {F : Set V} (h : #F = 𝔠) : Ample (F ×ˢ F) := by
  intro A ha
  obtain ⟨x, hx, hxA⟩ := exists_outside h ha
  have hi : #(insert x A : Set V) < 𝔠 := mk_insert_le.trans_lt
    (add_one_lt_of_lt aleph0_lt_continuum.le ha)
  obtain ⟨y, hy, hyA⟩ := exists_outside h hi
  exact ⟨(x, y), ⟨hx, hy⟩, fun he ↦ hyA (.inl he.symm), hxA, fun h ↦ hyA (.inr h)⟩

private theorem fresh {T : Set (V × V)} (h : Ample T) (i : Index)
    (f : ∀ j, j < i → V × V) :
    ∃ p ∈ T, p.1 ≠ p.2 ∧ ∀ j hj, p.1 ≠ (f j hj).2 ∧ (f j hj).1 ≠ p.2 := by
  let A := range (fun j : Iio i ↦ (f j.val j.property).1) ∪
    range (fun j : Iio i ↦ (f j.val j.property).2)
  have ha : #A < 𝔠 := (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_continuum.le
    (mk_range_le.trans_lt (cardinal_initial i)) (mk_range_le.trans_lt (cardinal_initial i)))
  obtain ⟨p, hp, he, hx, hy⟩ := h A ha
  exact ⟨p, hp, he, fun j hj ↦ ⟨fun hu ↦ hx (.inr ⟨⟨j, hj⟩, hu.symm⟩),
    fun hv ↦ hy (.inl ⟨⟨j, hj⟩, hv⟩)⟩⟩

/-- Select one oriented pair across a common partition for every
prescribed relation. -/
theorem select (T : Index → Set (V × V)) (h : ∀ i, Ample (T i)) :
    ∃ X : Set V, ∀ i, ∃ p ∈ T i, p.1 ∈ X ∧ p.2 ∉ X := by
  choose step hs using fun i f ↦ fresh (h i) i f
  let f := wellFounded_lt.fix (C := fun _ : Index ↦ V × V) step
  have hf (i : Index) : f i ∈ T i ∧ (f i).1 ≠ (f i).2 ∧
      ∀ j < i, (f i).1 ≠ (f j).2 ∧ (f j).1 ≠ (f i).2 := by
    have he : f i = step i (fun j _ ↦ f j) :=
      WellFounded.fix_eq wellFounded_lt (C := fun _ ↦ V × V) step i
    rw [he]
    exact hs _ _
  refine ⟨range fun i ↦ (f i).1, fun i ↦ ⟨f i, (hf i).1, ⟨i, rfl⟩, ?_⟩⟩
  rintro ⟨j, hj⟩
  rcases lt_trichotomy i j with h | rfl | h
  · exact ((hf j).2.2 i h).1 hj
  · exact (hf _).2.1 hj
  · exact ((hf i).2.2 j h).2 hj

end TopologyByExample.CDHBernstein
