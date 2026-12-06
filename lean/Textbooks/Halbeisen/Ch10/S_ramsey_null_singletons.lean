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

/-- Helper: the infinite set obtained from `s` by adding all odd numbers and doubling the members of `s`. -/
private def oddPlusEvens (s : Set ℕ) : Set ℕ :=
  Set.range (fun n : ℕ => 2 * n + 1) ∪ (fun n : ℕ => 2 * n) '' s

/-- Helper: `oddPlusEvens s` is infinite, since it contains all odd numbers. -/
private theorem oddPlusEvens_infinite (s : Set ℕ) : (oddPlusEvens s).Infinite :=
  (Set.infinite_range_of_injective (f := fun n : ℕ => 2 * n + 1)
    (by intro a b h; simp only at h; omega)).mono Set.subset_union_left

/-- Helper: `oddPlusEvens` is injective, since its even members recover `s`. -/
private theorem oddPlusEvens_injective : Function.Injective oddPlusEvens := by
  intro s t h
  ext n
  have key : ∀ u : Set ℕ, n ∈ u ↔ 2 * n ∈ oddPlusEvens u := by
    intro u
    unfold oddPlusEvens
    simp only [Set.mem_union, Set.mem_range, Set.mem_image]
    constructor
    · intro hn
      exact Or.inr ⟨n, hn, rfl⟩
    · rintro (⟨m, hm⟩ | ⟨m, hm, hmn⟩)
      · omega
      · have : m = n := by omega
        subst this
        exact hm
  rw [key s, key t, h]

/-- Helper: the family of infinite subsets of `ℕ` has exactly `𝔠` members. -/
private theorem mk_infSubsets_univ_eq : #(infSubsets (univ : Set ℕ)) = 𝔠 := by
  apply le_antisymm mk_infSubsets_le_continuum
  rw [← Cardinal.mk_set_nat]
  refine Cardinal.mk_le_of_injective (f := fun s : Set ℕ =>
    (⟨oddPlusEvens s, (mem_infSubsets_nat _ _).2 ⟨subset_univ _, oddPlusEvens_infinite s⟩⟩ :
      infSubsets (univ : Set ℕ))) ?_
  intro s t h
  exact oddPlusEvens_injective (congrArg Subtype.val h)

/-- Helper: the whole space `[ω]^ω` is not completely Ramsey-null. Apply the Ramsey-null property to the pair
`(∅, ω)`: it gives an infinite `y ⊆ ω` with `[∅, y]^ω ∩ [ω]^ω = ∅`, yet `y` itself lies in that intersection. -/
private theorem infSubsets_univ_notMem_ramseyNullIdeal_aux :
    infSubsets (univ : Set ℕ) ∉ ramseyNullIdeal := by
  rintro ⟨-, h⟩
  obtain ⟨y, hy, hempty⟩ :=
    h ∅ univ ⟨(mem_infSubsets_nat _ _).2 ⟨subset_rfl, infinite_univ⟩, by simp⟩
  have hy' : y ∈ infSubsets (univ : Set ℕ) :=
    (mem_infSubsets_nat _ _).2 ⟨subset_univ y, ((mem_infSubsets_nat _ _).1 hy).2⟩
  have hmem : y ∈ basicOpen ∅ y ∩ infSubsets (univ : Set ℕ) := ⟨⟨hy', by simp, by simp⟩, hy'⟩
  rw [hempty] at hmem
  exact hmem

/-- Helper: for an infinite `x ⊆ ω` the singleton `{x}` lies in `𝓡₀`. Given an admissible `(s, x')`, pick a point
`b` of `x` outside `s` (it exists since `x` is infinite) and pass to `x' \ {b}`; then `x` is not in
`[s, x' \ {b}]^ω`, because such a set would have to contain `b`, which is neither in `s` nor in `x' \ {b}`. -/
private theorem singleton_mem_ramseyNullIdeal_aux {x : Set ℕ} (hx : x ∈ infSubsets (univ : Set ℕ)) :
    ({x} : Set (Set ℕ)) ∈ ramseyNullIdeal := by
  refine ⟨singleton_subset_iff.2 hx, ?_⟩
  rw [mem_infSubsets_nat] at hx
  rintro s x' ⟨hx', -⟩
  rw [mem_infSubsets_nat] at hx'
  obtain ⟨b, hbx, hbs⟩ := (hx.2.sdiff s.finite_toSet).nonempty
  refine ⟨x' \ {b}, (mem_infSubsets_nat _ _).2 ⟨sdiff_subset, hx'.2.sdiff (finite_singleton b)⟩, ?_⟩
  rw [eq_empty_iff_forall_notMem]
  rintro z ⟨⟨-, -, hzsub⟩, hz⟩
  rw [mem_singleton_iff] at hz
  subst hz
  rcases hzsub hbx with h | h
  · exact hbs h
  · exact h.2 rfl

