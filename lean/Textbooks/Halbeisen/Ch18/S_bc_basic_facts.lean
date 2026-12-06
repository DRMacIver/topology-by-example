/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch18

/-!
# Halbeisen 18.S.bc_basic_facts: two basic facts about boolean combinations

The item records two elementary facts about the family `bc(I)` of finite boolean combinations of an independent
family `I`. First, every member of `bc(I)` is an infinite countable subset of `ω`, so `bc(I) ⊆ [ω]^ω`. Second, the
empty family has exactly one boolean combination, namely `ω` itself. Each fact becomes one theorem below, stated
through the glossary notions `booleanCombinations` (Chapter 18), `IsIndependentFamily` (Chapter 9) and `infSubsets`
(Chapter 3).

The first fact is stated for independent families. The book defines `bc(I)` only for independent `I`, and the
inclusion fails without independence, so the statement restores the hypothesis `IsIndependentFamily I`, as the
glossary's dropped-conditions record for `bc(I)` directs. The second fact needs no hypothesis: the empty family is
independent, and the claim is about the empty family alone.

Nothing from the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 18.S.bc_basic_facts. For an independent family `I`, every finite boolean combination of
members of `I` is an infinite countable subset of `ω`. -/
theorem booleanCombinations_subset_infSubsets (I : Set (Set ℕ)) (hI : IsIndependentFamily I) :
    booleanCombinations I ⊆ infSubsets (Set.univ : Set ℕ) := by
  intro x hx
  rw [mem_booleanCombinations_iff] at hx
  obtain ⟨A, B, hA, hB, hAB, rfl⟩ := hx
  rw [mem_infSubsets_nat]
  refine ⟨Set.subset_univ _, ?_⟩
  have hset : (⋂₀ (A : Set (Set ℕ))) \ ⋃₀ (B : Set (Set ℕ)) = (⋂ x ∈ A, x) ∩ ⋂ y ∈ B, yᶜ := by
    ext n
    simp [Set.mem_sInter, Set.mem_sUnion]
  rw [hset]
  exact hI.2 A B hA hB hAB

/-- Halbeisen 18.S.bc_basic_facts. The boolean combinations of the empty family consist of the single set
`ω`. -/
theorem booleanCombinations_empty :
    booleanCombinations (∅ : Set (Set ℕ)) = {(Set.univ : Set ℕ)} := by
  ext x
  rw [Set.mem_singleton_iff, mem_booleanCombinations_iff]
  constructor
  · rintro ⟨A, B, hA, hB, -, rfl⟩
    have hA' : A = ∅ := Finset.coe_eq_empty.mp (Set.subset_empty_iff.mp hA)
    have hB' : B = ∅ := Finset.coe_eq_empty.mp (Set.subset_empty_iff.mp hB)
    subst hA'
    subst hB'
    simp
  · rintro rfl
    exact ⟨∅, ∅, by simp, by simp, by simp, by simp⟩

end Halbeisen
