/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.13: when a mad family fails to shatter a set

The item is an equivalence for an infinite mad family `A` of infinite subsets of `ℕ` and a set `x` of that kind:
the family does not shatter `x` exactly when some member of `A` almost contains `x`. The glossary notion
`Shatters` is defined for any family; as the book's wording requires, the statement restores the hypothesis
that the family is mad (`IsMADFamily`, which includes infiniteness of the family) and that `x` is an infinite
subset of `ℕ`, which the glossary definition does not impose. The almost containment is the glossary's
`AlmostSubset`.

The proof runs in two directions. If a member `a₀` almost contains `x`, then any two distinct members of the
family meet `x` in a finite set unless one of them is `a₀`, and `a₀` cannot be paired with a second member
meeting `x` infinitely often, so the family does not shatter `x`. Conversely, suppose the family does not
shatter `x`. If no member meets `x` infinitely, then adjoining `x` to the family would give a strictly larger
almost disjoint family, contradicting maximality. Otherwise there is a unique member `a₀` meeting `x`
infinitely, and every other member meets `x` finitely; then the difference `x \ a₀` is finite, since an
infinite difference could be adjoined to the family in the same way.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Adjoining to a mad family a set that is almost disjoint from every member, and is not already a member,
gives a strictly larger almost disjoint family, which is impossible. -/
private theorem false_of_adjoin_almostDisjoint {A : Set (Set ℕ)} (hA : IsMADFamily A) {y : Set ℕ}
    (hy : y ∈ infSubsets (Set.univ : Set ℕ)) (hdisj : ∀ a ∈ A, AlmostDisjoint y a) (hnot : y ∉ A) :
    False := by
  have hsub : A ⊆ infSubsets (Set.univ : Set ℕ) := hA.2.1.1
  have hfam : IsAlmostDisjointFamily (insert y A) := by
    refine ⟨Set.insert_subset_iff.2 ⟨hy, hsub⟩, ?_⟩
    intro u hu v hv huv
    rcases Set.mem_insert_iff.1 hu with hu' | hu <;> rcases Set.mem_insert_iff.1 hv with hv' | hv
    · exact absurd (hu'.trans hv'.symm) huv
    · rw [hu']
      exact hdisj v hv
    · rw [hv']
      show (u ∩ y).Finite
      rw [Set.inter_comm]
      exact hdisj u hu
    · exact hA.2.1.2 u hu v hv huv
  have heq : insert y A = A := hA.2.2 (insert y A) hfam (subset_insert y A)
  have hmem : y ∈ insert y A := mem_insert y A
  rw [heq] at hmem
  exact hnot hmem

/-- If two members of a mad family are distinct and one of them is `a₀`, and `x \ a₀` is finite, then `x`
meets the other member in a finite set. -/
private theorem finite_inter_of_almost_subset {A : Set (Set ℕ)} (hA : IsMADFamily A) {x a₀ a : Set ℕ}
    (ha₀ : a₀ ∈ A) (ha : a ∈ A) (hne : a ≠ a₀) (hfin : (x \ a₀).Finite) : (x ∩ a).Finite := by
  have hdis : (a ∩ a₀).Finite := hA.2.1.2 a ha a₀ ha₀ hne
  refine (hfin.union hdis).subset ?_
  intro n hn
  by_cases h : n ∈ a₀
  · exact Or.inr ⟨hn.2, h⟩
  · exact Or.inl ⟨hn.1, h⟩

/-- Halbeisen 9.13. Let `A` be an infinite mad family and `x` an infinite subset of `ℕ`. Then `A` does not
shatter `x` if and only if some member of `A` almost contains `x`. -/
theorem not_shatters_iff_exists_almostSubset {A : Set (Set ℕ)} (hA : IsMADFamily A) {x : Set ℕ}
    (hx : x ∈ infSubsets (Set.univ : Set ℕ)) :
    ¬ Shatters A x ↔ ∃ a ∈ A, AlmostSubset x a := by
  constructor
  · intro hns
    by_cases h0 : ∃ a₀ ∈ A, (x ∩ a₀).Infinite
    · obtain ⟨a₀, ha₀, hinf₀⟩ := h0
      refine ⟨a₀, ha₀, ?_⟩
      show (x \ a₀).Finite
      by_contra hnf
      have hy : x \ a₀ ∈ infSubsets (Set.univ : Set ℕ) := by
        rw [mem_infSubsets_nat]
        exact ⟨Set.subset_univ _, hnf⟩
      have hdisj : ∀ a ∈ A, AlmostDisjoint (x \ a₀) a := by
        intro a ha
        by_cases hea : a = a₀
        · show ((x \ a₀) ∩ a).Finite
          rw [hea, Set.sdiff_inter_self]
          exact Set.finite_empty
        · by_cases hinf : (x ∩ a).Infinite
          · exact absurd (show Shatters A x from ⟨a₀, ha₀, a, ha, fun h => hea h.symm, hinf₀, hinf⟩) hns
          · exact (Set.not_infinite.1 hinf).subset (fun n hn => ⟨hn.1.1, hn.2⟩)
      have hnot : x \ a₀ ∉ A := by
        intro hmem
        by_cases hea : x \ a₀ = a₀
        · have hempty : x ∩ a₀ ⊆ ∅ := fun n hn => by
            have h1 : n ∈ x \ a₀ := by
              rw [hea]
              exact hn.2
            exact h1.2 hn.2
          exact hinf₀ (Set.finite_empty.subset hempty)
        · have hxx : x ∩ (x \ a₀) = x \ a₀ :=
            Set.ext fun n => ⟨fun h => h.2, fun h => ⟨h.1, h⟩⟩
          have hinf' : (x ∩ (x \ a₀)).Infinite := by
            rw [hxx]
            exact hnf
          exact absurd (show Shatters A x from ⟨a₀, ha₀, x \ a₀, hmem, fun h => hea h.symm, hinf₀, hinf'⟩) hns
      exact false_of_adjoin_almostDisjoint hA hy hdisj hnot
    · have h0' : ∀ a ∈ A, ¬ (x ∩ a).Infinite := fun a ha hi => h0 ⟨a, ha, hi⟩
      exfalso
      have hxinf : x.Infinite := ((mem_infSubsets_nat _ _).1 hx).2
      have hnot : x ∉ A := fun hmem => h0' x hmem (by rw [Set.inter_self]; exact hxinf)
      exact false_of_adjoin_almostDisjoint hA hx
        (fun a ha => Set.not_infinite.1 (h0' a ha)) hnot
  · rintro ⟨a₀, ha₀, hsub⟩ hS
    obtain ⟨a, ha, a', ha', hne, hi, hi'⟩ := hS
    have hfin : (x \ a₀).Finite := hsub
    by_cases h : a = a₀
    · have hne' : a' ≠ a₀ := fun h' => hne (h.trans h'.symm)
      exact hi' (finite_inter_of_almost_subset hA ha₀ ha' hne' hfin)
    · exact hi (finite_inter_of_almost_subset hA ha₀ ha h hfin)

end Halbeisen
