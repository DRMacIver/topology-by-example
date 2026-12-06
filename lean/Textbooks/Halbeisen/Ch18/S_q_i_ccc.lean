/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch18

/-!
# Halbeisen 18.S.q_i_ccc: the forcing notion Q_I satisfies the countable chain condition

The item states that the forcing notion `Q_I`, built from an ideal `I` of subsets of ω, satisfies the
countable chain condition. The Lean statement is the glossary notion `Halbeisen.CCC` applied to the
underlying poset `Halbeisen.QIPoset I` with its forcing order. The book introduces `Q_I` with respect to
an ideal `I`, so the statement takes the glossary predicate `Halbeisen.IsIdealOverOmega I` as a
hypothesis, as the book's setting does; the claim itself does not use it.

The item's proof is a counting argument: two conditions with the same finite set of naturals are
compatible, and the finite sets of naturals form a countable family, so every antichain is countable.
The proof below follows this argument. The common extension of `⟨s, E⟩` and `⟨s, F⟩` is `⟨s, E ∪ F⟩`,
which is a condition because a union of two finite subfamilies of `I` is again a finite subfamily of
`I`; the map sending a condition to its finite set of naturals is injective on any antichain, so the
antichain is countable.

Nothing in this item is deferred; the item has a single claim.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 18.S.q_i_ccc. The poset underlying `Q_I`, for an ideal `I` of subsets of ω, satisfies
the countable chain condition: every forcing antichain in it is countable. -/
theorem qIPoset_ccc (I : Set (Set ℕ)) (hI : IsIdealOverOmega I) : CCC (QIPoset I) := by
  -- The ideal hypothesis is not needed for the count; it is only recorded here.
  have _hI := hI
  intro A hA
  -- The union of two finite subfamilies of `I` is a finite subfamily of `I`.
  have hfin : ∀ E F : Finset (Set ℕ), E ∈ finSets I → F ∈ finSets I → E ∪ F ∈ finSets I := by
    intro E F hE hF u hu
    rcases Finset.mem_union.1 (Finset.mem_coe.1 hu) with h | h
    · exact hE (Finset.mem_coe.2 h)
    · exact hF (Finset.mem_coe.2 h)
  -- Two conditions with the same finite set of naturals are compatible.
  have hinj : Set.InjOn (fun p : QIPoset I => p.1.1) A := by
    intro p hp q hq hpq
    by_contra hne
    have hs : p.1.1 = q.1.1 := hpq
    apply hA p hp q hq hne
    refine ⟨⟨(p.1.1, p.1.2 ∪ q.1.2), hfin _ _ p.2 q.2⟩, ?_, ?_⟩
    · refine (QIPoset.le_iff _ _).2 ⟨Finset.Subset.refl _, fun u hu => Finset.mem_union_left _ hu, ?_⟩
      intro n hn hn'
      exact (hn' hn).elim
    · refine (QIPoset.le_iff _ _).2 ⟨?_, fun u hu => Finset.mem_union_right _ hu, ?_⟩
      · intro n hn
        change n ∈ p.1.1
        rw [hs]
        exact hn
      · intro n hn hn'
        have h : n ∈ p.1.1 := hn
        rw [hs] at h
        exact (hn' h).elim
  -- Finite sets of naturals form a countable family, so the antichain is countable.
  exact Set.MapsTo.countable_of_injOn (Set.mapsTo_univ _ _) hinj Set.countable_univ

end Halbeisen
