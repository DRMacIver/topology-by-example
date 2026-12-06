/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.S.free_families_examples: free families of infinite sets and of ultrafilters

The item records two examples of free families: the family of all infinite subsets of ω, and the family of
members of an ultrafilter on [ω]^ω. Both are stated through the chapter glossary: a free family is the
family of positive sets of a free filter (`IsFreeFamily`), and an ultrafilter on [ω]^ω is a family of this
kind (`IsUltrafilterOnInfSubsets`). The book's condition that the ultrafilter lies in [ω]^ω is kept in the
second statement. Because `IsUltrafilterOnInfSubsets` also requires the ultrafilter to be free, the
statement `isFreeFamily_sets_of_ultrafilter_on_infSubsets` is given with the book's own condition (every
member of the filter is infinite) as its hypothesis, so that freeness is part of the conclusion rather than
assumed; the glossary form is the separate statement `isFreeFamily_of_isUltrafilterOnInfSubsets`. No
degenerate-case hypothesis is added. The book omits the proof as obvious; the proofs given here follow the
same route: the positive sets of the Fréchet filter are the infinite sets, and an ultrafilter all of whose
members are infinite contains every cofinite set and so is free.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- For an ultrafilter, the positive sets are exactly the members: a set `x` is positive when its complement
is not a member, and for an ultrafilter that holds exactly when `x` is a member. -/
private theorem positiveSets_ultrafilter (U : Ultrafilter ℕ) :
    positiveSets (U : Filter ℕ) = (U : Filter ℕ).sets := by
  ext x
  show xᶜ ∉ (U : Filter ℕ) ↔ x ∈ (U : Filter ℕ)
  exact Ultrafilter.compl_notMem_iff

/-- Halbeisen 11.S.free_families_examples. The family `[ω]^ω` of infinite subsets of ω is a free family,
being the family of positive sets of the Fréchet filter. -/
theorem infSubsets_univ_isFreeFamily : IsFreeFamily (infSubsets (Set.univ : Set ℕ)) := by
  refine ⟨Filter.cofinite, ⟨?_, le_rfl⟩, ?_⟩
  · intro x hx hfin
    have hcompl : (xᶜ).Finite := Filter.mem_cofinite.mp hx
    have huniv : (x ∪ xᶜ).Finite := hfin.union hcompl
    rw [Set.union_compl_self] at huniv
    exact Set.infinite_univ huniv
  · ext x
    rw [mem_infSubsets_nat]
    constructor
    · rintro ⟨-, hx⟩ hc
      have hc' : (xᶜ)ᶜ.Finite := Filter.mem_cofinite.mp hc
      rw [compl_compl] at hc'
      exact hx hc'
    · intro h
      have h' : xᶜ ∉ (Filter.cofinite : Filter ℕ) := h
      refine ⟨Set.subset_univ _, fun hfin => h' ?_⟩
      rw [Filter.mem_cofinite, compl_compl]
      exact hfin

/-- Halbeisen 11.S.free_families_examples (glossary form). Every ultrafilter on `[ω]^ω`, in the glossary
sense of `IsUltrafilterOnInfSubsets`, is a free family. -/
theorem isFreeFamily_of_isUltrafilterOnInfSubsets {E : Set (Set ℕ)} (hE : IsUltrafilterOnInfSubsets E) :
    IsFreeFamily E := by
  obtain ⟨U, hU, rfl⟩ := hE
  exact ⟨U, hU, (positiveSets_ultrafilter U).symm⟩

/-- Halbeisen 11.S.free_families_examples. For an ultrafilter `U` whose members are all infinite (an
ultrafilter on `[ω]^ω`), the family of members of `U` is a free family. -/
theorem isFreeFamily_sets_of_ultrafilter_on_infSubsets {U : Ultrafilter ℕ}
    (hU : IsFilterInInfSubsets (U : Filter ℕ)) :
    IsFreeFamily (U : Filter ℕ).sets := by
  refine ⟨(U : Filter ℕ), ⟨hU, ?_⟩, (positiveSets_ultrafilter U).symm⟩
  refine Filter.le_def.2 fun s hs => ?_
  rcases U.mem_or_compl_mem s with h | h
  · exact h
  · exact absurd (Filter.mem_cofinite.mp hs) (hU sᶜ h)

end Halbeisen