/-- Halbeisen 10.S.ramsey_null_singletons. The whole space `[ω]^ω` is not completely Ramsey-null, so it does
not belong to `𝓡₀`. -/
theorem infSubsets_univ_notMem_ramseyNullIdeal :
    infSubsets (univ : Set ℕ) ∉ ramseyNullIdeal :=
  infSubsets_univ_notMem_ramseyNullIdeal_aux

/-- Halbeisen 10.S.ramsey_null_singletons. For every infinite `x ⊆ ω`, the singleton `{x}` is a
completely Ramsey-null subset of `[ω]^ω`, so it belongs to `𝓡₀`. -/
theorem singleton_mem_ramseyNullIdeal_of_mem_infSubsets :
    ∀ x ∈ infSubsets (univ : Set ℕ), ({x} : Set (Set ℕ)) ∈ ramseyNullIdeal :=
  fun _ hx => singleton_mem_ramseyNullIdeal_aux hx

/-- Halbeisen 10.S.ramsey_null_singletons (the witness). Every member of the family of singletons lies in
`𝓡₀`. -/
theorem singletonFamilyOfInf_subset_ramseyNullIdeal :
    singletonFamilyOfInf ⊆ ramseyNullIdeal := by
  rintro _ ⟨x, hx, rfl⟩
  exact singleton_mem_ramseyNullIdeal_aux hx

/-- Halbeisen 10.S.ramsey_null_singletons (the witness). The union of the family of singletons is the whole
space `[ω]^ω`. -/
theorem sUnion_singletonFamilyOfInf :
    ⋃₀ singletonFamilyOfInf = infSubsets (univ : Set ℕ) := by
  rw [singletonFamilyOfInf, sUnion_image]
  exact biUnion_of_singleton _

/-- Halbeisen 10.S.ramsey_null_singletons (the witness). The family of singletons has exactly `𝔠` members. -/
theorem card_singletonFamilyOfInf : #singletonFamilyOfInf = 𝔠 := by
  rw [singletonFamilyOfInf, Cardinal.mk_image_eq (fun a b h => Set.singleton_eq_singleton_iff.1 h),
    mk_infSubsets_univ_eq]

/-- Halbeisen 10.S.ramsey_null_singletons. The space `[ω]^ω` can be covered by `𝔠` sets from `𝓡₀`: there is
a family of exactly `𝔠` members of `𝓡₀` whose union contains `[ω]^ω`. -/
theorem exists_ramseyNull_family_covering_card_continuum :
    ∃ F : Set (Set (Set ℕ)), F ⊆ ramseyNullIdeal ∧ infSubsets (univ : Set ℕ) ⊆ ⋃₀ F ∧ #F = 𝔠 :=
  ⟨singletonFamilyOfInf, singletonFamilyOfInf_subset_ramseyNullIdeal,
    sUnion_singletonFamilyOfInf.symm.subset, card_singletonFamilyOfInf⟩

/-- Halbeisen 10.S.ramsey_null_singletons. Some union of `𝔠` sets from `𝓡₀` is a set that does not belong to
`𝓡₀`: there is a family of exactly `𝔠` members of `𝓡₀` whose union is not in `𝓡₀`. -/
theorem exists_ramseyNull_family_union_notMem_card_continuum :
    ∃ F : Set (Set (Set ℕ)), F ⊆ ramseyNullIdeal ∧ #F = 𝔠 ∧ ⋃₀ F ∉ ramseyNullIdeal := by
  refine ⟨singletonFamilyOfInf, singletonFamilyOfInf_subset_ramseyNullIdeal,
    card_singletonFamilyOfInf, ?_⟩
  rw [sUnion_singletonFamilyOfInf]
  exact infSubsets_univ_notMem_ramseyNullIdeal

end Halbeisen
