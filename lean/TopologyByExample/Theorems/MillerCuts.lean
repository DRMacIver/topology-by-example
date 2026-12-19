/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerOperations

/-!
# Ranks of individual slices and unbounded cuts

A partial slice determines membership at every finite level. A union
reaching strictly beyond every component is the full cut, with a dual
criterion for an intersection to be empty.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Miller

variable {ι : Type*} [LinearOrder ι] {X : ι → Type*} {R : ∀ i, Set (Set (X i))}

/-- Padding preserves and reflects the alternating rank of a set. -/
theorem pad_mem_alt_iff (h : ∀ i, ContainsEnds (R i)) (i : ι) (D : Set (X i)) (n : ℕ) :
    pad i D ∈ alt (ordinalSum R) n ↔ D ∈ alt (R i) n := by
  rw [alt_ordinalSum h]
  constructor
  · intro hd
    simpa only [slice_pad] using hd.2 i
  · exact pad_mem (fun j ↦ (h j).alt n) i

/-- One partial slice controls every finite level for a layered set. -/
theorem Layered.mem_alt_iff (h : ∀ i, ContainsEnds (R i)) {A : Set (Σ j, X j)}
    (ha : Layered A) (i : ι) {x y : X i}
    (hx : (⟨i, x⟩ : Σ j, X j) ∈ A) (hy : (⟨i, y⟩ : Σ j, X j) ∉ A) (n : ℕ) :
    A ∈ alt (ordinalSum R) n ↔ slice i A ∈ alt (R i) n := by
  conv_lhs => rw [ha.eq_pad i hx hy]
  exact pad_mem_alt_iff h i _ n

/-- Reaching strictly beyond every component forces a union of layered sets to be full. -/
theorem iUnion_eq_univ_of_layered {J : Type*} {F : J → Set (Σ i, X i)}
    (h : ∀ k, Layered (F k))
    (hc : ∀ i, ∃ j, i < j ∧ ∃ k, (slice j (F k)).Nonempty) :
    (⋃ k, F k) = univ := by
  apply eq_univ_of_forall
  rintro ⟨i, x⟩
  obtain ⟨j, hij, k, y, hy⟩ := hc i
  exact mem_iUnion.mpr ⟨k, h k hij hy x⟩

/-- Omitting a point strictly below every component forces an intersection to be empty. -/
theorem iInter_eq_empty_of_layered {J : Type*} {F : J → Set (Σ i, X i)}
    (h : ∀ k, Layered (F k))
    (hc : ∀ i, ∃ j, j < i ∧ ∃ k, ((slice j (F k))ᶜ).Nonempty) :
    (⋂ k, F k) = ∅ := by
  apply eq_empty_of_forall_notMem
  rintro ⟨i, x⟩ hx
  obtain ⟨j, hji, k, y, hy⟩ := hc i
  exact hy (h k hji (mem_iInter.mp hx k) y)

end TopologyByExample.Miller
