/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.S.ramsey_null_singletons: the singletons of `[ω]^ω` in the ideal of Ramsey-null sets

This item records three observations about the ideal `𝓡₀` of completely Ramsey-null subsets of `[ω]^ω`
(the glossary's `ramseyNullIdeal`): the whole space `[ω]^ω` is not in `𝓡₀`, every singleton `{x}` with
`x ∈ [ω]^ω` is in `𝓡₀`, and so `[ω]^ω` is covered by `𝔠` sets of `𝓡₀`, whose union can be a set outside
`𝓡₀`. The book's witness for the covering is the family of all singletons, which is given as the local
definition `singletonFamilyOfInf` and is shown to be a family of the required kind. The covering and the
union claims are existential statements derived from it. The cardinality `𝔠` of `[ω]^ω` is used as the
number of sets, read as exactly `𝔠` (the family of singletons has exactly `𝔠` members).

The book's "covered by `𝔠` sets" and "union of `𝔠` sets" are both read with the family of size exactly `𝔠`.
No degenerate-case hypothesis is added. Nothing in the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF
/-- The family of singletons `{x}` for the infinite sets `x ∈ [ω]^ω`: the witness for the covering of
`[ω]^ω` by sets of `𝓡₀` in this item. -/
def singletonFamilyOfInf : Set (Set (Set ℕ)) :=
  (fun x : Set ℕ => ({x} : Set (Set ℕ))) '' infSubsets (univ : Set ℕ)

/-- Halbeisen 10.S.ramsey_null_singletons. The whole space `[ω]^ω` is not completely Ramsey-null, so it does
not belong to `𝓡₀`. -/
theorem infSubsets_univ_notMem_ramseyNullIdeal :
    infSubsets (univ : Set ℕ) ∉ ramseyNullIdeal := by
  sorry

/-- Halbeisen 10.S.ramsey_null_singletons. For every infinite `x ⊆ ω`, the singleton `{x}` is a
completely Ramsey-null subset of `[ω]^ω`, so it belongs to `𝓡₀`. -/
theorem singleton_mem_ramseyNullIdeal_of_mem_infSubsets :
    ∀ x ∈ infSubsets (univ : Set ℕ), ({x} : Set (Set ℕ)) ∈ ramseyNullIdeal := by
  sorry

/-- Halbeisen 10.S.ramsey_null_singletons (the witness). Every member of the family of singletons lies in
`𝓡₀`. -/
theorem singletonFamilyOfInf_subset_ramseyNullIdeal :
    singletonFamilyOfInf ⊆ ramseyNullIdeal := by
  sorry

/-- Halbeisen 10.S.ramsey_null_singletons (the witness). The union of the family of singletons is the whole
space `[ω]^ω`. -/
theorem sUnion_singletonFamilyOfInf :
    ⋃₀ singletonFamilyOfInf = infSubsets (univ : Set ℕ) := by
  sorry

/-- Halbeisen 10.S.ramsey_null_singletons (the witness). The family of singletons has exactly `𝔠` members. -/
theorem card_singletonFamilyOfInf : #singletonFamilyOfInf = 𝔠 := by
  sorry

/-- Halbeisen 10.S.ramsey_null_singletons. The space `[ω]^ω` can be covered by `𝔠` sets from `𝓡₀`: there is
a family of exactly `𝔠` members of `𝓡₀` whose union contains `[ω]^ω`. -/
theorem exists_ramseyNull_family_covering_card_continuum :
    ∃ F : Set (Set (Set ℕ)), F ⊆ ramseyNullIdeal ∧ infSubsets (univ : Set ℕ) ⊆ ⋃₀ F ∧ #F = 𝔠 := by
  sorry

/-- Halbeisen 10.S.ramsey_null_singletons. Some union of `𝔠` sets from `𝓡₀` is a set that does not belong to
`𝓡₀`: there is a family of exactly `𝔠` members of `𝓡₀` whose union is not in `𝓡₀`. -/
theorem exists_ramseyNull_family_union_notMem_card_continuum :
    ∃ F : Set (Set (Set ℕ)), F ⊆ ramseyNullIdeal ∧ #F = 𝔠 ∧ ⋃₀ F ∉ ramseyNullIdeal := by
  sorry

end Halbeisen
