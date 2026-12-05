/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.S.completely_ramsey_implies_ramsey: completely Ramsey sets are Ramsey

This item is a remark after the definition of a completely Ramsey set. Specialising that definition to the
empty finite set `s = ∅` and to the whole of `ω` as the infinite set `x` gives a homogeneity alternative for
the subsets of `[ω]^ω`, and this is exactly the Ramsey property of the glossary (`HasRamseyProperty`, Chapter 4).
The item is stated for a set `C ⊆ [ω]^ω`, as the glossary's definition of completely Ramsey requires; that
restriction is written out as an explicit hypothesis `hC`, following the glossary's list of dropped conditions.
The book omits the proof as obvious; here it is given directly from the definition, by reading off the case
`s = ∅`, `x = ω` and identifying the basic open set `[∅, y]^ω` with the infinite subsets of `y`. The converse
implication is not part of this item.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- For a finite set `s = ∅` and an infinite `y ⊆ ω`, the basic open set `[∅, y]^ω` is exactly the family of
infinite subsets of `y`. -/
private lemma basicOpen_empty_eq (y : Set ℕ) : basicOpen ∅ y = infSubsets y := by
  ext z
  simp only [basicOpen, mem_ofPred_eq, Finset.coe_empty, empty_union, empty_subset, true_and,
    mem_infSubsets_nat, subset_univ]
  exact and_comm

/-- Halbeisen 10.S.completely_ramsey_implies_ramsey. Every completely Ramsey set `C ⊆ [ω]^ω` has the Ramsey
property: taking the empty finite set and the whole of `ω` in the definition of completely Ramsey yields an
infinite set `y` with `[∅, y]^ω` either inside `C` or disjoint from `C`. -/
theorem completely_ramsey_implies_ramsey (C : Set (Set ℕ)) (hC : C ⊆ infSubsets (univ : Set ℕ))
    (hCR : IsCompletelyRamsey C) : HasRamseyProperty C := by
  -- The restriction `C ⊆ [ω]^ω` is not needed: the argument only uses the case `s = ∅`, `x = ω`.
  have _unused := hC
  have hbasic : IsBasicPair ∅ univ :=
    ⟨(mem_infSubsets_nat _ _).2 ⟨subset_univ _, Set.infinite_univ⟩, by simp⟩
  obtain ⟨y, hy, hcase⟩ := hCR ∅ univ hbasic
  rw [basicOpen_empty_eq y] at hcase
  rw [hasRamseyProperty_iff]
  exact ⟨y, hy, hcase⟩

end Halbeisen
