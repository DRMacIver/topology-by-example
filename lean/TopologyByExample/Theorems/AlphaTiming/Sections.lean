/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Data.Nat.Pairing

/-!
# Thinning a family of labelled sets

In each infinite set choose an infinite part over a single label, if
possible. Otherwise all sections are finite and we delete the first few.
One labelling of the sets then controls **every** subunion of the thinned
sets. This works for arbitrary labels on an arbitrary ground set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.Timing

variable {X Y : Type*}

/-- The labels whose fibres have infinite intersection with A. -/
def labels (p : X → ℕ) (A : Set X) : Set ℕ :=
  {i | {x ∈ A | p x = i}.Infinite}

/-- Enlarging the set preserves all its infinite sections. -/
theorem labels_mono (p : X → ℕ) {A B : Set X} (h : A ⊆ B) :
    labels p A ⊆ labels p B := by
  intro i ha
  change {x ∈ A | p x = i}.Infinite at ha
  apply ha.mono
  rintro x ⟨hx, he⟩
  exact ⟨h hx, he⟩

/-- A union of two finite sections is finite. -/
theorem labels_union (p : X → ℕ) (A B : Set X) :
    labels p (A ∪ B) ⊆ labels p A ∪ labels p B := by
  intro i hi
  by_contra hn
  obtain ⟨ha, hb⟩ := not_or.mp hn
  have hA : {x ∈ A | p x = i}.Finite := not_infinite.mp ha
  have hB : {x ∈ B | p x = i}.Finite := not_infinite.mp hb
  exact hi ((hA.union hB).subset fun _ h ↦ h.1.imp (fun e ↦ ⟨e, h.2⟩) fun e ↦ ⟨e, h.2⟩)

/-- An infinite section of an image must come from an infinite section. -/
theorem labels_image (p : Y → ℕ) (f : X → Y) (A : Set X) :
    labels p (f '' A) ⊆ labels (p ∘ f) A := by
  intro i h hf
  apply h
  apply (Set.Finite.image f hf).subset
  rintro _ ⟨⟨x, hx, rfl⟩, hp⟩
  exact ⟨x, ⟨hx, hp⟩, rfl⟩

private theorem thin_one (p : X → ℕ) (A : Set X) (ha : A.Infinite) (n : ℕ) :
    ∃ i, ∃ B ⊆ A, B.Infinite ∧
      ∀ j ≠ i, {x ∈ B | p x = j}.Finite ∧ (j < n → ∀ x ∈ B, p x ≠ j) := by
  by_cases h : (labels p A).Nonempty
  · obtain ⟨i, hi⟩ := h
    refine ⟨i, {x ∈ A | p x = i}, fun _ h ↦ h.1, hi, fun j hj ↦ ⟨?_, ?_⟩⟩
    · exact finite_empty.subset fun _ h ↦ hj (h.2.symm.trans h.1.2)
    exact fun _ _ h he ↦ hj (he.symm.trans h.2)
  have hf := (finite_Iio n).biUnion fun i _ ↦
    show {x ∈ A | p x = i}.Finite from not_infinite.mp fun hi ↦ h ⟨i, hi⟩
  refine ⟨0, _, sdiff_subset, ha.sdiff hf, fun j _ ↦ ⟨?_, ?_⟩⟩
  · apply Set.Finite.subset (show {x ∈ A | p x = j}.Finite from
      not_infinite.mp fun hj ↦ h ⟨j, hj⟩)
    exact fun _ e ↦ ⟨e.1.1, e.2⟩
  exact fun hj x hx he ↦ hx.2 (mem_iUnion₂.mpr ⟨j, hj, hx.1, he⟩)

/-- Thin all the sets at once. Each contributes at most one exceptional
label, even when the union is over an arbitrary subfamily. -/
theorem thin_sections (p : X → ℕ) (s : ℕ → Set X) (hs : ∀ n, (s n).Infinite) :
    ∃ (g : ℕ → ℕ) (t : ℕ → Set X), (∀ n, t n ⊆ s n) ∧ (∀ n, (t n).Infinite) ∧
      ∀ H, labels p (⋃ n ∈ H, t n) ⊆ g '' H := by
  choose g t ht hi hw using fun n ↦ thin_one p (s n) (hs n) n
  refine ⟨g, t, ht, hi, fun H j hj ↦ ?_⟩
  by_contra hn
  have ne (n) (h : n ∈ H) : j ≠ g n := fun he ↦ hn ⟨n, h, he.symm⟩
  have hf := ((finite_Iic j).inter_of_right H).biUnion fun n h ↦ (hw n j (ne n h.1)).1
  apply hj
  apply hf.subset
  rintro x ⟨hx, hp⟩
  obtain ⟨n, hn, ht⟩ := mem_iUnion₂.mp hx
  have hle : n ≤ j := le_of_not_gt fun h ↦ (hw n j (ne n hn)).2 h x ht hp
  exact mem_iUnion₂.mpr ⟨n, ⟨hn, hle⟩, ht, hp⟩

end TopologyByExample.Alpha.Timing
