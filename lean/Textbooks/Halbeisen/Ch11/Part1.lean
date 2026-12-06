/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# `Halbeisen.Ch11.Part1` (part 1 of 2)

This module consolidates 27 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch11.S_filter_subset_positive`: Halbeisen 11.S.filter_subset_positive: a filter is contained in its positive sets
* `Halbeisen.Ch11.I11_0`: Halbeisen 11.0: positive sets and meeting every member of a filter
* `Halbeisen.Ch11.S_positive_union_ultrafilters`: Halbeisen 11.S.positive_union_ultrafilters: positive sets as a union of ultrafilters
* `Halbeisen.Ch11.S_ultrafilter_positive_fixed`: Halbeisen 11.S.ultrafilter_positive_fixed: positive sets of an ultrafilter
* `Halbeisen.Ch11.S_ultrafilter_union_property`: Halbeisen 11.S.ultrafilter_union_property: the union property of ultrafilters and positive sets
* `Halbeisen.Ch11.I11_1`: Halbeisen 11.1: positive sets of a filter contain one of two summands
* `Halbeisen.Ch11.S_ultrafilter_is_free`: Halbeisen 11.S.ultrafilter_is_free: ultrafilters on `[ω]^ω` are free
* `Halbeisen.Ch11.S_free_positive_description`: Halbeisen 11.S.free_positive_description: positive sets of free filters and of ultrafilters
* `Halbeisen.Ch11.S_free_families_examples`: Halbeisen 11.S.free_families_examples: free families of infinite sets and of ultrafilters
* `Halbeisen.Ch11.S_free_family_no_finite`: Halbeisen 11.S.free_family_no_finite: members of a free family
* `Halbeisen.Ch11.S_free_family_intersections`: Halbeisen 11.S.free_family_intersections: free families closed under finite intersections
* `Halbeisen.Ch11.S_bar_max`: Halbeisen 11.S.bar_max: the bar of a nonempty finite set is its maximum
* `Halbeisen.Ch11.I11_2`: Halbeisen 11.2: the family of infinite sets of naturals is happy
* `Halbeisen.Ch11.I11_3`: Halbeisen 11.3: the mad filter of a mad family is a free filter but not an ultrafilter
* `Halbeisen.Ch11.I11_4`: Halbeisen 11.4: the positive sets of a mad filter form a happy family
* `Halbeisen.Ch11.I11_5`: Halbeisen 11.5: a characterisation of happy families by decreasing sequences
* `Halbeisen.Ch11.I11_6`: Halbeisen 11.6: Ramsey, partition and happy ultrafilters
* `Halbeisen.Ch11.I11_7`: Halbeisen 11.7: Ramsey ultrafilters and homogeneous colourings
* `Halbeisen.Ch11.I11_9`: Halbeisen 11.9: Q-points are exactly the ultrafilters that meet every interval partition in a thin set
* `Halbeisen.Ch11.I11_10`: Halbeisen 11.10: Ramsey ultrafilters as P-point and Q-point ultrafilters
* `Halbeisen.Ch11.I11_11`: Halbeisen 11.11: two further characterisations of P-points
* `Halbeisen.Ch11.I11_12`: Halbeisen 11.12: a characterisation of P-points by tails of countable families
* `Halbeisen.Ch11.I11_13`: Halbeisen 11.13: P-points, Q-points and Ramsey ultrafilters through functions
* `Halbeisen.Ch11.I11_14`: Halbeisen 11.14: the increasing enumerations of an ultrafilter
* `Halbeisen.Ch11.I11_15`: Halbeisen 11.15: the dominating number and P-points
* `Halbeisen.Ch11.S_ramsey_p_family_inclusion`: Halbeisen 11.S.ramsey_p_family_inclusion: the infinite subsets form a Ramsey family, and Ramsey families are P-families
* `Halbeisen.Ch11.I11_16`: Halbeisen 11.16: free ultrafilters that are P-points or Ramsey ultrafilters, and the matching families

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section S_filter_subset_positive

/-!
## Halbeisen 11.S.filter_subset_positive: a filter is contained in its positive sets

The item observes that every member of a filter `F` on `ω` is a positive set, so `F ⊆ F⁺`. The family
`F` is `F.sets` and the positive sets are the glossary's `positiveSets F`. The glossary notion does not
carry the standing restriction that the filter lies in `[ω]^ω`, so the hypothesis `IsFilterInInfSubsets F`
is stated explicitly, as the book's standing convention requires. This hypothesis is also what makes `F`
a proper filter: without it the claim fails for the improper filter, whose positive sets are empty.
No degenerate-case hypothesis is added.

The item has no deferred parts. Its proof is short: if `z ∈ F` and `zᶜ ∈ F`, the intersection `∅` lies in
`F`, which is impossible for a filter of infinite sets; the Lean proof does exactly this step.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.S.filter_subset_positive. Every member of a filter on `ω` consisting of infinite sets
is a positive set of that filter, so the filter is contained in its family of positive sets. -/
theorem filter_subset_positiveSets {F : Filter ℕ} (hF : IsFilterInInfSubsets F) :
    F.sets ⊆ positiveSets F := by
  intro z hz
  show zᶜ ∉ F
  intro hzc
  have hempty : z ∩ zᶜ ∈ F := F.inter_mem hz hzc
  rw [Set.inter_compl_self] at hempty
  exact (hF _ hempty) Set.finite_empty

end Halbeisen

end S_filter_subset_positive

section I11_0

/-!
## Halbeisen 11.0: positive sets and meeting every member of a filter

The item gives a second description of the positive sets `F⁺` of a filter `F` on `ω`: a set `x` is positive
exactly when it meets every member of `F`. The Lean `positiveSets F` is the family of sets whose complement is
not in `F`, and the book's standing condition that the filter lies in `[ω]^ω` is restored as the hypothesis
`IsFilterInInfSubsets F`, as the glossary's dropped-condition record requires. The proof is the book's: a set
whose complement is in `F` is disjoint from that member, and conversely the complement of a set that misses a
member of `F` is a member of `F`. The argument is carried out in the glossary's basic API lemma.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.0. For a filter `F` on `ω` all of whose members are infinite, a set `x` belongs to `F⁺`
exactly when `x` meets every member of `F`. -/
theorem positiveSets_iff_meets_members {F : Filter ℕ} (hF : IsFilterInInfSubsets F) (x : Set ℕ) :
    x ∈ positiveSets F ↔ ∀ z ∈ F, (x ∩ z).Nonempty := by
  have _hmem := hF
  exact mem_positiveSets_iff F x

end Halbeisen

end I11_0

section S_positive_union_ultrafilters

/-!
## Halbeisen 11.S.positive_union_ultrafilters: positive sets as a union of ultrafilters

The item gives an alternative description of the positive sets `F⁺` of a filter `F`: they are exactly the sets
that belong to some ultrafilter on `ω` containing `F`, so `F⁺` is the union of all such ultrafilters. The
statement is for the glossary notion `positiveSets`, and the ultrafilters are Mathlib's `Ultrafilter ℕ`, written
through their families of members `(U : Filter ℕ).sets`. The book's standing condition that the filter lies in
`[ω]^ω` is restored as the hypothesis `IsFilterInInfSubsets F`, which is the condition that the glossary notion
`positiveSets` drops. The proof uses the glossary bridge `mem_positiveSets_iff` (the book's Fact 11.0) and
Mathlib's ultrafilter lemma, applied to the filter `F` together with the principal filter of `x`. No deferred
parts are formalized, and no hypothesis is added beyond the restored condition.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.S.positive_union_ultrafilters. For a filter `F` on `ω` lying in `[ω]^ω`, the positive sets of `F`
are exactly the members of the ultrafilters on `ω` that contain `F`, taken together. -/
theorem positiveSets_eq_iUnion_ultrafilters (F : Filter ℕ) (hF : IsFilterInInfSubsets F) :
    positiveSets F = ⋃ (U : Ultrafilter ℕ) (_ : F.sets ⊆ (U : Filter ℕ).sets), (U : Filter ℕ).sets := by
  have _hIgnored := hF
  clear _hIgnored hF
  ext x
  simp only [mem_iUnion, exists_prop]
  constructor
  · intro hx
    -- A positive set meets every member of `F`, so `F` together with `x` generates a proper filter.
    have hne : (F ⊓ Filter.principal x).NeBot := by
      rw [Filter.inf_principal_neBot_iff]
      intro z hz
      obtain ⟨y, hy⟩ := (mem_positiveSets_iff F x).1 hx z hz
      exact ⟨y, hy.2, hy.1⟩
    have := hne
    -- An ultrafilter below `F ⊓ 𝓟 x` contains `F` and `x`.
    obtain ⟨U, hU⟩ := Filter.exists_ultrafilter_le (F ⊓ Filter.principal x)
    have hUF : (U : Filter ℕ) ≤ F := hU.trans inf_le_left
    refine ⟨U, fun s hs => Filter.le_def.1 hUF s hs, ?_⟩
    exact Filter.le_principal_iff.1 (hU.trans inf_le_right)
  · rintro ⟨U, hsub, hx⟩
    rw [mem_positiveSets_iff]
    intro z hz
    have hz' : z ∈ (U : Filter ℕ) := hsub hz
    exact Filter.nonempty_of_mem (Filter.inter_mem hx hz')

end Halbeisen

end S_positive_union_ultrafilters

section S_ultrafilter_positive_fixed

/-!
## Halbeisen 11.S.ultrafilter_positive_fixed: positive sets of an ultrafilter

The item states that for an ultrafilter `U` on `ω` the positive sets `U⁺` coincide with `U` itself. Here
`U` is an `Ultrafilter ℕ`, and `positiveSets` is the glossary notion `F⁺` for a `Filter ℕ`, applied to the
underlying filter of `U`; the book's `U ⊆ 𝒫(ω)` is the type of `U`. The claim is stated for every ultrafilter,
as the book does here, and does not need the book's standing condition `F ⊆ [ω]^ω` on filters (the item
applies to arbitrary subsets of `𝒫(ω)`), so that condition is not restored. The statement is an immediate
consequence of the book's description of `F⁺` as the union of the ultrafilters containing `F`, and the proof
reduces to the complement property of ultrafilters.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.S.ultrafilter_positive_fixed. For an ultrafilter `U` on `ω`, a set is positive for `U`
exactly when it belongs to `U`, so the positive sets of `U` are `U`. new. -/
theorem positiveSets_ultrafilter_eq (U : Ultrafilter ℕ) :
    positiveSets (U : Filter ℕ) = {x : Set ℕ | x ∈ U} := by
  ext x
  -- `x` is positive exactly when its complement is not in `U`; for an ultrafilter, the complement of a
  -- set is in `U` exactly when the set is not.
  have h : xᶜ ∈ U ↔ x ∉ U := Ultrafilter.compl_mem_iff_notMem
  change xᶜ ∉ (U : Filter ℕ) ↔ x ∈ U
  constructor
  · intro hc
    by_contra hx
    exact hc (h.2 hx)
  · intro hx hc
    exact (h.1 hc) hx

end Halbeisen

end S_ultrafilter_positive_fixed

section S_ultrafilter_union_property

/-!
## Halbeisen 11.S.ultrafilter_union_property: the union property of ultrafilters and positive sets

The item makes three claims about a set of naturals that lies in a union. First, for an ultrafilter on `ω` (the
glossary type `Ultrafilter ℕ`), if the union of two sets belongs to it then one of the two sets belongs to it.
Second, this fails for filters in general: there is a filter of the kind the chapter works with, all of whose
members are infinite, for which the property does not hold. Third, the property holds for the positive sets
`F⁺` (the glossary predicate `positiveSets`) of such a filter. The filter hypothesis `IsFilterInInfSubsets F` of
the third claim is the chapter's standing condition that filters lie in `[ω]^ω`; the second claim quantifies over
filters with the same condition, which is the chapter's reading of "filters". Both are stated as the book's
standing condition requires, so the statements carry no hypothesis the book does not state.
The book's statement of the third claim is its Lemma 11.1, and the item's remark omits its proof as obvious.
No deferred parts are formalized, and no hypothesis is added beyond the restored filter condition.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.S.ultrafilter_union_property. For an ultrafilter `U` on `ω`, if the union of two sets lies in
`U`, then one of the two sets lies in `U`. -/
theorem ultrafilter_union_mem_or_mem (U : Ultrafilter ℕ) {x y : Set ℕ} (h : x ∪ y ∈ U) :
    x ∈ U ∨ y ∈ U := by
  exact Ultrafilter.union_mem_iff.mp h

/-- Halbeisen 11.S.ultrafilter_union_property. The union property fails for filters in general: there is a
filter `F` on `ω` with all members infinite, and two sets whose union lies in `F` while neither lies in `F`. -/
theorem filter_union_mem_or_mem_fails :
    ¬ ∀ (F : Filter ℕ), IsFilterInInfSubsets F → ∀ x y : Set ℕ, x ∪ y ∈ F → x ∈ F ∨ y ∈ F := by
  intro h
  have hc : IsFilterInInfSubsets (Filter.cofinite : Filter ℕ) := by
    intro x hx hfin
    have hu : (x ∪ xᶜ).Finite := hfin.union (Filter.mem_cofinite.mp hx)
    rw [Set.union_compl_self] at hu
    exact Set.infinite_univ hu
  have hcover : ({n : ℕ | n % 2 = 0} ∪ {n : ℕ | n % 2 = 1} : Set ℕ) ∈ (Filter.cofinite : Filter ℕ) := by
    have huniv : ({n : ℕ | n % 2 = 0} ∪ {n : ℕ | n % 2 = 1} : Set ℕ) = Set.univ := by
      ext n
      simp only [Set.mem_union, Set.mem_ofPred_eq, Set.mem_univ, iff_true]
      exact Nat.mod_two_eq_zero_or_one n
    rw [huniv]
    exact Filter.univ_mem
  have hodd_inf : ({n : ℕ | n % 2 = 1} : Set ℕ).Infinite :=
    Set.infinite_of_forall_exists_gt (fun a => ⟨2 * a + 1, by show (2 * a + 1) % 2 = 1; omega, by omega⟩)
  have heven_inf : ({n : ℕ | n % 2 = 0} : Set ℕ).Infinite :=
    Set.infinite_of_forall_exists_gt (fun a => ⟨2 * a + 2, by show (2 * a + 2) % 2 = 0; omega, by omega⟩)
  have hnot_even : ({n : ℕ | n % 2 = 0} : Set ℕ) ∉ (Filter.cofinite : Filter ℕ) := by
    intro hm
    have hcompl : ({n : ℕ | n % 2 = 0} : Set ℕ)ᶜ = {n : ℕ | n % 2 = 1} := by
      ext n
      simp only [Set.mem_compl_iff, Set.mem_ofPred_eq]
      omega
    exact hodd_inf (hcompl ▸ Filter.mem_cofinite.mp hm)
  have hnot_odd : ({n : ℕ | n % 2 = 1} : Set ℕ) ∉ (Filter.cofinite : Filter ℕ) := by
    intro hm
    have hcompl : ({n : ℕ | n % 2 = 1} : Set ℕ)ᶜ = {n : ℕ | n % 2 = 0} := by
      ext n
      simp only [Set.mem_compl_iff, Set.mem_ofPred_eq]
      omega
    exact heven_inf (hcompl ▸ Filter.mem_cofinite.mp hm)
  rcases h Filter.cofinite hc _ _ hcover with h1 | h1
  · exact hnot_even h1
  · exact hnot_odd h1

/-- Halbeisen 11.S.ultrafilter_union_property (Lemma 11.1 of the book). For a filter `F` on `ω` with all members
infinite, if the union of two sets is a positive set of `F`, then one of the two sets is a positive set of `F`. -/
theorem positiveSets_union_mem_or_mem {F : Filter ℕ} (hF : IsFilterInInfSubsets F) {x y : Set ℕ}
    (h : x ∪ y ∈ positiveSets F) : x ∈ positiveSets F ∨ y ∈ positiveSets F := by
  -- The argument below only uses that complements of the two sets, which lie in `F`, have intersection in `F`;
  -- the infinite-members hypothesis is not needed for this direction.
  have _hfilter : IsFilterInInfSubsets F := hF
  by_contra hcon
  rw [not_or] at hcon
  obtain ⟨hx, hy⟩ := hcon
  have hx' : xᶜ ∈ F := not_not.mp hx
  have hy' : yᶜ ∈ F := not_not.mp hy
  have h' : (x ∪ y)ᶜ ∉ F := h
  apply h'
  rw [Set.compl_union]
  exact Filter.inter_mem hx' hy'

end Halbeisen

end S_ultrafilter_union_property

section I11_1

/-!
## Halbeisen 11.1: positive sets of a filter contain one of two summands

The item says that if the positive sets of a filter `F` on `ω` contain a union `x ∪ y`, then they contain
`x` or `y`. The filter is a `Filter ℕ`, and the positive sets are the glossary's `positiveSets F`, that is
the sets whose complement is not in `F`. The book's standing restriction that the filter lies in `[ω]^ω` is
stated as the separate hypothesis `IsFilterInInfSubsets F`, as the glossary requires. The statement is
proved for every filter by the complement argument of the book; the restriction is not used in the proof.
No degenerate-case hypothesis is needed and no hypothesis is added.

The item has no deferred parts. The book's Fact 11.0 and the remarks around the lemma are not part of this
item.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.1. If a filter `F` on `ω` lies in `[ω]^ω`, and the positive sets of `F` contain `x ∪ y`,
then they contain `x` or `y`. -/
theorem mem_positiveSets_of_union_mem_positiveSets (F : Filter ℕ) (hF : IsFilterInInfSubsets F)
    (x y : Set ℕ) (h : x ∪ y ∈ positiveSets F) :
    x ∈ positiveSets F ∨ y ∈ positiveSets F := by
  -- The argument below does not use the restriction `hF` to infinite members; the line records that.
  have _ := hF
  by_contra hcon
  -- If neither set is positive, both complements lie in `F`, and so does the complement of their union.
  have hx : xᶜ ∈ F := by
    by_contra h'
    exact hcon (Or.inl h')
  have hy : yᶜ ∈ F := by
    by_contra h'
    exact hcon (Or.inr h')
  have hu : (x ∪ y)ᶜ ∈ F := by
    rw [compl_union]
    exact Filter.inter_mem hx hy
  exact h hu

end Halbeisen

end I11_1

section S_ultrafilter_is_free

/-!
## Halbeisen 11.S.ultrafilter_is_free: ultrafilters on `[ω]^ω` are free

The item states that every ultrafilter on `[ω]^ω` is free. An ultrafilter on `[ω]^ω` is an ultrafilter `U` on
`ω` (a Lean `Ultrafilter ℕ`) with `U ⊆ [ω]^ω`, that is, all of its members are infinite
(`IsFilterInInfSubsets`). The conclusion is the glossary predicate `IsFreeUltrafilter`: `U` lies in `[ω]^ω` and
contains the Fréchet filter, so every set with finite complement belongs to `U`.

No deferred parts are formalized. No hypothesis is added beyond `U ⊆ [ω]^ω`.
-/

namespace Halbeisen

/-- Halbeisen 11.S.ultrafilter_is_free. An ultrafilter on `ω` all of whose members are infinite is free: it
contains every set whose complement is finite (the Fréchet filter). -/
theorem ultrafilter_is_free (U : Ultrafilter ℕ) (hU : IsFilterInInfSubsets (U : Filter ℕ)) :
    IsFreeUltrafilter U := by
  refine ⟨hU, Filter.le_def.2 fun s hs => ?_⟩
  by_contra hns
  have hcompl : sᶜ ∈ (U : Filter ℕ) := (Ultrafilter.compl_mem_iff_notMem).2 hns
  exact (hU sᶜ hcompl) (Filter.mem_cofinite.mp hs)

end Halbeisen

end S_ultrafilter_is_free

section S_free_positive_description

/-!
## Halbeisen 11.S.free_positive_description: positive sets of free filters and of ultrafilters

The item makes two observations about the positive sets `F⁺` of a filter `F` on `ω`. For a free filter `F`,
a set `x` is positive exactly when its intersection with every member of `F` is countably infinite. A filter
`U` consisting of infinite sets is an ultrafilter exactly when it equals its own family of positive sets.
The glossary's `positiveSets F` is the book's `F⁺`, and "ultrafilter on `[ω]^ω`" for a family is the
glossary's `IsUltrafilterOnInfSubsets`, the family of members of a free ultrafilter. The cardinality `|x ∩ z| = ω`
is written as `Cardinal.mk` equal to `Cardinal.aleph0`.

The hypothesis that the filter `U` lies in `[ω]^ω` is stated explicitly, as the book's standing convention for
filters requires. It is also what makes the book's "ultrafilter" the free one: the claim is read as
"`U` is the family of members of a free ultrafilter on `ω`", which is the glossary's notion.
No degenerate-case hypothesis is added and no part of the item is deferred.
-/

namespace Halbeisen

open Set

/-- A subset of `ω` has cardinality `ℵ₀` exactly when it is infinite: an infinite subset of `ω` is
countable, and a countable infinite set has cardinality `ℵ₀`. -/
private theorem card_eq_aleph0_iff_infinite (s : Set ℕ) :
    Cardinal.mk ↥s = Cardinal.aleph0 ↔ s.Infinite := by
  rw [← Set.infinite_coe_iff]
  constructor
  · intro h
    exact Cardinal.aleph0_le_mk_iff.mp h.ge
  · intro h
    exact Cardinal.mk_eq_aleph0 _

/-- For a free filter, a set is positive exactly when it meets every member of the filter in an infinite set.
If `x ∩ z` is finite for some member `z`, then its complement is in the filter (as it is cofinite), so `z` minus
`x` is a member contained in `xᶜ`, and `xᶜ` is in the filter, so `x` is not positive. Conversely, if `xᶜ` is a
member, it meets `x` in the empty set. -/
private theorem mem_positiveSets_iff_infinite {F : Filter ℕ} (hF : IsFreeFilter F) (x : Set ℕ) :
    x ∈ positiveSets F ↔ ∀ z ∈ F, (x ∩ z).Infinite := by
  have hcof := ((isFreeFilter_iff F).1 hF).2
  constructor
  · intro hx z hz hfin
    have hx' : xᶜ ∉ F := hx
    apply hx'
    have h1 : (x ∩ z)ᶜ ∈ F := hcof _ (by rw [compl_compl]; exact hfin)
    have h2 : z ∩ (x ∩ z)ᶜ ∈ F := Filter.inter_mem hz h1
    refine Filter.mem_of_superset h2 ?_
    intro y hy hyx
    exact hy.2 ⟨hyx, hy.1⟩
  · intro h
    show xᶜ ∉ F
    intro hxc
    have hinf := h xᶜ hxc
    rw [Set.inter_compl_self] at hinf
    exact hinf Set.finite_empty

/-- Halbeisen 11.S.free_positive_description. For a free filter `F` on `ω`, a set `x` is positive exactly when
`x ∩ z` is countably infinite for every member `z` of `F`. -/
theorem positiveSets_eq_infinite_intersections {F : Filter ℕ} (hF : IsFreeFilter F) :
    positiveSets F = {x : Set ℕ | ∀ z ∈ F, Cardinal.mk (↥(x ∩ z)) = Cardinal.aleph0} := by
  ext x
  simp only [Set.mem_ofPred_eq, card_eq_aleph0_iff_infinite]
  exact mem_positiveSets_iff_infinite hF x

/-- Halbeisen 11.S.free_positive_description. A filter `U` consisting of infinite sets is an ultrafilter (its
family of members is an ultrafilter on `[ω]^ω`) exactly when `U` equals its family of positive sets. -/
theorem isUltrafilterOnInfSubsets_sets_iff_eq_positiveSets {U : Filter ℕ} (hU : IsFilterInInfSubsets U) :
    IsUltrafilterOnInfSubsets U.sets ↔ U.sets = positiveSets U := by
  constructor
  · rintro ⟨V, hV, hVsets⟩
    have hmem : ∀ s, s ∈ U ↔ s ∈ (V : Filter ℕ) := fun s => (Set.ext_iff.mp hVsets s).symm
    ext x
    show x ∈ U ↔ xᶜ ∉ U
    rw [hmem x, hmem xᶜ]
    have key : xᶜᶜ ∈ V ↔ xᶜ ∉ V := Ultrafilter.compl_mem_iff_notMem
    rw [compl_compl] at key
    exact key
  · intro h
    have hs : ∀ s : Set ℕ, s ∈ U ↔ sᶜ ∉ U := fun s => Set.ext_iff.mp h s
    have h' : ∀ s : Set ℕ, sᶜ ∉ U ↔ s ∈ U := fun s => (hs s).symm
    have hfree : IsFreeUltrafilter (Ultrafilter.ofComplNotMemIff U h') := by
      show IsFreeFilter U
      refine (isFreeFilter_iff U).2 ⟨hU, fun s hs' => ?_⟩
      by_contra hsU
      have hc : sᶜ ∈ U := by
        by_contra h2
        exact hsU ((hs s).2 h2)
      exact hU _ hc hs'
    exact ⟨Ultrafilter.ofComplNotMemIff U h', hfree, rfl⟩

end Halbeisen

end S_free_positive_description

section S_free_families_examples

/-!
## Halbeisen 11.S.free_families_examples: free families of infinite sets and of ultrafilters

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

end S_free_families_examples

section S_free_family_no_finite

/-!
## Halbeisen 11.S.free_family_no_finite: members of a free family

The item makes two remarks about a free family `E` of subsets of `ω`: every member of `E` is infinite, and `E` is
closed under taking supersets. Both are stated for the glossary predicate `IsFreeFamily`, which says that `E` is the
family of positive sets of a free filter, and the membership and superset relations are the ones of `Set ℕ`.
The book's standing condition that the filter lies in `[ω]^ω` is part of `IsFreeFamily` through
`IsFreeFilter`, so no condition is added. No deferred parts are formalized, and no hypothesis is added.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.S.free_family_no_finite. Every member of a free family is an infinite subset of `ω`, that is,
a free family contains no finite set. -/
theorem free_family_member_infinite {E : Set (Set ℕ)} (hE : IsFreeFamily E) :
    ∀ x ∈ E, x.Infinite := by
  obtain ⟨F, hF, rfl⟩ := hE
  have hF' := (isFreeFilter_iff F).1 hF
  intro x hx
  by_contra hfin
  have hxfin : x.Finite := Set.not_infinite.1 hfin
  apply hx
  apply hF'.2 xᶜ
  rw [compl_compl]
  exact hxfin

/-- Halbeisen 11.S.free_family_no_finite. A free family is closed under supersets: if a set belongs to the
family, so does every superset of it inside `ω`. -/
theorem free_family_superset_closed {E : Set (Set ℕ)} (hE : IsFreeFamily E) :
    ∀ x ∈ E, ∀ y : Set ℕ, x ⊆ y → y ∈ E := by
  obtain ⟨F, _, rfl⟩ := hE
  intro x hx y hxy hyc
  exact hx (Filter.mem_of_superset hyc (compl_subset_compl.2 hxy))

end Halbeisen

end S_free_family_no_finite

section S_free_family_intersections

/-!
## Halbeisen 11.S.free_family_intersections: free families closed under finite intersections

The item says that a free family is closed under finite intersections exactly when it is an ultrafilter on
`[ω]^ω`. The free family is the glossary predicate `IsFreeFamily`, and "ultrafilter on `[ω]^ω`" is the glossary
predicate `IsUltrafilterOnInfSubsets`, which asks that the family be the family of members of a free ultrafilter.
"Closed under finite intersections" is read literally: the intersection of the members of every finite subfamily
of `E` lies in `E`. The empty subfamily gives `ω`, so the condition includes `ω ∈ E`. The item is a single
equivalence, stated for a free family `E`; no deferred parts are formalized, and no hypothesis is added.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.S.free_family_intersections. For a free family `E` of subsets of `ω`, the family is closed
under finite intersections exactly when it is an ultrafilter on `[ω]^ω`. -/
theorem free_family_closed_under_finite_inter_iff_ultrafilter {E : Set (Set ℕ)} (hE : IsFreeFamily E) :
    (∀ s : Finset (Set ℕ), (↑s : Set (Set ℕ)) ⊆ E → ⋂₀ (↑s : Set (Set ℕ)) ∈ E) ↔
      IsUltrafilterOnInfSubsets E := by
  classical
  constructor
  · intro H
    have hfree : IsFreeFamily E := hE
    obtain ⟨F, hF, hEF⟩ := hE
    have hinf : ∀ x ∈ F, x.Infinite := ((isFreeFilter_iff F).1 hF).1
    have hcof : ∀ s : Set ℕ, sᶜ.Finite → s ∈ F := ((isFreeFilter_iff F).1 hF).2
    -- membership in the family `F⁺`: `x` is in `E` exactly when its complement is not in `F`
    have hmem : ∀ x : Set ℕ, x ∈ E ↔ xᶜ ∉ F := by
      subst hEF
      intro x
      exact Iff.rfl
    -- the empty set is not in `E`, since `ω` is in `F`
    have hemp : (∅ : Set ℕ) ∉ E := fun h => (hmem ∅).1 h (by rw [Set.compl_empty]; exact (Filter.univ_mem : Set.univ ∈ F))
    -- every set or its complement is in `E`: if `x` is not in `E`, its complement lies in `F`, and `x` cannot
    -- lie in `F` too, because `x ∩ xᶜ = ∅` would then be an infinite member of `F` that is empty
    have hcomp : ∀ x : Set ℕ, x ∈ E ∨ xᶜ ∈ E := by
      intro x
      by_cases hx : xᶜ ∉ F
      · exact Or.inl ((hmem x).2 hx)
      · right
        rw [hmem, compl_compl]
        intro hxF
        have hxc : xᶜ ∈ F := not_not.1 hx
        have hempty : (∅ : Set ℕ) ∈ F := by
          have := Filter.inter_mem hxF hxc
          rwa [Set.inter_compl_self] at this
        exact Set.not_infinite.2 Set.finite_empty (hinf _ hempty)
    have huniv : (Set.univ : Set ℕ) ∈ E := by
      simpa using H ∅ (by simp)
    have hinter : ∀ x y : Set ℕ, x ∈ E → y ∈ E → x ∩ y ∈ E := by
      intro x y hx hy
      have := H {x, y} (by
        simp only [Finset.coe_insert, Finset.coe_singleton, Set.insert_subset_iff, Set.singleton_subset_iff]
        exact ⟨hx, hy⟩)
      simpa using this
    let G : Filter ℕ :=
      { sets := E
        univ_sets := huniv
        sets_of_superset := fun {x y} hx hxy => free_family_superset_closed hfree x hx y hxy
        inter_sets := fun {x y} hx hy => hinter x y hx hy }
    have hiff : ∀ s : Set ℕ, sᶜ ∉ G ↔ s ∈ G := by
      intro s
      change sᶜ ∉ E ↔ s ∈ E
      constructor
      · intro hsc
        rcases hcomp s with h | h
        · exact h
        · exact absurd h hsc
      · intro hs hsc
        have hm := hinter s sᶜ hs hsc
        rw [Set.inter_compl_self] at hm
        exact hemp hm
    refine ⟨Ultrafilter.ofComplNotMemIff G hiff, ?_, rfl⟩
    refine (isFreeFilter_iff _).2 ⟨fun x hx => free_family_member_infinite hfree x hx, fun s hs => ?_⟩
    exact (hmem s).2 (fun h => hinf _ h hs)
  · rintro ⟨U, _, hUE⟩
    subst hUE
    intro s hs
    exact (Filter.sInter_mem s.finite_toSet).2 hs

end Halbeisen

end S_free_family_intersections

section S_bar_max

/-!
## Halbeisen 11.S.bar_max: the bar of a nonempty finite set is its maximum

The item notes that for a nonempty finite set `s` of naturals, the number `s̄` (the union of `s`, viewed as
a number) is the maximum of `s`, and hence the successor `s̄⁺` is the maximum plus one. The glossary's `bar`
is the union notion of the book, and the glossary's `bar_eq_max'` is the bridge to `Finset.max'`. The two
claims are stated separately, each as a theorem about the glossary notions. The successor of a natural
number `n` is `n + 1`, so the second claim reads `bar s + 1 = s.max' hs + 1`.

No degenerate-case hypothesis is added: the item concerns only nonempty sets, and the statements carry
the nonemptiness hypothesis `hs`. The item has no deferred parts.
-/

namespace Halbeisen

/-- Halbeisen 11.S.bar_max. For a nonempty finite set `s` of naturals, the bar `s̄` is the maximum of `s`. -/
theorem bar_eq_max_of_nonempty {s : Finset ℕ} (hs : s.Nonempty) :
    bar s = s.max' hs :=
  bar_eq_max' hs

/-- Halbeisen 11.S.bar_max. For a nonempty finite set `s` of naturals, the successor `s̄⁺` of the bar
of `s` is the maximum of `s` plus one. -/
theorem bar_succ_eq_max_add_one_of_nonempty {s : Finset ℕ} (hs : s.Nonempty) :
    bar s + 1 = s.max' hs + 1 := by
  rw [bar_eq_max' hs]

end Halbeisen

end S_bar_max

section I11_2

/-!
## Halbeisen 11.2: the family of infinite sets of naturals is happy

The item says that the family of all countably infinite subsets of `ω` is a happy family. The family is the
glossary's `infSubsets (Set.univ : Set ℕ)`, and the claim is the glossary predicate `IsHappyFamily` applied to
it. The happy condition in the glossary includes freeness of the family, so the statement covers both parts of
the book's definition. No hypothesis is added and no degenerate-case hypothesis is needed. The proof is the
book's diagonalisation argument: each finite stage `n` has a finite intersection of the sets `f s` with
`s ⊆ {0, …, n}`, which lies in the filter generated by the family and so is infinite. Choosing a number of that
intersection above the previous one gives a strictly increasing sequence whose range diagonalises the family.

The item has no deferred parts.
-/

namespace Halbeisen

open Set

/-- For a family `f` of infinite sets whose generated filter lies in the infinite sets, and any `n`, there is a
number `m > n` lying in every `f s` with `s ⊆ {0, …, n}`. The intersection of those finitely many sets is a
member of the generated filter, hence infinite. -/
private theorem exists_step_mem (f : Finset ℕ → Set ℕ)
    (hfil : ∀ y ∈ fil (Set.range f), y ∈ infSubsets (Set.univ : Set ℕ)) (n : ℕ) :
    ∃ m, n < m ∧ ∀ s : Finset ℕ, s ⊆ Finset.range (n + 1) → m ∈ f s := by
  let t : Finset (Set ℕ) := ((Finset.range (n + 1)).powerset).image f
  have htsub : (t : Set (Set ℕ)) ⊆ Set.range f := by
    intro y hy
    obtain ⟨s, -, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hy)
    exact ⟨s, rfl⟩
  have hmem : ⋂₀ (t : Set (Set ℕ)) ∈ fil (Set.range f) :=
    (mem_fil_iff _ _).2 ⟨(t : Set (Set ℕ)), htsub, Finset.finite_toSet t, subset_rfl⟩
  have hinf : (⋂₀ (t : Set (Set ℕ))).Infinite := ((mem_infSubsets_nat _ _).1 (hfil _ hmem)).2
  obtain ⟨m, hm, hnm⟩ := hinf.exists_gt n
  refine ⟨m, hnm, fun s hs => ?_⟩
  exact Set.mem_sInter.1 hm (f s) (Finset.mem_coe.2 (Finset.mem_image.2 ⟨s, Finset.mem_powerset.2 hs, rfl⟩))

/-- Halbeisen 11.2. The family of all infinite subsets of `ω` is a happy family. -/
theorem isHappyFamily_infSubsets_univ : IsHappyFamily (infSubsets (Set.univ : Set ℕ)) := by
  refine ⟨?_, ?_⟩
  · -- Freeness: the positive sets of the cofinite filter are exactly the infinite sets.
    have hinf : ∀ x ∈ (Filter.cofinite : Filter ℕ), x.Infinite := by
      intro x hx hfin
      have hu : (x ∪ xᶜ).Finite := hfin.union (Filter.mem_cofinite.1 hx)
      rw [Set.union_compl_self] at hu
      exact Set.infinite_univ hu
    refine ⟨Filter.cofinite, ⟨hinf, le_rfl⟩, ?_⟩
    ext x
    have key : xᶜ ∈ (Filter.cofinite : Filter ℕ) ↔ x.Finite := by
      rw [Filter.mem_cofinite, compl_compl]
    show x ∈ infSubsets (Set.univ : Set ℕ) ↔ xᶜ ∉ (Filter.cofinite : Filter ℕ)
    rw [mem_infSubsets_nat, key]
    constructor
    · rintro ⟨-, hx⟩ hfin
      exact hx hfin
    · intro hx
      exact ⟨Set.subset_univ x, hx⟩
  · -- Happiness: build a strictly increasing sequence choosing one number above the last at each stage.
    intro f hf hfil
    have hstep : ∀ n, ∃ m, n < m ∧ ∀ s : Finset ℕ, s ⊆ Finset.range (n + 1) → m ∈ f s :=
      fun n => exists_step_mem f hfil n
    choose g hg using hstep
    obtain ⟨n0, hn0⟩ := (hf ∅).nonempty
    obtain ⟨seq, hseq0, hseqsucc⟩ : ∃ seq : ℕ → ℕ, seq 0 = n0 ∧ ∀ k, seq (k + 1) = g (seq k) :=
      ⟨fun k => Nat.rec n0 (fun _ a => g a) k, rfl, fun k => rfl⟩
    have hlt : ∀ k, seq k < seq (k + 1) := fun k => by
      rw [hseqsucc]
      exact (hg (seq k)).1
    have hmono : StrictMono seq := strictMono_nat_of_lt_succ hlt
    have hsucc_mem : ∀ k (s : Finset ℕ), s ⊆ Finset.range (seq k + 1) → seq (k + 1) ∈ f s := by
      intro k s hs
      rw [hseqsucc]
      exact (hg (seq k)).2 s hs
    refine ⟨Set.range seq, (mem_infSubsets_nat _ _).2
      ⟨Set.subset_univ _, Set.infinite_range_of_injective hmono.injective⟩, ?_, ?_⟩
    · rintro _ ⟨k, rfl⟩
      cases k with
      | zero => rw [hseq0]; exact hn0
      | succ k => exact hsucc_mem k ∅ (Finset.empty_subset _)
    · rintro s ⟨k, hk⟩ y ⟨⟨j, rfl⟩, hyj⟩
      have hbar : bar s < seq j := by
        rw [Set.mem_Iio, not_lt] at hyj
        omega
      have hkj : k < j := hmono.lt_iff_lt.1 (by rw [hk]; exact hbar)
      obtain ⟨i, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
      have hki : seq k ≤ seq i := hmono.monotone (by omega)
      apply hsucc_mem i s
      intro a ha
      have hab : a ≤ bar s := Finset.le_sup (f := id) ha
      rw [Finset.mem_range]
      omega

end Halbeisen

end I11_2

section I11_3

/-!
## Halbeisen 11.3: the mad filter of a mad family is a free filter but not an ultrafilter

The item takes a mad family `A` and considers its mad filter `F_A` from the glossary, whose members are
the sets `x` for which the complement of the union of some finite subfamily of `A` is almost contained in `x`. It makes two claims: that `F_A` is a free filter,
and that it is not an ultrafilter. The mad family is the glossary's `IsMADFamily A`, which already contains
the book's requirement that `A` lies in `[ω]^ω` and is infinite. The free filter is `IsFreeFilter`, which
contains the book's requirement that the filter lies in `[ω]^ω`. Not being an ultrafilter is stated as: no
`Ultrafilter ℕ` has `F_A` as its filter. The two claims are separate theorems.

The mad hypothesis is restored wherever the book uses it, as the glossary entry for the mad filter requires.
No degenerate-case hypothesis is needed and no hypothesis is added.

The item has no deferred parts.
-/

namespace Halbeisen

open Set

/-- Helper for 11.3: a member `a` of an almost disjoint family that is not one of the finitely many
members `s` meets their union in a finite set. -/
private theorem inter_sUnion_finite_of_almostDisjoint {A : Set (Set ℕ)} (hA : IsAlmostDisjointFamily A)
    {s : Finset (Set ℕ)} (hs : (↑s : Set (Set ℕ)) ⊆ A) {a : Set ℕ} (ha : a ∈ A) (has : a ∉ s) :
    (a ∩ ⋃₀ (↑s : Set (Set ℕ))).Finite := by
  have hT : ((fun b => a ∩ b) '' (↑s : Set (Set ℕ))).Finite :=
    (Finset.finite_toSet s).image _
  refine (Set.Finite.sUnion hT ?_).subset ?_
  · rintro _ ⟨b, hb, rfl⟩
    have hbA : b ∈ A := hs hb
    have hne : a ≠ b := fun h => has (h ▸ hb)
    exact hA.2 a ha b hbA hne
  · rintro n ⟨hna, hn⟩
    obtain ⟨b, hb, hnb⟩ := Set.mem_sUnion.1 hn
    exact ⟨a ∩ b, ⟨b, hb, rfl⟩, ⟨hna, hnb⟩⟩

/-- Helper for 11.3: the members of an almost disjoint family of infinite sets are infinite. -/
private theorem infinite_of_mem_almostDisjoint {A : Set (Set ℕ)} (hA : IsAlmostDisjointFamily A)
    {a : Set ℕ} (ha : a ∈ A) : a.Infinite :=
  (hA.1 ha).2.1

/-- Halbeisen 11.3. If `A` is a mad family, then the mad filter `F_A` of `A` is a free filter. -/
theorem madFilter_isFreeFilter {A : Set (Set ℕ)} (hA : IsMADFamily A) :
    IsFreeFilter (madFilter A) := by
  refine ⟨?_, ?_⟩
  · intro x hx
    rw [mem_madFilter_iff] at hx
    obtain ⟨s, hs, hfin⟩ := hx
    by_contra hxfin
    rw [Set.not_infinite] at hxfin
    obtain ⟨a, ha, has⟩ := hA.1.exists_notMem_finset s
    have hinter := inter_sUnion_finite_of_almostDisjoint hA.2.1 hs ha has
    have hcompl : ((⋃₀ (↑s : Set (Set ℕ)))ᶜ).Finite := by
      refine (hfin.union hxfin).subset (fun n hn => ?_)
      by_cases h : n ∈ x
      · exact Or.inr h
      · exact Or.inl ⟨hn, h⟩
    refine infinite_of_mem_almostDisjoint hA.2.1 ha ?_
    refine (hcompl.union hinter).subset (fun n hn => ?_)
    by_cases h : n ∈ ⋃₀ (↑s : Set (Set ℕ))
    · exact Or.inr ⟨hn, h⟩
    · exact Or.inl h
  · intro x hx
    rw [Filter.mem_cofinite] at hx
    rw [mem_madFilter_iff]
    refine ⟨∅, by simp, ?_⟩
    simpa [← Set.compl_eq_univ_sdiff] using hx

/-- Helper for 11.3: a set `y` such that, for every member `x m` of an enumerated almost disjoint
family, `x m \ y` is infinite, is not in the mad filter. -/
private theorem not_mem_madFilter_of_enum {A : Set (Set ℕ)} (hA : IsMADFamily A) {x : ℕ → Set ℕ}
    (hxA : ∀ m, x m ∈ A) (hxinj : Function.Injective x) {y : Set ℕ}
    (hy : ∀ m, (x m \ y).Infinite) : y ∉ madFilter A := by
  intro hmem
  rw [mem_madFilter_iff] at hmem
  obtain ⟨s, hs, hfin⟩ := hmem
  have hpre : (x ⁻¹' (↑s : Set (Set ℕ))).Finite :=
    Set.Finite.preimage hxinj.injOn (Finset.finite_toSet s)
  obtain ⟨m, -, hm⟩ := Set.infinite_univ.exists_notMem_finite hpre
  have hxs : x m ∉ s := hm
  have hinter := inter_sUnion_finite_of_almostDisjoint hA.2.1 hs (hxA m) hxs
  exact hy m ((hfin.union hinter).subset (fun n hn => by
    by_cases h : n ∈ ⋃₀ (↑s : Set (Set ℕ))
    · exact Or.inr ⟨hn.1, h⟩
    · exact Or.inl ⟨h, hn.2⟩))

/-- Helper for 11.3: an enumerated almost disjoint family of infinite sets admits a set `z` that splits
each of its members into two infinite pieces. The pieces are taken from disjoint infinite subsets
`y m ⊆ x m`, each split by the parity of its increasing enumeration. -/
private theorem exists_split_of_enum (x : ℕ → Set ℕ) (hinf : ∀ m, (x m).Infinite)
    (hd : ∀ m n, m ≠ n → AlmostDisjoint (x m) (x n)) :
    ∃ z : Set ℕ, ∀ m, (x m ∩ z).Infinite ∧ (x m \ z).Infinite := by
  obtain ⟨y, hy⟩ : ∃ y : ℕ → Set ℕ, ∀ m, y m = x m \ ⋃ i ∈ Set.Iio m, x i := ⟨_, fun m => rfl⟩
  have hyinf : ∀ m, (y m).Infinite := by
    intro m
    have hfin : (x m ∩ ⋃ i ∈ Set.Iio m, x i).Finite := by
      refine (Set.Finite.biUnion (t := fun i => x m ∩ x i) (Set.finite_Iio m)
        (fun i hi => hd m i (Set.mem_Iio.1 hi).ne')).subset ?_
      intro n hn
      obtain ⟨hxm, hS⟩ := hn
      obtain ⟨i, hi, hni⟩ := Set.mem_iUnion₂.1 hS
      exact Set.mem_iUnion₂.2 ⟨i, hi, ⟨hxm, hni⟩⟩
    rw [hy m]
    intro hfin'
    refine hinf m ((hfin'.union hfin).subset (fun n hn => ?_))
    by_cases h : n ∈ ⋃ i ∈ Set.Iio m, x i
    · exact Or.inr ⟨hn, h⟩
    · exact Or.inl ⟨hn, h⟩
  have hdisj : ∀ m n e, m ≠ n → e ∈ y m → e ∈ y n → False := by
    intro m n e hmn hem hen
    rw [hy m] at hem
    rw [hy n] at hen
    rcases lt_or_gt_of_ne hmn with h | h
    · exact hen.2 (Set.mem_iUnion₂.2 ⟨m, Set.mem_Iio.2 h, hem.1⟩)
    · exact hem.2 (Set.mem_iUnion₂.2 ⟨n, Set.mem_Iio.2 h, hen.1⟩)
  have hrange : ∀ m, Set.range (incEnum (y m)) = y m := fun m => range_incEnum (hyinf m)
  have hmem : ∀ m k, incEnum (y m) k ∈ y m := by
    intro m k
    have h := Set.mem_range_self (f := incEnum (y m)) k
    rwa [hrange m] at h
  have hmono : ∀ m, StrictMono (incEnum (y m)) := fun m => strictMono_incEnum (hyinf m)
  have hsub : ∀ m, y m ⊆ x m := fun m e he => by
    rw [hy m] at he
    exact he.1
  refine ⟨{n | ∃ m k, Even k ∧ incEnum (y m) k = n}, fun m => ⟨?_, ?_⟩⟩
  · refine Set.Infinite.mono ?_
      (Set.infinite_range_of_injective (f := fun k => incEnum (y m) (2 * k)) ?_)
    · rintro _ ⟨k, rfl⟩
      refine ⟨?_, ⟨m, 2 * k, even_two_mul k, rfl⟩⟩
      exact hsub m (hmem m (2 * k))
    · intro a b hab
      have h := (hmono m).injective hab
      omega
  · refine Set.Infinite.mono ?_
      (Set.infinite_range_of_injective (f := fun k => incEnum (y m) (2 * k + 1)) ?_)
    · rintro _ ⟨k, rfl⟩
      refine ⟨?_, ?_⟩
      · exact hsub m (hmem m (2 * k + 1))
      · rintro ⟨m', k', hk', heq⟩
        have heq' : incEnum (y m') k' = incEnum (y m) (2 * k + 1) := heq
        by_cases hmm : m' = m
        · subst hmm
          have h := (hmono _).injective heq'
          obtain ⟨r, hr⟩ := hk'
          omega
        · refine hdisj m m' _ (Ne.symm hmm) (hmem m (2 * k + 1)) ?_
          rw [← heq']
          exact hmem m' k'
    · intro a b hab
      have h := (hmono m).injective hab
      omega

/-- Halbeisen 11.3. If `A` is a mad family, then the mad filter `F_A` of `A` is not an ultrafilter, that is,
no ultrafilter on `ω` has `F_A` as its filter. -/
theorem madFilter_not_ultrafilter {A : Set (Set ℕ)} (hA : IsMADFamily A) :
    ¬ ∃ U : Ultrafilter ℕ, (U : Filter ℕ) = madFilter A := by
  rintro ⟨U, hU⟩
  let e : ℕ ↪ A := Set.Infinite.natEmbedding A hA.1
  have hxA : ∀ m, ((e m : A) : Set ℕ) ∈ A := fun m => (e m).2
  have hxinj : Function.Injective (fun m => ((e m : A) : Set ℕ)) :=
    fun m n h => e.injective (Subtype.ext h)
  have hxinf : ∀ m, (((e m : A) : Set ℕ)).Infinite := fun m =>
    infinite_of_mem_almostDisjoint hA.2.1 (hxA m)
  have hdisj : ∀ m n, m ≠ n →
      AlmostDisjoint ((e m : A) : Set ℕ) ((e n : A) : Set ℕ) := fun m n hmn =>
    hA.2.1.2 _ (hxA m) _ (hxA n) (fun h => hmn (hxinj h))
  obtain ⟨z, hz⟩ := exists_split_of_enum (fun m => ((e m : A) : Set ℕ)) hxinf hdisj
  have h1 := not_mem_madFilter_of_enum hA hxA hxinj (y := z) (fun m => (hz m).2)
  have h2 := not_mem_madFilter_of_enum hA hxA hxinj (y := zᶜ)
    (fun m => by rw [Set.sdiff_compl]; exact (hz m).1)
  rcases U.mem_or_compl_mem z with h | h
  · have h' : z ∈ (U : Filter ℕ) := h
    rw [hU] at h'
    exact h1 h'
  · have h' : zᶜ ∈ (U : Filter ℕ) := h
    rw [hU] at h'
    exact h2 h'

end Halbeisen

end I11_3

section I11_4

/-!
## Halbeisen 11.4: the positive sets of a mad filter form a happy family

Item 11.4 says that for a mad family `A` of infinite subsets of `ω`, the family `F⁺_A` of positive sets of the mad
filter `F_A` is a happy family. The Lean statement uses the glossary predicate `IsHappyFamily` applied to
`positiveSets (madFilter A)`. The mad hypothesis is `IsMADFamily A` from Chapter 9, which includes the requirement
that the members of `A` are infinite, so the book's standing condition `A ⊆ [ω]^ω` is part of it.

The proof follows the book's construction, with two simplifications. A set `x` is positive exactly when it meets
infinitely many complements of finite unions of members of `A` in infinite sets, so it suffices to build a
diagonalising sequence that meets infinitely many distinct members of `A` in infinite sets. Given a diagonalising
sequence for the decreasing family of finite intersections `g p`, one builds, in countably many stages, distinct
members `y^i` of `A` and sequences `x^i` that diagonalise the `g` restricted to the complements of the earlier
`y`'s and meet `y^i` infinitely; the final set takes its `k`-th element from `x^i ∩ y^i` above the previous element,
where `i` is the first coordinate of `k` under the Cantor pairing. Every step is checked in Lean, and the book's
Fact 11.2 is not used: the diagonalising sequences are built directly by taking, at each stage, the next element
of an infinite set above the previous one.
-/

namespace Halbeisen

open Set

open scoped Classical

/-! ### Helper lemmas about the positive sets of the mad filter -/

/-- A set is positive for `F_A` exactly when its intersection with the complement of each finite union of
members of `A` is infinite. -/
private lemma mem_positive_madFilter_iff (A : Set (Set ℕ)) (x : Set ℕ) :
    x ∈ positiveSets (madFilter A) ↔
      ∀ s : Finset (Set ℕ), (↑s : Set (Set ℕ)) ⊆ A → (x ∩ (⋃₀ (↑s : Set (Set ℕ)))ᶜ).Infinite := by
  have hdiff : ∀ U : Set ℕ, Uᶜ \ xᶜ = x ∩ Uᶜ := fun U => by rw [Set.sdiff_compl, Set.inter_comm]
  constructor
  · intro h s hs hfin
    apply h
    rw [mem_madFilter_iff]
    exact ⟨s, hs, by rw [hdiff]; exact hfin⟩
  · intro h hm
    rw [mem_madFilter_iff] at hm
    obtain ⟨s, hs, hfin⟩ := hm
    rw [hdiff] at hfin
    exact h s hs hfin

/-- A positive set is infinite (take `s = ∅`). -/
private lemma infinite_of_mem_positive {A : Set (Set ℕ)} {x : Set ℕ}
    (hx : x ∈ positiveSets (madFilter A)) : x.Infinite := by
  have h := (mem_positive_madFilter_iff A x).1 hx ∅ (by simp)
  simpa using h

/-- Removing the finitely many members of `A` in a finite family keeps a positive set positive. -/
private lemma diff_sUnion_mem_positive {A : Set (Set ℕ)} {x : Set ℕ}
    (hx : x ∈ positiveSets (madFilter A)) (S : Finset (Set ℕ)) (hS : (↑S : Set (Set ℕ)) ⊆ A) :
    x \ ⋃₀ (↑S : Set (Set ℕ)) ∈ positiveSets (madFilter A) := by
  rw [mem_positive_madFilter_iff] at hx ⊢
  intro t ht
  have hu : (↑(S ∪ t) : Set (Set ℕ)) ⊆ A := by
    rw [Finset.coe_union]
    exact Set.union_subset hS ht
  refine Set.Infinite.mono ?_ (hx (S ∪ t) hu)
  intro z hz
  rw [Finset.coe_union, Set.sUnion_union] at hz
  exact ⟨⟨hz.1, fun h => hz.2 (Or.inl h)⟩, fun h => hz.2 (Or.inr h)⟩

/-- If `Y` is almost disjoint from each member of a finite family, then `Y` meets its union in a finite set. -/
private lemma finite_inter_sUnion (Y : Set ℕ) :
    ∀ s : Finset (Set ℕ), (∀ t ∈ s, (Y ∩ t).Finite) → (Y ∩ ⋃₀ (↑s : Set (Set ℕ))).Finite := by
  intro s
  induction s using Finset.induction_on with
  | empty => intro _; simp
  | @insert a s ha ih =>
    intro h
    rw [Finset.coe_insert, Set.sUnion_insert, Set.inter_union_distrib_left]
    exact (h a (Finset.mem_insert_self a s)).union (ih fun t ht => h t (Finset.mem_insert_of_mem ht))

/-- A mad family meets every infinite set in an infinite set for some member. -/
private lemma exists_inter_infinite_of_mad {A : Set (Set ℕ)} (hA : IsMADFamily A) {X : Set ℕ}
    (hX : X.Infinite) : ∃ y ∈ A, (X ∩ y).Infinite := by
  by_contra hcon
  have hfin : ∀ y ∈ A, (X ∩ y).Finite := fun y hy => by
    by_contra h
    exact hcon ⟨y, hy, h⟩
  have hXA : X ∉ A := fun hm => hX (by simpa [Set.inter_self] using hfin X hm)
  have hAD : IsAlmostDisjointFamily (insert X A) := by
    refine ⟨?_, ?_⟩
    · intro z hz
      rcases hz with rfl | hz
      · exact ⟨Set.subset_univ _, hX, Set.to_countable _⟩
      · exact hA.2.1.1 hz
    · intro x hx y hy hne
      rcases hx with rfl | hx <;> rcases hy with rfl | hy
      · exact absurd rfl hne
      · exact hfin y hy
      · show (x ∩ y).Finite
        rw [Set.inter_comm]
        exact hfin x hx
      · exact hA.2.1.2 x hx y hy hne
  have hmax := hA.2.2 (insert X A) hAD (Set.subset_insert X A)
  exact hXA (hmax ▸ Set.mem_insert X A)

/-- The complement of a finite union of members of a mad family is infinite. -/
private lemma compl_sUnion_infinite {A : Set (Set ℕ)} (hA : IsMADFamily A) (s : Finset (Set ℕ))
    (hs : (↑s : Set (Set ℕ)) ⊆ A) : (⋃₀ (↑s : Set (Set ℕ)))ᶜ.Infinite := by
  obtain ⟨b, hb, hbs⟩ := hA.1.exists_notMem_finset s
  have hbinf : b.Infinite := (hA.2.1.1 hb).2.1
  have hfin : (b ∩ ⋃₀ (↑s : Set (Set ℕ))).Finite :=
    finite_inter_sUnion b s fun t ht => hA.2.1.2 b hb t (hs ht) (fun h => hbs (h ▸ ht))
  refine Set.Infinite.mono ?_ (hbinf.sdiff hfin)
  rintro z ⟨hzb, hzn⟩ hz
  exact hzn ⟨hzb, hz⟩

/-! ### Threads through decreasing families of infinite sets -/

/-- `n` is a thread through `h`: it starts in `h 0` and each term is a member of `h` at the previous term,
strictly larger than it. -/
private def IsThreadOf (h : ℕ → Set ℕ) (n : ℕ → ℕ) : Prop :=
  n 0 ∈ h 0 ∧ ∀ j, n j < n (j + 1) ∧ n (j + 1) ∈ h (n j)

/-- Every family of infinite sets has a thread. -/
private lemma exists_threadOf (h : ℕ → Set ℕ) (hinf : ∀ p, (h p).Infinite) :
    ∃ n : ℕ → ℕ, IsThreadOf h n := by
  have hnxt : ∀ p, ∃ b, b ∈ h p ∧ p < b := fun p => by
    obtain ⟨b, hb, hbp⟩ := (hinf p).exists_notMem_finset (Finset.range (p + 1))
    refine ⟨b, hb, ?_⟩
    by_contra hlt
    exact hbp (Finset.mem_range.2 (by omega))
  choose nxt hnxt using hnxt
  obtain ⟨z0, hz0⟩ := (hinf 0).nonempty
  refine ⟨fun j => nxt^[j] z0, hz0, fun j => ?_⟩
  have hsucc : nxt^[j + 1] z0 = nxt (nxt^[j] z0) := Function.iterate_succ_apply' nxt j z0
  show nxt^[j] z0 < nxt^[j + 1] z0 ∧ nxt^[j + 1] z0 ∈ h (nxt^[j] z0)
  rw [hsucc]
  exact ⟨(hnxt _).2, (hnxt _).1⟩

/-- Along a thread through an antitone family, every later term lies in the family at an earlier term. -/
private lemma threadOf_tail {h : ℕ → Set ℕ} {n : ℕ → ℕ} (hn : IsThreadOf h n)
    (hanti : ∀ p q, p ≤ q → h q ⊆ h p) (hmono : StrictMono n) (j : ℕ) {z : ℕ}
    (hz : z ∈ Set.range n) (hzj : n j < z) : z ∈ h (n j) := by
  obtain ⟨l, rfl⟩ := hz
  have hjl : j < l := hmono.lt_iff_lt.1 hzj
  obtain ⟨m, rfl⟩ : ∃ m, l = m + 1 := ⟨l - 1, by omega⟩
  exact hanti (n j) (n m) (hmono.monotone (by omega)) ((hn.2 m).2)

/-! ### One stage of the construction -/

/-- For a finite family `S` of members of `A`, there is a further member `y` of `A` not in `S`, and a thread
through the family `g p ∖ ⋃S`, such that the thread meets `y` in an infinite set. -/
private lemma exists_step (A : Set (Set ℕ)) (hA : IsMADFamily A) (g : ℕ → Set ℕ)
    (hgE : ∀ p, g p ∈ positiveSets (madFilter A)) (S : Finset (Set ℕ)) :
    ∃ y : Set ℕ, ∃ N : ℕ → ℕ, (↑S : Set (Set ℕ)) ⊆ A →
      (y ∈ A ∧ y ∉ S ∧ IsThreadOf (fun p => g p \ ⋃₀ (↑S : Set (Set ℕ))) N ∧
        (Set.range N ∩ y).Infinite) := by
  by_cases hS : (↑S : Set (Set ℕ)) ⊆ A
  · have hgS : ∀ p, g p \ ⋃₀ (↑S : Set (Set ℕ)) ∈ positiveSets (madFilter A) :=
      fun p => diff_sUnion_mem_positive (hgE p) S hS
    have hinf : ∀ p, (g p \ ⋃₀ (↑S : Set (Set ℕ))).Infinite :=
      fun p => infinite_of_mem_positive (hgS p)
    obtain ⟨N, hN⟩ := exists_threadOf (fun p => g p \ ⋃₀ (↑S : Set (Set ℕ))) hinf
    have hmono : StrictMono N := strictMono_nat_of_lt_succ fun j => (hN.2 j).1
    obtain ⟨y, hyA, hy⟩ := exists_inter_infinite_of_mad hA (Set.infinite_range_of_injective hmono.injective)
    have hnot : ∀ j, N j ∉ ⋃₀ (↑S : Set (Set ℕ)) := by
      intro j
      cases j with
      | zero => exact hN.1.2
      | succ j => exact ((hN.2 j).2).2
    have hyS : y ∉ S := by
      intro hyS
      apply hy
      have hempty : Set.range N ∩ y = ∅ := by
        ext z
        constructor
        · rintro ⟨⟨j, rfl⟩, hzy⟩
          exact absurd ⟨y, Finset.mem_coe.2 hyS, hzy⟩ (hnot j)
        · intro hz
          exact hz.elim
      rw [hempty]
      exact Set.finite_empty
    exact ⟨y, N, fun _ => ⟨hyA, hyS, hN, hy⟩⟩
  · exact ⟨∅, id, fun h => absurd h hS⟩

/-- The finite sets of members of `A` built by the construction: at each stage one more member is added. -/
private noncomputable def stepSets (Yf : Finset (Set ℕ) → Set ℕ) : ℕ → Finset (Set ℕ)
  | 0 => ∅
  | i + 1 => insert (Yf (stepSets Yf i)) (stepSets Yf i)

/-- The element-by-element choice of the next term of the final sequence. -/
private noncomputable def hitSeq (H : ℕ → ℕ → ℕ) (z0 : ℕ) : ℕ → ℕ
  | 0 => z0
  | k + 1 => H (Nat.unpair k).1 (hitSeq H z0 k)

/-- The construction of the positive diagonalising sequence, from a decreasing family `g` of positive sets. -/
private lemma exists_positive_diagonal (A : Set (Set ℕ)) (hA : IsMADFamily A) (g : ℕ → Set ℕ)
    (hgE : ∀ p, g p ∈ positiveSets (madFilter A)) (hanti : ∀ p q, p ≤ q → g q ⊆ g p) :
    ∃ n : ℕ → ℕ, StrictMono n ∧ n 0 ∈ g 0 ∧ (∀ k, n (k + 1) ∈ g (n k)) ∧
      Set.range n ∈ positiveSets (madFilter A) := by
  choose Yf Nf hYf using fun S => exists_step A hA g hgE S
  have hsub : ∀ i, (↑(stepSets Yf i) : Set (Set ℕ)) ⊆ A := by
    intro i
    induction i with
    | zero => simp [stepSets]
    | succ i ih =>
      show (↑(insert (Yf (stepSets Yf i)) (stepSets Yf i)) : Set (Set ℕ)) ⊆ A
      rw [Finset.coe_insert]
      exact Set.insert_subset_iff.2 ⟨(hYf _ (ih)).1, ih⟩
  have hmono : Monotone (stepSets Yf) :=
    monotone_nat_of_le_succ fun i => Finset.subset_insert _ _
  have hYA : ∀ i, Yf (stepSets Yf i) ∈ A := fun i => (hYf _ (hsub i)).1
  have hYnot : ∀ i, Yf (stepSets Yf i) ∉ stepSets Yf i := fun i => (hYf _ (hsub i)).2.1
  have hNth : ∀ i, IsThreadOf (fun p => g p \ ⋃₀ (↑(stepSets Yf i) : Set (Set ℕ))) (Nf (stepSets Yf i)) :=
    fun i => (hYf _ (hsub i)).2.2.1
  have hNY : ∀ i, (Set.range (Nf (stepSets Yf i)) ∩ Yf (stepSets Yf i)).Infinite :=
    fun i => (hYf _ (hsub i)).2.2.2
  have hkey : ∀ i j, i < j → Yf (stepSets Yf i) ≠ Yf (stepSets Yf j) := by
    intro i j hij heq
    have h1 : Yf (stepSets Yf i) ∈ stepSets Yf (i + 1) := Finset.mem_insert_self _ _
    have hmem : Yf (stepSets Yf i) ∈ stepSets Yf j := hmono (Nat.succ_le_of_lt hij) h1
    rw [heq] at hmem
    exact hYnot j hmem
  have hYinj : Function.Injective (fun i => Yf (stepSets Yf i)) := by
    intro i j hij
    by_contra hne
    rcases Nat.lt_or_gt_of_ne hne with h | h
    · exact hkey i j h hij
    · exact hkey j i h hij.symm
  -- the sets the next term may be taken from
  have hNmono : ∀ i, StrictMono (Nf (stepSets Yf i)) :=
    fun i => strictMono_nat_of_lt_succ fun j => ((hNth i).2 j).1
  have hinf : ∀ i p, ((Set.range (Nf (stepSets Yf i)) ∩ Yf (stepSets Yf i)) ∩
      (g p ∩ Set.Ioi p)).Infinite := by
    intro i p
    refine Set.Infinite.mono ?_ ((hNY i).sdiff (Set.finite_Iic (Nf (stepSets Yf i) p)))
    rintro z ⟨⟨hzR, hzY⟩, hzI⟩
    have hlt : Nf (stepSets Yf i) p < z := not_le.1 hzI
    have hpN : p ≤ Nf (stepSets Yf i) p := (hNmono i).id_le p
    have hzS : z ∈ g (Nf (stepSets Yf i) p) \ ⋃₀ (↑(stepSets Yf i) : Set (Set ℕ)) :=
      threadOf_tail (hNth i)
        (fun p q hpq => Set.sdiff_subset_sdiff_left (hanti p q hpq)) (hNmono i) p hzR hlt
    exact ⟨⟨hzR, hzY⟩, hanti p _ hpN hzS.1, lt_of_le_of_lt hpN hlt⟩
  choose H hH using fun i p => (hinf i p).nonempty
  obtain ⟨z0, hz0⟩ := (infinite_of_mem_positive (hgE 0)).nonempty
  have hstep : ∀ k, hitSeq H z0 (k + 1) = H (Nat.unpair k).1 (hitSeq H z0 k) := fun k => rfl
  have hmono : StrictMono (hitSeq H z0) :=
    strictMono_nat_of_lt_succ fun k => by
      rw [hstep]
      exact (hH _ _).2.2
  refine ⟨hitSeq H z0, hmono, hz0, fun k => ?_, ?_⟩
  · rw [hstep]
    exact (hH _ _).2.1
  · rw [mem_positive_madFilter_iff]
    intro s hs
    obtain ⟨i, hi⟩ : ∃ i, Yf (stepSets Yf i) ∉ (↑s : Set (Set ℕ)) := by
      by_contra hcon
      have hall : ∀ i, Yf (stepSets Yf i) ∈ (↑s : Set (Set ℕ)) := fun i =>
        by_contra fun h => hcon ⟨i, h⟩
      exact Set.infinite_range_of_injective hYinj (s.finite_toSet.subset (Set.range_subset_iff.2 hall))
    have hinj : Function.Injective (fun m => hitSeq H z0 (Nat.pair i m + 1)) := by
      intro m1 m2 h
      have h' := hmono.injective h
      exact (Nat.pair_eq_pair.1 (Nat.add_right_cancel h')).2
    have hY : (Set.range (hitSeq H z0) ∩ Yf (stepSets Yf i)).Infinite := by
      refine Set.Infinite.mono ?_ (Set.infinite_range_of_injective hinj)
      rintro _ ⟨m, rfl⟩
      refine ⟨⟨Nat.pair i m + 1, rfl⟩, ?_⟩
      show hitSeq H z0 (Nat.pair i m + 1) ∈ Yf (stepSets Yf i)
      rw [hstep]
      have := (hH (Nat.unpair (Nat.pair i m)).1 (hitSeq H z0 (Nat.pair i m))).1.2
      simpa only [Nat.unpair_pair] using this
    have hfin : (Yf (stepSets Yf i) ∩ ⋃₀ (↑s : Set (Set ℕ))).Finite :=
      finite_inter_sUnion _ s fun t ht =>
        hA.2.1.2 _ (hYA i) t (hs (Finset.mem_coe.2 ht)) (fun h => hi (by rw [h]; exact Finset.mem_coe.2 ht))
    refine Set.Infinite.mono ?_ (Set.Infinite.sdiff hY hfin)
    rintro z ⟨⟨hzR, hzY⟩, hzN⟩
    exact ⟨hzR, fun hzs => hzN ⟨hzY, hzs⟩⟩

/-- Halbeisen 11.4. If `A` is a mad family, then the positive sets of the mad filter of `A` form a happy family. -/
theorem positiveSets_madFilter_isHappyFamily {A : Set (Set ℕ)} (hA : IsMADFamily A) :
    IsHappyFamily (positiveSets (madFilter A)) := by
  refine ⟨⟨madFilter A, ?_, rfl⟩, ?_⟩
  · rw [isFreeFilter_iff]
    refine ⟨?_, fun s hs => (mem_madFilter_iff A s).2 ⟨∅, by simp, hs.subset fun z hz => hz.2⟩⟩
    · intro x hx
      obtain ⟨s, hs, hfin⟩ := (mem_madFilter_iff A x).1 hx
      intro hxfin
      exact compl_sUnion_infinite hA s hs (hfin.union hxfin |>.subset fun z hz => by
        by_cases hzx : z ∈ x
        · exact Or.inr hzx
        · exact Or.inl ⟨hz, hzx⟩)
  · intro f hfinf hfil
    -- the family `g p` of finite intersections of the `f t` with `t ⊆ {0, …, p}`
    let g : ℕ → Set ℕ := fun p => ⋂ t ∈ (Finset.range (p + 1)).powerset, f t
    have hgmem : ∀ p, g p ∈ positiveSets (madFilter A) := by
      intro p
      refine hfil (g p) ?_
      refine (Filter.biInter_mem (Finset.finite_toSet _)).2 ?_
      intro t _
      exact Filter.GenerateSets.basic (Set.mem_range_self t)
    have hanti : ∀ p q, p ≤ q → g q ⊆ g p := by
      intro p q hpq z hz
      have hsub : Finset.range (p + 1) ⊆ Finset.range (q + 1) := by
        intro x hx
        rw [Finset.mem_range] at hx ⊢
        omega
      simp only [g, Set.mem_iInter, Finset.mem_powerset] at hz ⊢
      intro t ht
      exact hz t (ht.trans hsub)
    have hbar : ∀ s : Finset ℕ, g (bar s) ⊆ f s := by
      intro s z hz
      simp only [g, Set.mem_iInter, Finset.mem_powerset] at hz
      apply hz s
      intro x hx
      rw [Finset.mem_range]
      have : x ≤ bar s := Finset.le_sup (f := id) hx
      omega
    have hg0 : g 0 ⊆ f ∅ := by
      have := hbar ∅
      rwa [bar_empty] at this
    obtain ⟨n, hmono, hz0, hstep, hE⟩ := exists_positive_diagonal A hA g hgmem hanti
    refine ⟨Set.range n, hE, ?_, ?_⟩
    · rintro _ ⟨k, rfl⟩
      cases k with
      | zero => exact hg0 hz0
      | succ k => exact hg0 (hanti 0 (n k) (Nat.zero_le _) (hstep k))
    · intro s hbs z hz
      obtain ⟨k, hk⟩ := hbs
      obtain ⟨l, hl⟩ := hz.1
      have hlt : bar s < z := by
        have := hz.2
        simp only [Set.mem_Iio, not_lt] at this
        omega
      have hkl : k < l := hmono.lt_iff_lt.1 (by rw [hk, hl]; exact hlt)
      obtain ⟨j, rfl⟩ : ∃ j, l = j + 1 := ⟨l - 1, by omega⟩
      have hkj : n k ≤ n j := hmono.monotone (by omega)
      have hzg : z ∈ g (bar s) := by
        rw [← hk, ← hl]
        exact hanti (n k) (n j) hkj (hstep j)
      exact hbar s hzg

end Halbeisen

end I11_4

section I11_5

/-!
## Halbeisen 11.5: a characterisation of happy families by decreasing sequences

For a free family `E`, the item says that happiness is equivalent to the following selection property: for every
decreasing sequence `y 0 ⊇ y 1 ⊇ ⋯` of members of `E`, some function `f : ℕ → ℕ` has range in `E`, satisfies
`f 0 ∈ y 0`, and satisfies `f (n + 1) ∈ y (f n)` for every `n`. The sequence is indexed by `ℕ`, so "countable"
means countably infinite here, and the function `f` is an element of `ℕ → ℕ`. The freeness of `E` is the
hypothesis `IsFreeFamily E`, as the book states. The glossary predicate `IsHappyFamily` already includes freeness,
so the equivalence is stated with the hypothesis made explicit. The Lean statement is a single equivalence.

No degenerate-case hypothesis is added, and no reading choice is needed. The proof follows the book: the forward
direction diagonalises the family indexed by finite sets through the sequence itself, and the backward direction
takes the intersections along a finite-set index as the decreasing sequence, after trimming each one to a tail so
that the selected function is strictly increasing.
-/

namespace Halbeisen

open Set

/-- Members of a free family are infinite. -/
private theorem i11_5_infinite_of_mem {E : Set (Set ℕ)} (hE : IsFreeFamily E) {z : Set ℕ} (hz : z ∈ E) :
    z.Infinite := by
  obtain ⟨F, hF, rfl⟩ := hE
  have hz' : zᶜ ∉ F := hz
  by_contra hfin
  rw [Set.not_infinite] at hfin
  apply hz'
  apply ((isFreeFilter_iff F).1 hF).2 zᶜ
  rw [compl_compl]
  exact hfin

/-- A superset of a member of a free family is a member. -/
private theorem i11_5_mem_of_superset {E : Set (Set ℕ)} (hE : IsFreeFamily E) {x z : Set ℕ}
    (hx : x ∈ E) (hxz : x ⊆ z) : z ∈ E := by
  obtain ⟨F, -, rfl⟩ := hE
  have hx' : xᶜ ∉ F := hx
  show zᶜ ∉ F
  intro h
  exact hx' (Filter.mem_of_superset h (compl_subset_compl.2 hxz))

/-- A member of a free family stays a member after intersecting with a set with finite complement. -/
private theorem i11_5_inter_mem {E : Set (Set ℕ)} (hE : IsFreeFamily E) {z C : Set ℕ}
    (hz : z ∈ E) (hC : Cᶜ.Finite) : z ∩ C ∈ E := by
  obtain ⟨F, hF, rfl⟩ := hE
  have hz' : zᶜ ∉ F := hz
  show (z ∩ C)ᶜ ∉ F
  intro h
  have hCF : C ∈ F := ((isFreeFilter_iff F).1 hF).2 C hC
  apply hz'
  refine Filter.mem_of_superset (Filter.inter_mem h hCF) ?_
  rintro w ⟨hw1, hw2⟩
  exact fun hwz => hw1 ⟨hwz, hw2⟩

/-- The singleton `{a}` has `bar` equal to `a`. -/
private theorem i11_5_bar_singleton (a : ℕ) : bar {a} = a := by
  simp [bar]

/-- A finite set whose `bar` is at most `i` lies in the powerset of `range (i + 1)`. -/
private theorem i11_5_mem_powerset_of_bar_le {s : Finset ℕ} {i : ℕ} (h : bar s ≤ i) :
    s ∈ (Finset.range (i + 1)).powerset := by
  refine Finset.mem_powerset.2 fun a ha => Finset.mem_range.2 ?_
  have h1 : a ≤ bar s := Finset.le_sup (f := id) ha
  omega

/-- Halbeisen 11.5. For a free family `E` of subsets of `ω`, `E` is happy exactly when every decreasing
`ℕ`-indexed sequence of members of `E` admits a function `f : ℕ → ℕ` whose range lies in `E`, with `f 0` in the
first set and `f (n + 1)` in the set indexed by `f n`. -/
theorem isHappyFamily_iff_decreasing_sequence_selection {E : Set (Set ℕ)} (hE : IsFreeFamily E) :
    IsHappyFamily E ↔
      ∀ y : ℕ → Set ℕ, (∀ i, y i ∈ E) → (∀ i, y (i + 1) ⊆ y i) →
        ∃ f : ℕ → ℕ, Set.range f ∈ E ∧ f 0 ∈ y 0 ∧ ∀ n, f (n + 1) ∈ y (f n) := by
  constructor
  · -- Happy implies the selection property: diagonalise the family indexed by finite sets through `y`.
    intro hH y hyE hdec
    unfold IsHappyFamily at hH
    have hanti : Antitone y := antitone_nat_of_succ_le hdec
    have hfinf : ∀ s : Finset ℕ, ((fun s : Finset ℕ => y (bar s)) s).Infinite :=
      fun s => i11_5_infinite_of_mem hE (hyE (bar s))
    have key : ∀ w, Filter.GenerateSets (Set.range (fun s : Finset ℕ => y (bar s))) w →
        ∃ m, y m ⊆ w := by
      intro w hw
      induction hw with
      | basic hmem =>
        obtain ⟨s, rfl⟩ := hmem
        exact ⟨bar s, subset_rfl⟩
      | univ => exact ⟨0, Set.subset_univ _⟩
      | superset _ hxy ih =>
        obtain ⟨m, hm⟩ := ih
        exact ⟨m, hm.trans hxy⟩
      | inter _ _ ih₁ ih₂ =>
        obtain ⟨m, hm⟩ := ih₁
        obtain ⟨k, hk⟩ := ih₂
        refine ⟨max m k, fun a ha => ⟨hm (hanti (le_max_left m k) ha), hk (hanti (le_max_right m k) ha)⟩⟩
    have hfil : ∀ z ∈ fil (Set.range (fun s : Finset ℕ => y (bar s))), z ∈ E := by
      intro z hz
      obtain ⟨m, hm⟩ := key z hz
      exact i11_5_mem_of_superset hE (hyE m) hm
    obtain ⟨x, hxE, hdiag⟩ := hH.2 (fun s : Finset ℕ => y (bar s)) hfinf hfil
    unfold Diagonalises at hdiag
    obtain ⟨hx0, hxs⟩ := hdiag
    have hx0' : x ⊆ y (bar ∅) := hx0
    rw [bar_empty] at hx0'
    have hxinf : x.Infinite := i11_5_infinite_of_mem hE hxE
    have hrange : Set.range (incEnum x) = x := range_incEnum hxinf
    have hmono : StrictMono (incEnum x) := strictMono_incEnum hxinf
    have hmem : ∀ k, incEnum x k ∈ x := by
      intro k
      have h := Set.mem_range_self (f := incEnum x) k
      rwa [hrange] at h
    refine ⟨incEnum x, ?_, hx0' (hmem 0), ?_⟩
    · rw [hrange]
      exact hxE
    · intro n
      have hbar : bar {incEnum x n} = incEnum x n := i11_5_bar_singleton _
      have hsub := hxs {incEnum x n} (by rw [hbar]; exact hmem n)
      have hnot : incEnum x (n + 1) ∈ x \ Set.Iio (bar {incEnum x n} + 1) := by
        refine ⟨hmem (n + 1), ?_⟩
        rw [hbar]
        intro hlt
        have h1 : incEnum x (n + 1) < incEnum x n + 1 := hlt
        have h2 : incEnum x n < incEnum x (n + 1) := hmono (Nat.lt_succ_self n)
        omega
      have h3 : incEnum x (n + 1) ∈ y (bar {incEnum x n}) := hsub hnot
      rwa [hbar] at h3
  · -- The selection property implies happiness: intersect the family along finite sets and trim.
    intro hB
    unfold IsHappyFamily
    refine ⟨hE, ?_⟩
    intro f hfinf hfil
    let T : ℕ → Finset (Finset ℕ) := fun i => (Finset.range (i + 1)).powerset
    let y0 : ℕ → Set ℕ := fun i => ⋂ s ∈ T i, f s
    let y : ℕ → Set ℕ := fun i => y0 i ∩ Set.Ioi i
    have hfmem : ∀ s, f s ∈ fil (Set.range f) := fun s =>
      Filter.GenerateSets.basic (Set.mem_range_self s)
    have hy0mem : ∀ i, y0 i ∈ fil (Set.range f) := fun i =>
      (Filter.biInter_finset_mem (T i)).2 fun s _ => hfmem s
    have hyE : ∀ i, y i ∈ E := by
      intro i
      refine i11_5_inter_mem hE (hfil _ (hy0mem i)) ?_
      rw [Set.compl_Ioi]
      exact Set.finite_Iic i
    have hTmono : ∀ i, T i ⊆ T (i + 1) := by
      intro i s hs
      exact Finset.mem_powerset.2 ((Finset.mem_powerset.1 hs).trans
        (Finset.range_subset_range.2 (by omega)))
    have hdec : ∀ i, y (i + 1) ⊆ y i := by
      intro i a ha
      refine ⟨Set.mem_iInter₂.2 fun s hs => Set.mem_iInter₂.1 ha.1 s (hTmono i hs), ?_⟩
      exact lt_trans (Nat.lt_succ_self i) ha.2
    have hanti : Antitone y := antitone_nat_of_succ_le hdec
    obtain ⟨g, hgE, hg0, hgs⟩ := hB y hyE hdec
    have hgmono : StrictMono g := strictMono_nat_of_lt_succ fun n => (hgs n).2
    have hyle : ∀ i, y i ⊆ f ∅ := by
      intro i a ha
      exact Set.mem_iInter₂.1 ha.1 ∅ (Finset.empty_mem_powerset _)
    have hchain : ∀ n j, g (n + 1 + j) ∈ y (g n) := by
      intro n j
      induction j with
      | zero => exact hgs n
      | succ j ih =>
        have hle : g n ≤ g (n + 1 + j) := hgmono.monotone (by omega)
        have hsub : y (g (n + 1 + j)) ⊆ y (g n) := hanti hle
        show g (n + 1 + j + 1) ∈ y (g n)
        exact hsub (hgs (n + 1 + j))
    refine ⟨Set.range g, hgE, ?_⟩
    unfold Diagonalises
    refine ⟨?_, ?_⟩
    · rintro _ ⟨k, rfl⟩
      rcases k with _ | n
      · exact hyle 0 hg0
      · exact hyle _ (hgs n)
    · intro s hs
      obtain ⟨n, hn⟩ := hs
      rintro z ⟨⟨k, rfl⟩, hz⟩
      have hz' : ¬ (g k < bar s + 1) := hz
      have hlt : g n < g k := by omega
      have hk : n < k := hgmono.lt_iff_lt.1 hlt
      obtain ⟨j, rfl⟩ : ∃ j, k = n + 1 + j := ⟨k - (n + 1), by omega⟩
      have hc := hchain n j
      rw [hn] at hc
      exact Set.mem_iInter₂.1 hc.1 s (i11_5_mem_powerset_of_bar_le le_rfl)

end Halbeisen

end I11_5

section I11_6

/-!
## Halbeisen 11.6: Ramsey, partition and happy ultrafilters

The item says that for a free ultrafilter on `ω` three conditions are equivalent: the ultrafilter is Ramsey;
every infinite partition of `ω` either has a piece in the ultrafilter or is met by some set of the ultrafilter
in at most one point of each piece; and the ultrafilter is a happy family. The three conditions are stated
together as a list of propositions with `List.TFAE`.

The statement uses the glossary notions: `IsFreeUltrafilter` and `IsRamseyUltrafilter` for the first condition,
`IsIndexedPartition` (a family of sets indexed by `ω` that covers `ω` with pairwise disjoint pieces) for the
partition, and `IsHappyFamily` applied to the family of members of the ultrafilter for the third. The book's
"at most one point" is `Set.Subsingleton` of the intersection, which is the same condition for a set of
naturals. The book's "unique" index is stated with `∃!`. The pieces of a partition are not required to be
nonempty, as the glossary records. The hypothesis that the ultrafilter is free is the book's standing
hypothesis for this item.

The proof runs the cycle Ramsey, then partition, then happy, then Ramsey. From a Ramsey ultrafilter, the
colouring "two points lie in a common piece" gives the partition property. From the partition property, a
decreasing sequence of members of the ultrafilter admits a selection: either its intersection is a member, or
the pieces cut out by the decreasing sequence, together with a subsingleton set, produce a set of the
ultrafilter enumerated with a gap growing at least as fast as a chosen function, and every such enumeration
selects. Selections give the diagonalisation that happiness asks for. Finally a happy family gives a Ramsey
ultrafilter by reading the colours of the pairs off a diagonal set.
-/

namespace Halbeisen

open Set

/-! ### Helpers on free ultrafilters -/

private lemma inf_of_mem {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {x : Set ℕ}
    (hx : x ∈ (U : Filter ℕ)) : x.Infinite :=
  ((isFreeFilter_iff _).1 hU).1 x hx

private lemma cofinite_mem {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {s : Set ℕ}
    (hs : sᶜ.Finite) : s ∈ (U : Filter ℕ) :=
  ((isFreeFilter_iff _).1 hU).2 s hs

private lemma finite_not_mem {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {s : Set ℕ}
    (hs : s.Finite) : s ∉ (U : Filter ℕ) :=
  fun h => inf_of_mem hU h hs

private lemma Ioi_mem {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) (m : ℕ) :
    Set.Ioi m ∈ (U : Filter ℕ) :=
  cofinite_mem hU (by rw [Set.compl_Ioi]; exact Set.finite_Iic m)

private lemma find_first {P : ℕ → Prop} (h : ∃ j, P j) : ∃ j, P j ∧ ∀ k < j, ¬ P k := by
  classical
  exact ⟨Nat.find h, Nat.find_spec h, fun k hk => Nat.find_min h hk⟩

/-! ### Pair colourings for the Ramsey property -/

open scoped Classical in
/-- The colouring of finite sets that is `0` when the set lies inside one piece of `u` and `1` otherwise. -/
private noncomputable def pairColour_I11_6 (u : ℕ → Set ℕ) (s : Finset ℕ) : Fin 2 :=
  if ∃ i, ∀ a ∈ s, a ∈ u i then 0 else 1

private lemma pairColour_eq_zero {u : ℕ → Set ℕ} {s : Finset ℕ} (h : ∃ i, ∀ a ∈ s, a ∈ u i) :
    pairColour_I11_6 u s = 0 := by
  simp [pairColour_I11_6, h]

private lemma exists_of_pairColour_eq_zero {u : ℕ → Set ℕ} {s : Finset ℕ}
    (h : pairColour_I11_6 u s = 0) : ∃ i, ∀ a ∈ s, a ∈ u i := by
  by_contra hex
  simp [pairColour_I11_6, hex] at h

/-! ### Ramsey implies partition -/

private lemma partition_of_ramsey {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U)
    (hR : IsRamseyUltrafilter U) :
    ∀ u : ℕ → Set ℕ, IsIndexedPartition u →
      ((∃! i, u i ∈ (U : Filter ℕ)) ∨ ∃ x ∈ (U : Filter ℕ), ∀ i, (x ∩ u i).Subsingleton) := by
  intro u hu
  obtain ⟨hcover, hdisj⟩ := hu
  have hcov : ∀ p, ∃ i, p ∈ u i := fun p => by
    have hp : p ∈ ⋃ n, u n := by rw [hcover]; trivial
    exact Set.mem_iUnion.1 hp
  have same : ∀ i j a, a ∈ u i → a ∈ u j → i = j := by
    intro i j a hi hj
    by_contra hne
    have hmem : a ∈ u i ∩ u j := ⟨hi, hj⟩
    rw [hdisj i j hne] at hmem
    simp at hmem
  have hpair : ∀ x : Set ℕ, ∀ m n, m ∈ x → n ∈ x → m ≠ n → ({m, n} : Finset ℕ) ∈ finSubsets x 2 := by
    intro x m n hm hn hmn
    refine ⟨fun a ha => ?_, Finset.card_pair hmn⟩
    have ha2 : a ∈ ({m, n} : Finset ℕ) := Finset.mem_coe.1 ha
    rcases Finset.mem_insert.1 ha2 with h | h
    · rw [h]; exact hm
    · rw [Finset.mem_singleton.1 h]; exact hn
  obtain ⟨x, hxU, hR2⟩ := hR.2 (pairColour_I11_6 u)
  unfold IsHomogeneous IsMonochromatic at hR2
  obtain ⟨c, hc⟩ := hR2
  by_cases hc0 : c = 0
  · left
    obtain ⟨m, hm⟩ := (inf_of_mem hU hxU).nonempty
    obtain ⟨i0, hi0⟩ := hcov m
    have hsub : x ⊆ u i0 := by
      intro n hn
      by_cases hnm : n = m
      · rw [hnm]; exact hi0
      · have h0 : pairColour_I11_6 u {m, n} = 0 :=
          (hc _ (hpair x m n hm hn (fun h => hnm h.symm))).trans hc0
        obtain ⟨i, hi⟩ := exists_of_pairColour_eq_zero h0
        have hmi : m ∈ u i := hi m (Finset.mem_insert_self m _)
        have hni : n ∈ u i := hi n (Finset.mem_insert_of_mem (Finset.mem_singleton_self n))
        have hii0 : i = i0 := same i i0 m hmi hi0
        rw [← hii0]; exact hni
    have hi0U : u i0 ∈ (U : Filter ℕ) := Filter.mem_of_superset hxU hsub
    refine ⟨i0, hi0U, fun j hj => ?_⟩
    obtain ⟨a, ha⟩ := (inf_of_mem hU (Filter.inter_mem hj hi0U)).nonempty
    exact same j i0 a ha.1 ha.2
  · right
    refine ⟨x, hxU, fun i => ?_⟩
    intro p hp q hq
    by_contra hpq
    have h0 : pairColour_I11_6 u {p, q} = 0 := by
      apply pairColour_eq_zero
      refine ⟨i, fun a ha => ?_⟩
      have ha2 : a ∈ ({p, q} : Finset ℕ) := ha
      rcases Finset.mem_insert.1 ha2 with h | h
      · rw [h]; exact hp.2
      · rw [Finset.mem_singleton.1 h]; exact hq.2
    have hq' := hc _ (hpair x p q hp.1 hq.1 hpq)
    exact hc0 (hq'.symm.trans h0)

/-! ### Happy implies Ramsey -/

private lemma ramsey_of_happy {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U)
    (hC : IsHappyFamily (U : Filter ℕ).sets) : IsRamseyUltrafilter U := by
  classical
  refine ⟨hU, fun π => ?_⟩
  have h01 : ∀ a : Fin 2, a = 0 ∨ a = 1 := by decide
  have hrow : ∀ m : ℕ, ∃ i : Fin 2, {k | m < k ∧ π {m, k} = i} ∈ (U : Filter ℕ) := by
    intro m
    have hsplit : Set.Ioi m = {k | m < k ∧ π {m, k} = 0} ∪ {k | m < k ∧ π {m, k} = 1} := by
      ext k
      simp only [Set.mem_Ioi, Set.mem_union, Set.mem_ofPred_eq]
      constructor
      · intro hk
        rcases h01 (π {m, k}) with h | h
        · exact Or.inl ⟨hk, h⟩
        · exact Or.inr ⟨hk, h⟩
      · rintro (h | h)
        · exact h.1
        · exact h.1
    have hmem := Ioi_mem hU m
    rw [hsplit] at hmem
    rcases Ultrafilter.union_mem_iff.1 hmem with h | h
    · exact ⟨0, h⟩
    · exact ⟨1, h⟩
  choose c hc using hrow
  obtain ⟨B, hB⟩ : ∃ B : ℕ → Set ℕ, ∀ m, B m = {k | m < k ∧ π {m, k} = c m} :=
    ⟨_, fun m => rfl⟩
  have hBU : ∀ m, B m ∈ (U : Filter ℕ) := fun m => by rw [hB]; exact hc m
  obtain ⟨F, hF⟩ : ∃ F : Finset ℕ → Set ℕ, ∀ s, F s = ⋂ m ∈ s, B m := ⟨_, fun s => rfl⟩
  have hFU : ∀ s, F s ∈ (U : Filter ℕ) := fun s => by
    rw [hF]
    exact (Filter.biInter_finset_mem s).2 (fun m _ => hBU m)
  have hFinf : ∀ s, (F s).Infinite := fun s => inf_of_mem hU (hFU s)
  have hsub : ∀ y ∈ fil (Set.range F), y ∈ (U : Filter ℕ).sets := by
    have key : ∀ y, Filter.GenerateSets (Set.range F) y → y ∈ (U : Filter ℕ) := by
      intro y hy
      induction hy with
      | basic h => obtain ⟨s, rfl⟩ := h; exact hFU s
      | univ => exact Filter.univ_mem
      | superset _ hst ih => exact Filter.mem_of_superset ih hst
      | inter _ _ ih1 ih2 => exact Filter.inter_mem ih1 ih2
    intro y hy
    exact key y hy
  obtain ⟨x, hxU, hD⟩ := hC.2 F hFinf hsub
  obtain ⟨-, hD2⟩ := hD
  have hkey : ∀ n ∈ x, ∀ k ∈ x, n < k → π {n, k} = c n := by
    intro n hn k hk hnk
    have hbar : bar {n} = n := by simp [bar]
    have hnb : bar {n} ∈ x := by rw [hbar]; exact hn
    have hsubF := hD2 {n} hnb ⟨hk, fun h => by rw [Set.mem_Iio, hbar] at h; omega⟩
    have hFn : F {n} = B n := by rw [hF]; simp
    rw [hFn, hB] at hsubF
    have hkB := hsubF
    rw [Set.mem_ofPred_eq] at hkB
    exact hkB.2
  have hcolour : ∃ i : Fin 2, {m | c m = i} ∈ (U : Filter ℕ) := by
    have huniv : ({m | c m = 0} ∪ {m | c m = 1} : Set ℕ) ∈ (U : Filter ℕ) := by
      have heq : ({m | c m = 0} ∪ {m | c m = 1} : Set ℕ) = Set.univ := by
        ext m
        simp only [Set.mem_union, Set.mem_ofPred_eq, Set.mem_univ, iff_true]
        exact h01 (c m)
      rw [heq]
      exact Filter.univ_mem
    rcases Ultrafilter.union_mem_iff.1 huniv with h | h
    · exact ⟨0, h⟩
    · exact ⟨1, h⟩
  obtain ⟨i, hi⟩ := hcolour
  refine ⟨x ∩ {m | c m = i}, Filter.inter_mem hxU hi, ?_⟩
  unfold IsHomogeneous IsMonochromatic
  refine ⟨i, fun z hz => ?_⟩
  obtain ⟨hzsub, hzcard⟩ := hz
  obtain ⟨a, b, hab, rfl⟩ := Finset.card_eq_two.1 hzcard
  have ha : a ∈ x ∩ {m | c m = i} :=
    hzsub (Finset.mem_coe.2 (Finset.mem_insert_self a {b}))
  have hb : b ∈ x ∩ {m | c m = i} :=
    hzsub (Finset.mem_coe.2 (Finset.mem_insert_of_mem (Finset.mem_singleton_self b)))
  have hca : c a = i := ha.2
  have hcb : c b = i := hb.2
  rcases lt_or_gt_of_ne hab with h | h
  · rw [hkey a ha.1 b hb.1 h, hca]
  · rw [Finset.pair_comm, hkey b hb.1 a ha.1 h, hcb]

/-! ### Partitions from decreasing sequences -/

/-- The pieces of the partition built from a decreasing sequence `y`: the first piece is the complement of
`y 0` together with the intersection of the sequence, and the piece `y m \ y (m + 1)` follows `y m`. -/
private def selPiece (y : ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => (y 0)ᶜ ∪ ⋂ n, y n
  | m + 1 => y m \ y (m + 1)

private lemma exists_selPiece_le (y : ℕ → Set ℕ) {p n : ℕ} (hpn : p ∉ y n) :
    ∃ i ≤ n, p ∈ selPiece y i := by
  classical
  obtain ⟨j, hjn, hj, hjmin⟩ : ∃ j, j ≤ n ∧ p ∉ y j ∧ ∀ k < j, p ∈ y k := by
    obtain ⟨j, hj, hmin⟩ := find_first (P := fun j => p ∉ y j) ⟨n, hpn⟩
    refine ⟨j, ?_, hj, fun k hk => not_not.1 (hmin k hk)⟩
    by_contra hlt
    exact (hmin n (by omega)) hpn
  cases j with
  | zero => exact ⟨0, Nat.zero_le _, Or.inl hj⟩
  | succ m =>
    exact ⟨m + 1, hjn, show p ∈ y m \ y (m + 1) from ⟨hjmin m (Nat.lt_succ_self m), hj⟩⟩

private lemma selPiece_isIndexedPartition {y : ℕ → Set ℕ} (hdec : Antitone y) :
    IsIndexedPartition (selPiece y) := by
  classical
  constructor
  · apply Set.eq_univ_of_forall
    intro p
    by_cases hY : ∃ n, p ∉ y n
    · obtain ⟨n, hn⟩ := hY
      obtain ⟨i, -, hi⟩ := exists_selPiece_le y hn
      exact Set.mem_iUnion.2 ⟨i, hi⟩
    · simp only [not_exists, not_not] at hY
      exact Set.mem_iUnion.2 ⟨0, show p ∈ (y 0)ᶜ ∪ ⋂ n, y n from Or.inr (Set.mem_iInter.2 hY)⟩
  · intro m n hmn
    ext p
    refine ⟨fun hp => ?_, fun hp => by simp at hp⟩
    obtain ⟨hm, hn⟩ := hp
    exfalso
    rcases m with _ | m <;> rcases n with _ | n
    · exact hmn rfl
    · change p ∈ (y 0)ᶜ ∪ ⋂ k, y k at hm
      change p ∈ y n \ y (n + 1) at hn
      rcases hm with hm | hm
      · exact hm (hdec (Nat.zero_le n) hn.1)
      · exact hn.2 (Set.mem_iInter.1 hm (n + 1))
    · change p ∈ y m \ y (m + 1) at hm
      change p ∈ (y 0)ᶜ ∪ ⋂ k, y k at hn
      rcases hn with hn | hn
      · exact hn (hdec (Nat.zero_le m) hm.1)
      · exact hm.2 (Set.mem_iInter.1 hn (m + 1))
    · change p ∈ y m \ y (m + 1) at hm
      change p ∈ y n \ y (n + 1) at hn
      rcases lt_or_gt_of_ne (show m ≠ n from fun h => hmn (by rw [h])) with h | h
      · exact hm.2 (hdec (show m + 1 ≤ n by omega) hn.1)
      · exact hn.2 (hdec (show n + 1 ≤ m by omega) hm.1)

/-! ### Selections from a partition property -/

private lemma selection_of_partition {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U)
    (hB : ∀ u : ℕ → Set ℕ, IsIndexedPartition u →
      ((∃! i, u i ∈ (U : Filter ℕ)) ∨ ∃ x ∈ (U : Filter ℕ), ∀ i, (x ∩ u i).Subsingleton))
    {y : ℕ → Set ℕ} (hyU : ∀ n, y n ∈ (U : Filter ℕ)) (hdec : Antitone y) :
    ∃ f : ℕ → ℕ, Set.range f ∈ (U : Filter ℕ) ∧ f 0 ∈ y 0 ∧ ∀ n, f (n + 1) ∈ y (f n) := by
  classical
  by_cases hY : (⋂ n, y n) ∈ (U : Filter ℕ)
  · have hinf : (⋂ n, y n).Infinite := inf_of_mem hU hY
    have hmem : ∀ k, incEnum (⋂ n, y n) k ∈ ⋂ n, y n := fun k => by
      have hk : incEnum (⋂ n, y n) k ∈ Set.range (incEnum (⋂ n, y n)) := ⟨k, rfl⟩
      rwa [range_incEnum hinf] at hk
    refine ⟨incEnum (⋂ n, y n), ?_, Set.mem_iInter.1 (hmem 0) 0, fun n =>
      Set.mem_iInter.1 (hmem (n + 1)) (incEnum (⋂ n, y n) n)⟩
    rw [range_incEnum hinf]
    exact hY
  · have hPart := selPiece_isIndexedPartition hdec
    rcases hB (selPiece y) hPart with ⟨i, hi, -⟩ | ⟨x, hxU, hx⟩
    · exfalso
      cases i with
      | zero =>
        apply hY
        have hi' : (y 0)ᶜ ∪ ⋂ n, y n ∈ (U : Filter ℕ) := hi
        have heq : (((y 0)ᶜ ∪ ⋂ n, y n) ∩ y 0) = ⋂ n, y n := by
          ext p
          constructor
          · rintro ⟨hp0 | hp0, hp1⟩
            · exact absurd hp1 hp0
            · exact hp0
          · intro hp
            exact ⟨Or.inr hp, Set.mem_iInter.1 hp 0⟩
        rw [← heq]
        exact Filter.inter_mem hi' (hyU 0)
      | succ m =>
        refine finite_not_mem hU Set.finite_empty ?_
        have hi' : y m \ y (m + 1) ∈ (U : Filter ℕ) := hi
        have hcon := Filter.inter_mem hi' (hyU (m + 1))
        rwa [Set.sdiff_inter_self] at hcon
    · have hfin : ∀ n, {p | p ∈ x ∧ p ∉ y n}.Finite := by
        intro n
        refine Set.Finite.subset ((Set.finite_Iic n).biUnion fun i _ => (hx i).finite) ?_
        intro p hp
        obtain ⟨i, hi, hpi⟩ := exists_selPiece_le y hp.2
        exact Set.mem_iUnion₂.2 ⟨i, hi, ⟨hp.1, hpi⟩⟩
      have hbd : ∀ n, ∃ b : ℕ, ∀ p, p ∈ x → p ∉ y n → p < b := by
        intro n
        obtain ⟨M, hM⟩ := (hfin n).bddAbove
        exact ⟨M + 1, fun p hpx hpn => Nat.lt_succ_of_le (hM ⟨hpx, hpn⟩)⟩
      choose b hb using hbd
      obtain ⟨g, hg⟩ : ∃ g : ℕ → ℕ, ∀ n, g n = ∑ k ∈ Finset.range (n + 1), (b k + 1) :=
        ⟨_, fun n => rfl⟩
      have hgsucc : ∀ n, g (n + 1) = g n + (b (n + 1) + 1) := by
        intro n
        rw [hg, hg, Finset.sum_range_succ]
      have hgb : ∀ n, b n < g n := by
        intro n
        have h1 : b n + 1 ≤ g n := by
          rw [hg]
          exact Finset.single_le_sum (f := fun k => b k + 1) (fun _ _ => Nat.zero_le _)
            (Finset.self_mem_range_succ n)
        omega
      have hgmono : StrictMono g := strictMono_nat_of_lt_succ (fun n => by rw [hgsucc]; omega)
      have hgn : ∀ n, n < g n := by
        intro n
        induction n with
        | zero => have := hgb 0; omega
        | succ n ih => rw [hgsucc]; have := hgb (n + 1); omega
      obtain ⟨G, hG0, hGs⟩ : ∃ G : ℕ → ℕ, G 0 = 0 ∧ ∀ k, G (k + 1) = g (G k) :=
        ⟨fun k => Nat.rec (motive := fun _ => ℕ) 0 (fun _ a => g a) k, rfl, fun k => rfl⟩
      have hGmono : StrictMono G := strictMono_nat_of_lt_succ (fun k => by rw [hGs]; exact hgn _)
      have hGid : ∀ k, k ≤ G k := fun k => hGmono.id_le k
      obtain ⟨J, hJ⟩ : ∃ J : ℕ → Set ℕ, ∀ k, J k = Set.Ico (G k) (G (k + 1)) := ⟨_, fun k => rfl⟩
      have hJmem : ∀ k p, p ∈ J k ↔ G k ≤ p ∧ p < G (k + 1) := fun k p => by
        rw [hJ, Set.mem_Ico]
      have hJcov : ∀ p, ∃ k, p ∈ J k := by
        intro p
        obtain ⟨j, hjp, hjmin⟩ := find_first (P := fun j => p < G j)
          ⟨p + 1, lt_of_lt_of_le (Nat.lt_succ_self p) (hGid (p + 1))⟩
        cases j with
        | zero =>
          rw [hG0] at hjp
          exact absurd hjp (Nat.not_lt_zero p)
        | succ k =>
          exact ⟨k, (hJmem k p).2 ⟨not_lt.1 (hjmin k (Nat.lt_succ_self k)), hjp⟩⟩
      have hJuniq : ∀ p a b, p ∈ J a → p ∈ J b → a = b := by
        intro p a b ha hb'
        by_contra hne
        rw [hJmem] at ha hb'
        rcases lt_or_gt_of_ne hne with h | h
        · have := hGmono.monotone (show a + 1 ≤ b by omega)
          omega
        · have := hGmono.monotone (show b + 1 ≤ a by omega)
          omega
      have hJdisj : ∀ m n, m ≠ n → J m ∩ J n = ∅ := by
        intro m n hmn
        ext p
        simp only [Set.mem_inter_iff, Set.mem_empty_iff_false, iff_false, not_and]
        intro hm hn
        rw [hJmem] at hm hn
        rcases lt_or_gt_of_ne hmn with h | h
        · have := hGmono.monotone (show m + 1 ≤ n by omega)
          omega
        · have := hGmono.monotone (show n + 1 ≤ m by omega)
          omega
      have hJP : IsIndexedPartition J :=
        ⟨Set.eq_univ_of_forall fun p => Set.mem_iUnion.2 (hJcov p), hJdisj⟩
      rcases hB J hJP with ⟨i, hi, -⟩ | ⟨z, hzU, hz⟩
      · exact absurd hi (finite_not_mem hU (by rw [hJ]; exact Set.finite_Ico _ _))
      · have hpar : ∃ r : ℕ, {p | ∀ a, p ∈ J a → a % 2 = r} ∈ (U : Filter ℕ) := by
          have huniv : ({p | ∀ a, p ∈ J a → a % 2 = 0} ∪ {p | ∀ a, p ∈ J a → a % 2 = 1} : Set ℕ)
              ∈ (U : Filter ℕ) := by
            have heq : ({p | ∀ a, p ∈ J a → a % 2 = 0} ∪ {p | ∀ a, p ∈ J a → a % 2 = 1} : Set ℕ)
                = Set.univ := by
              apply Set.eq_univ_of_forall
              intro p
              obtain ⟨a, ha⟩ := hJcov p
              by_cases h : a % 2 = 0
              · exact Or.inl (fun b hb => by rw [hJuniq p b a hb ha]; exact h)
              · exact Or.inr (fun b hb => by rw [hJuniq p b a hb ha]; omega)
            rw [heq]
            exact Filter.univ_mem
          rcases Ultrafilter.union_mem_iff.1 huniv with h | h
          · exact ⟨0, h⟩
          · exact ⟨1, h⟩
        obtain ⟨r, hr⟩ := hpar
        obtain ⟨S, hSdef⟩ : ∃ S : Set ℕ,
            S = z ∩ x ∩ y 0 ∩ {p | ∀ a, p ∈ J a → a % 2 = r} := ⟨_, rfl⟩
        have hSU : S ∈ (U : Filter ℕ) := by
          rw [hSdef]
          exact Filter.inter_mem (Filter.inter_mem (Filter.inter_mem hzU hxU) (hyU 0)) hr
        have hSmem : ∀ p ∈ S, p ∈ z ∧ p ∈ x ∧ p ∈ y 0 ∧ ∀ a, p ∈ J a → a % 2 = r := by
          intro p hp
          rw [hSdef] at hp
          exact ⟨hp.1.1.1, hp.1.1.2, hp.1.2, hp.2⟩
        have hSinf : S.Infinite := inf_of_mem hU hSU
        have gap : ∀ p ∈ S, ∀ q ∈ S, p < q → g p < q := by
          intro p hp q hq hpq
          obtain ⟨hpz, hpx, hpy, hpr⟩ := hSmem p hp
          obtain ⟨hqz, hqx, hqy, hqr⟩ := hSmem q hq
          obtain ⟨a, ha⟩ := hJcov p
          obtain ⟨b, hb⟩ := hJcov q
          have hab : a ≠ b := by
            rintro rfl
            have heq := hz a ⟨hpz, ha⟩ ⟨hqz, hb⟩
            exact absurd heq (ne_of_lt hpq)
          have hA : a % 2 = r := hpr a ha
          have hB' : b % 2 = r := hqr b hb
          rw [hJmem] at ha hb
          rcases lt_or_gt_of_ne hab with h | h
          · have h2 : a + 2 ≤ b := by omega
            have hGb : G (a + 2) ≤ G b := hGmono.monotone h2
            have hGa : G (a + 2) = g (G (a + 1)) := hGs (a + 1)
            have hgp : g p < g (G (a + 1)) := hgmono ha.2
            omega
          · have := hGmono.monotone (show b + 1 ≤ a by omega)
            omega
        have hxy : ∀ m p, p ∈ x → g m ≤ p → p ∈ y m := by
          intro m p hpx hgp
          by_contra hpn
          have h1 := hb m p hpx hpn
          have h2 := hgb m
          omega
        have hmemS : ∀ k, incEnum S k ∈ S := fun k => by
          have hk : incEnum S k ∈ Set.range (incEnum S) := ⟨k, rfl⟩
          rwa [range_incEnum hSinf] at hk
        refine ⟨incEnum S, ?_, (hSmem _ (hmemS 0)).2.2.1, fun n => ?_⟩
        · rw [range_incEnum hSinf]
          exact hSU
        · have hlt : incEnum S n < incEnum S (n + 1) := strictMono_incEnum hSinf (Nat.lt_succ_self n)
          have hgap := gap _ (hmemS n) _ (hmemS (n + 1)) hlt
          have hx' := (hSmem _ (hmemS (n + 1))).2.1
          exact hxy _ _ hx' (le_of_lt hgap)

/-! ### Happy families from partitions -/

private lemma happy_of_partition {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U)
    (hB : ∀ u : ℕ → Set ℕ, IsIndexedPartition u →
      ((∃! i, u i ∈ (U : Filter ℕ)) ∨ ∃ x ∈ (U : Filter ℕ), ∀ i, (x ∩ u i).Subsingleton)) :
    IsHappyFamily (U : Filter ℕ).sets := by
  classical
  refine ⟨⟨(U : Filter ℕ), hU, ?_⟩, ?_⟩
  · ext x
    show x ∈ (U : Filter ℕ) ↔ xᶜ ∉ (U : Filter ℕ)
    exact ⟨fun hx hc => Ultrafilter.compl_mem_iff_notMem.1 hc hx,
      fun hnc => by_contra fun hx => hnc (Ultrafilter.compl_mem_iff_notMem.2 hx)⟩
  · intro F _hFinf hsub
    have hFU : ∀ s, F s ∈ (U : Filter ℕ) := fun s =>
      hsub (F s) (Filter.GenerateSets.basic (Set.mem_range_self s))
    obtain ⟨Z, hZ⟩ : ∃ Z : ℕ → Set ℕ, ∀ m, Z m = ⋂ s ∈ (Finset.range (m + 1)).powerset, F s :=
      ⟨_, fun m => rfl⟩
    have hZU : ∀ m, Z m ∈ (U : Filter ℕ) := fun m => by
      rw [hZ]
      exact (Filter.biInter_finset_mem _).2 (fun s _ => hFU s)
    have hZF : ∀ m s, bar s ≤ m → Z m ⊆ F s := by
      intro m s hs p hp
      rw [hZ] at hp
      refine Set.mem_iInter₂.1 hp s (Finset.mem_powerset.2 ?_)
      intro a ha
      have h1 : a ≤ bar s := Finset.le_sup (f := id) ha
      exact Finset.mem_range.2 (by omega)
    have hZmono : ∀ m, Z (m + 1) ⊆ Z m := by
      intro m p hp
      rw [hZ] at hp ⊢
      refine Set.mem_iInter₂.2 fun s hs => Set.mem_iInter₂.1 hp s (Finset.mem_powerset.2 ?_)
      exact Finset.Subset.trans (Finset.mem_powerset.1 hs)
        (fun a ha => Finset.mem_range.2 (by have := Finset.mem_range.1 ha; omega))
    obtain ⟨y, hy⟩ : ∃ y : ℕ → Set ℕ, ∀ m, y m = Z m ∩ Set.Ioi m := ⟨_, fun m => rfl⟩
    have hyU : ∀ m, y m ∈ (U : Filter ℕ) := fun m => by
      rw [hy]
      exact Filter.inter_mem (hZU m) (Ioi_mem hU m)
    have hdec : Antitone y := antitone_nat_of_succ_le fun m => by
      rw [hy, hy]
      exact Set.inter_subset_inter (hZmono m) (Set.Ioi_subset_Ioi (Nat.le_succ m))
    obtain ⟨f, hfU, -, hfs⟩ := selection_of_partition hU hB hyU hdec
    have hfy : ∀ n, f n < f (n + 1) := fun n => by
      have hm := hfs n
      rw [hy] at hm
      exact hm.2
    have hfmono : StrictMono f := strictMono_nat_of_lt_succ hfy
    refine ⟨Set.range f ∩ F ∅, Filter.inter_mem hfU (hFU ∅), ?_⟩
    unfold Diagonalises
    refine ⟨Set.inter_subset_right, fun s hs p hp => ?_⟩
    obtain ⟨k, hk⟩ := hs.1
    obtain ⟨⟨⟨j, rfl⟩, -⟩, hpI⟩ := hp
    have hlt : bar s < f j := by
      have h2 := hpI
      rw [Set.mem_Iio, not_lt] at h2
      omega
    have hkj : k < j := hfmono.lt_iff_lt.1 (by rw [hk]; exact hlt)
    obtain ⟨i, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
    have hle : bar s ≤ f i := by
      have h3 := hfmono.monotone (show k ≤ i by omega)
      rw [hk] at h3
      exact h3
    have hmem := hfs i
    rw [hy] at hmem
    exact hZF (f i) s hle hmem.1

/-- Halbeisen 11.6. For a free ultrafilter `U` on `ω`, the following are equivalent: `U` is a Ramsey
ultrafilter; for every infinite indexed partition of `ω`, either exactly one piece lies in `U`, or some set in
`U` meets each piece in at most one point; and `U` is a happy family. -/
theorem ramsey_iff_partition_iff_happy (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    List.TFAE
      [ IsRamseyUltrafilter U,
        ∀ u : ℕ → Set ℕ, IsIndexedPartition u →
          ((∃! i, u i ∈ (U : Filter ℕ)) ∨ ∃ x ∈ (U : Filter ℕ), ∀ i, (x ∩ u i).Subsingleton),
        IsHappyFamily (U : Filter ℕ).sets ] := by
  tfae_have 1 → 2 := fun hR => partition_of_ramsey hU hR
  tfae_have 2 → 3 := fun hB => happy_of_partition hU hB
  tfae_have 3 → 1 := fun hC => ramsey_of_happy hU hC
  tfae_finish

end Halbeisen

end I11_6

section I11_7

/-!
## Halbeisen 11.7: Ramsey ultrafilters and homogeneous colourings

The item says that, for a free ultrafilter `U`, three conditions are equivalent: (a) every colouring of the
pairs of naturals with two colours has a homogeneous set in `U`; (b) for every arity `n` and every number of
colours `r > 0`, every colouring of the `n`-element sets with `r` colours has a homogeneous set in `U`; (c)
for every countable sequence of arities and colour numbers, all positive, and every sequence of colourings of
those arities with those numbers of colours, some set in `U` is almost homogeneous for every colouring of the
sequence.

The statement is split into two equivalences: `(a) ↔ (b)` and `(b) ↔ (c)`, which together give the
three-way equivalence. The conditions are written out in the statements, with the book's quantifiers.
Each colouring is a total function on `Finset ℕ`, and only its values on the book's domain matter. The
book's homogeneous sets are infinite. The glossary predicate `IsHomogeneous` has no size condition, so the
infiniteness of the homogeneous set in `U` is stated explicitly as a conjunct of the conclusion. The
almost homogeneous condition of the glossary already includes infiniteness.

Each sequence of positive numbers in (c) is indexed by all naturals, so repeated values cover the book's
possibly finite sets of values. The case `n = 0` in (b) is covered as written, since `[H]^0` is always
monochromatic. No hypothesis is added. The freeness of `U` is the standing hypothesis of the item.

The proof of `(a) → (b)` is by induction on the arity. For a colouring of `(n+1)`-sets and each least element
`a`, the induction hypothesis gives a set in `U` on which the colouring of the `n`-sets above `a` is
constant. A pair colouring records whether the larger element of a pair lies in the set attached to the
smaller one; a homogeneous set in `U` for it has that property throughout. Then the colour of an
`(n+1)`-set is the colour attached to its least element, and one fibre of the resulting finite colouring
of the least elements lies in `U`. The proof of `(b) → (c)` chooses a homogeneous set in `U` for each
colouring, passes to decreasing finite intersections of these sets, and applies `(a)` to a pair colouring
built from them; the resulting set is almost contained in each chosen set. The implication `(c) → (b)`
follows by taking constant sequences, and the case `n = 0` is trivial.

The item has no deferred parts.
-/

namespace Halbeisen

open Set

/-- A set in a free ultrafilter is infinite. -/
private lemma infinite_of_mem_free_I11_7 {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {s : Set ℕ} (hs : s ∈ U) :
    s.Infinite :=
  ((isFreeFilter_iff (U : Filter ℕ)).1 hU).1 s hs

/-- A free ultrafilter contains every set with finite complement. -/
private lemma mem_of_finite_compl {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {s : Set ℕ}
    (hs : sᶜ.Finite) : s ∈ U :=
  ((isFreeFilter_iff (U : Filter ℕ)).1 hU).2 s hs

/-- The set of all naturals is homogeneous of arity `0`, since `[H]^0` consists of the empty set alone. -/
private lemma isHomogeneous_zero {κ : Type*} (π : Finset ℕ → κ) (H : Set ℕ) : IsHomogeneous π 0 H :=
  ⟨π ∅, fun x hx => by rw [Finset.card_eq_zero.1 hx.2]⟩

/-- A subset of a homogeneous set is homogeneous. -/
private lemma isHomogeneous_mono {κ : Type*} {π : Finset ℕ → κ} {n : ℕ} {H H' : Set ℕ}
    (h : IsHomogeneous π n H) (hsub : H' ⊆ H) : IsHomogeneous π n H' := by
  obtain ⟨c, hc⟩ := h
  exact ⟨c, fun x hx => hc x ⟨hx.1.trans hsub, hx.2⟩⟩

/-- A finite colouring of the naturals has a colour class in an ultrafilter. -/
private lemma exists_fiber_mem {κ : Type*} [Finite κ] (U : Ultrafilter ℕ) (f : ℕ → κ) :
    ∃ c, {m | f m = c} ∈ U := by
  by_contra h
  simp only [not_exists] at h
  have hall : (⋂ c, {m | f m = c}ᶜ) ∈ U :=
    (Filter.iInter_mem).2 fun c => (Ultrafilter.compl_mem_iff_notMem).2 (h c)
  have hempty : (⋂ c, {m | f m = c}ᶜ) = (∅ : Set ℕ) := by
    refine Set.eq_empty_iff_forall_notMem.2 fun m hm => ?_
    exact (Set.mem_iInter.1 hm (f m)) rfl
  rw [hempty] at hall
  exact U.empty_notMem hall

/-- The decreasing intersections `x 0 ∩ … ∩ x m` of a sequence of sets. -/
private def decrSeq (x : ℕ → Set ℕ) (m : ℕ) : Set ℕ :=
  ⋂ j ∈ Iic m, x j

private lemma decrSeq_mem {U : Ultrafilter ℕ} (x : ℕ → Set ℕ) (hx : ∀ j, x j ∈ U) (m : ℕ) :
    decrSeq x m ∈ U :=
  (Filter.biInter_mem (Set.finite_Iic m)).2 fun j _ => hx j

private lemma decrSeq_sub (x : ℕ → Set ℕ) {j m : ℕ} (h : j ≤ m) : decrSeq x m ⊆ x j :=
  Set.biInter_subset_of_mem (show j ∈ Iic m from h)

open scoped Classical in
/-- The colouring of finite sets used for pairs: a set gets colour `0` when every pair `a < b` inside it
has `b ∈ Z a`, and colour `1` otherwise. -/
private noncomputable def pairColour_I11_7 (Z : ℕ → Set ℕ) (s : Finset ℕ) : Fin 2 :=
  if ∀ a ∈ s, ∀ b ∈ s, a < b → b ∈ Z a then 0 else 1

private lemma pairColour_pair {Z : ℕ → Set ℕ} {a b : ℕ} (hab : a < b) :
    pairColour_I11_7 Z {a, b} = 0 ↔ b ∈ Z a := by
  unfold pairColour_I11_7
  constructor
  · intro h
    split_ifs at h with hall
    · exact hall a (by simp) b (by simp) hab
    · exact absurd h (by decide)
  · intro hb
    have hcond : ∀ x ∈ ({a, b} : Finset ℕ), ∀ y ∈ ({a, b} : Finset ℕ), x < y → y ∈ Z x := by
      intro x hx y hy hxy
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx hy
      rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;> first | exact hb | omega
    split_ifs
    · rfl

private lemma pair_mem_finSubsets_I11_7 {X : Set ℕ} {a b : ℕ} (ha : a ∈ X) (hb : b ∈ X) (hne : a ≠ b) :
    ({a, b} : Finset ℕ) ∈ finSubsets X 2 := by
  show (({a, b} : Finset ℕ) : Set ℕ) ⊆ X ∧ ({a, b} : Finset ℕ).card = 2
  refine ⟨?_, Finset.card_pair hne⟩
  simp only [Finset.coe_insert, Finset.coe_singleton, Set.insert_subset_iff, Set.singleton_subset_iff]
  exact ⟨ha, hb⟩

/-- For a homogeneous set `X` in a free ultrafilter for the pair colouring of `Z`, whose colour is `c`,
the larger element of any pair in `X` lies in the set `Z` attached to the smaller one. -/
private lemma pair_mem_of_homog {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {Z : ℕ → Set ℕ}
    (hZ : ∀ a, Z a ∈ U) {X : Set ℕ} (hXU : X ∈ U) {c : Fin 2}
    (hc : ∀ x ∈ finSubsets X 2, pairColour_I11_7 Z x = c) :
    ∀ a ∈ X, ∀ b ∈ X, a < b → b ∈ Z a := by
  intro a ha b hb hab
  obtain ⟨d, hd, had⟩ := (infinite_of_mem_free_I11_7 hU (Filter.inter_mem hXU (hZ a))).exists_gt a
  have h0 : c = 0 := by
    have h1 := hc {a, d} (pair_mem_finSubsets_I11_7 ha hd.1 (ne_of_lt had))
    rw [(pairColour_pair had).2 hd.2] at h1
    exact h1.symm
  have h2 := hc {a, b} (pair_mem_finSubsets_I11_7 ha hb (ne_of_lt hab))
  rw [h0] at h2
  exact (pairColour_pair hab).1 h2

/-- Halbeisen 11.7 (a) and (b)'s proof: (a) gives (b) for every arity, by induction on the arity. -/
private lemma homog_of_pairs {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U)
    (hpair : ∀ π : Finset ℕ → Fin 2, ∃ x ∈ U, x.Infinite ∧ IsHomogeneous π 2 x) :
    ∀ n : ℕ, ∀ r : ℕ, 0 < r → ∀ π : Finset ℕ → Fin r, ∃ x ∈ U, x.Infinite ∧ IsHomogeneous π n x := by
  intro n
  induction n with
  | zero =>
    intro r _ π
    exact ⟨Set.univ, Filter.univ_mem, Set.infinite_univ, isHomogeneous_zero π _⟩
  | succ n ih =>
    intro r hr π
    have hA : ∀ a : ℕ, ∃ H ∈ U, H.Infinite ∧ IsHomogeneous (fun s => π (insert a s)) n H :=
      fun a => ih r hr (fun s => π (insert a s))
    choose H hHU _ hHhom using hA
    have hZ : ∀ a, (H a ∩ Ioi a) ∈ U := fun a =>
      Filter.inter_mem (hHU a) (mem_of_finite_compl hU (by rw [Set.compl_Ioi]; exact Set.finite_Iic a))
    obtain ⟨X, hXU, -, hXhom⟩ := hpair (pairColour_I11_7 (fun a => H a ∩ Ioi a))
    obtain ⟨c, hc⟩ := hXhom
    have hdiag := pair_mem_of_homog hU hZ hXU hc
    have hcol : ∀ a, ∃ c' : Fin r, ∀ s ∈ finSubsets (H a) n, π (insert a s) = c' :=
      fun a => hHhom a
    choose col hcol using hcol
    obtain ⟨c0, hC⟩ := exists_fiber_mem U col
    have hY : X ∩ {m | col m = c0} ∈ U := Filter.inter_mem hXU hC
    refine ⟨X ∩ {m | col m = c0}, hY, infinite_of_mem_free_I11_7 hU hY, c0, fun x hx => ?_⟩
    have hne : x.Nonempty := Finset.card_pos.1 (by rw [hx.2]; exact Nat.succ_pos n)
    obtain ⟨a, ha_def⟩ : ∃ a, a = x.min' hne := ⟨_, rfl⟩
    have ha : a ∈ x := by
      rw [ha_def]
      exact Finset.min'_mem x hne
    have haY := hx.1 ha
    have haX : a ∈ X := haY.1
    have hac : col a = c0 := haY.2
    have hs : (x.erase a).card = n := by
      simp [Finset.card_erase_of_mem ha, hx.2]
    have hsH : x.erase a ∈ finSubsets (H a) n := by
      refine ⟨fun b hb => ?_, hs⟩
      have hbx : b ∈ x := Finset.mem_of_mem_erase hb
      have hba : b ≠ a := Finset.ne_of_mem_erase hb
      have hle : a ≤ b := by
        rw [ha_def]
        exact Finset.min'_le x b hbx
      have hab : a < b := lt_of_le_of_ne hle (Ne.symm hba)
      have hbY := hx.1 hbx
      exact (hdiag a haX b hbY.1 hab).1
    have hfin : insert a (x.erase a) = x := Finset.insert_erase ha
    have hval : π (insert a (x.erase a)) = c0 := (hcol a _ hsH).trans hac
    rw [hfin] at hval
    exact hval

/-- Halbeisen 11.7 (a) and (b). For a free ultrafilter `U`, every colouring of the pairs with two colours has a
homogeneous set in `U` if and only if every colouring of the `n`-element sets with any positive number of
colours has a homogeneous set in `U`. -/
theorem free_ultrafilter_ramsey_iff_homogeneous_all_arities (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    (∀ π : Finset ℕ → Fin 2, ∃ x ∈ U, x.Infinite ∧ IsHomogeneous π 2 x) ↔
      ∀ n : ℕ, ∀ r : ℕ, 0 < r → ∀ π : Finset ℕ → Fin r, ∃ x ∈ U, x.Infinite ∧ IsHomogeneous π n x := by
  constructor
  · intro h
    exact homog_of_pairs hU h
  · intro h π
    exact h 2 2 two_pos π

/-- Halbeisen 11.7 (b) and (c). For a free ultrafilter `U`, the statement that every colouring of the `n`-element
sets with any positive number of colours has a homogeneous set in `U` holds if and only if, for all sequences of
positive arities and colour numbers and every sequence of colourings of those arities with those numbers of
colours, some set in `U` is almost homogeneous for every colouring of the sequence. -/
theorem free_ultrafilter_homogeneous_all_arities_iff_almost_homogeneous (U : Ultrafilter ℕ)
    (hU : IsFreeUltrafilter U) :
    (∀ n : ℕ, ∀ r : ℕ, 0 < r → ∀ π : Finset ℕ → Fin r, ∃ x ∈ U, x.Infinite ∧ IsHomogeneous π n x) ↔
      ∀ r n : ℕ → ℕ, (∀ k, 0 < r k) → (∀ k, 0 < n k) →
        ∀ π : ∀ k, Finset ℕ → Fin (r k), ∃ x ∈ U, ∀ k, IsAlmostHomogeneous (π k) (n k) x := by
  constructor
  · intro hb r n hr hn π
    have hx : ∀ k, ∃ x ∈ U, x.Infinite ∧ IsHomogeneous (π k) (n k) x :=
      fun k => hb (n k) (r k) (hr k) (π k)
    choose x hxU _ hxhom using hx
    have hdecr : ∀ j, decrSeq x j ∈ U := fun j => decrSeq_mem x hxU j
    obtain ⟨X, hXU, -, hXhom⟩ := hb 2 2 two_pos (pairColour_I11_7 (decrSeq x))
    obtain ⟨c, hc⟩ := hXhom
    have hdiag := pair_mem_of_homog hU hdecr hXU hc
    have hXinf := infinite_of_mem_free_I11_7 hU hXU
    refine ⟨X, hXU, fun k => ?_⟩
    obtain ⟨a, haX, hka⟩ : ∃ a ∈ X, k < a := hXinf.exists_gt k
    have hfin : (X \ x k).Finite := by
      refine (Set.finite_Iic a).subset ?_
      intro b hb
      rcases le_or_gt b a with hle | hlt
      · exact Set.mem_Iic.2 hle
      · exfalso
        have hbZ : b ∈ decrSeq x a := hdiag a haX b hb.1 hlt
        exact hb.2 (decrSeq_sub x hka.le hbZ)
    refine ⟨hXinf, X \ x k, hfin, isHomogeneous_mono (hxhom k) ?_⟩
    intro b hb
    by_contra h
    exact hb.2 ⟨hb.1, h⟩
  · intro hc n r hr π
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · exact ⟨Set.univ, Filter.univ_mem, Set.infinite_univ, isHomogeneous_zero π _⟩
    · obtain ⟨x, hxU, hx⟩ := hc (fun _ => r) (fun _ => n) (fun _ => hr) (fun _ => hn) (fun _ => π)
      obtain ⟨-, K, hK, hhom⟩ := hx 0
      have hKU : Kᶜ ∈ U := mem_of_finite_compl hU (by rw [compl_compl]; exact hK)
      have hmem : x \ K ∈ U := Filter.inter_mem hxU hKU
      exact ⟨x \ K, hmem, infinite_of_mem_free_I11_7 hU hmem, hhom⟩

end Halbeisen

end I11_7

section I11_9

/-!
## Halbeisen 11.9: Q-points are exactly the ultrafilters that meet every interval partition in a thin set

The item characterises the Q-points among free ultrafilters by a condition on interval partitions of `ω`.
An interval partition is an indexed partition of `ω` whose pieces are all of the form `Set.Icc a b`. The
glossary's `IsQPointUltrafilter` asks for a set in the ultrafilter that meets each piece in at most one point,
for every partition into finite pieces; the item asks for the same conclusion only for interval partitions.
The thin-piece condition is rendered as `Set.Subsingleton`. The standing condition that the ultrafilter lies
in `[ω]^ω` is the glossary's `IsFreeUltrafilter`, and it appears as a hypothesis of the theorem, since the
equivalence is false for principal ultrafilters without it.

The partition is taken as a function `ℕ → Set ℕ`, following the glossary. The pieces of an interval partition
are allowed to be empty, which is the glossary's convention (no nonemptiness clause); this does not change the
truth of the statement, because an empty piece meets every set in at most one point.

No degenerate-case hypothesis is added and no hypothesis is removed. The item has no deferred parts.

The forward direction is immediate, since an interval is finite. For the converse, a finite-piece partition is
converted into an interval partition whose consecutive intervals are cut so that every piece of the given
partition meets at most two consecutive intervals. A thin set for the interval partition is then split into its
pieces with even and with odd index; one of the two lies in the ultrafilter, and it is thin for the original
partition.
-/

namespace Halbeisen

open Set

/-- Private helper for 11.9: for a partition of `ω` into finite pieces and a bound `t`, all the points of the
pieces that meet `[0, t]` are bounded by a single number. -/
private lemma exists_bound_of_meets (u : ℕ → Set ℕ) (hcov : (⋃ n, u n) = univ)
    (hdisj : ∀ m n, m ≠ n → u m ∩ u n = ∅) (hfin : ∀ n, (u n).Finite) (t : ℕ) :
    ∃ B : ℕ, ∀ m, (u m ∩ Iic t).Nonempty → ∀ x ∈ u m, x ≤ B := by
  have hcov' : ∀ n, ∃ j, n ∈ u j := fun n => by
    have h : n ∈ ⋃ j, u j := by
      rw [hcov]
      exact mem_univ n
    exact mem_iUnion.1 h
  choose pc hpc using hcov'
  have hW : (⋃ s ∈ Iic t, u (pc s)).Finite :=
    (finite_Iic t).biUnion fun s _ => hfin (pc s)
  obtain ⟨B, hB⟩ := hW.bddAbove
  refine ⟨B, fun m hm x hx => ?_⟩
  obtain ⟨n, hnm, hnt⟩ := hm
  have hpm : pc n = m := by
    by_contra h
    have hmem : n ∈ u (pc n) ∩ u m := ⟨hpc n, hnm⟩
    rw [hdisj (pc n) m h] at hmem
    exact hmem
  exact hB (mem_iUnion₂.2 ⟨n, hnt, by rw [hpm]; exact hx⟩)

/-- Private helper for 11.9: if a set `x` meets each `I k` in at most one point, and any two points of a piece `p`
lying in intervals `I k` and `I l` have indices differing by at most one, then the points of `x` lying in the
intervals whose indices satisfy a predicate `P` meet `p` in at most one point, provided `P` admits no two indices
differing by at most one with `k ≠ l`. -/
private lemma core_subsingleton (I : ℕ → Set ℕ) (x p : Set ℕ) (hsub : ∀ k, (x ∩ I k).Subsingleton)
    (hadj : ∀ k l a b, a ∈ I k → b ∈ I l → a ∈ p → b ∈ p → k ≤ l + 1 ∧ l ≤ k + 1)
    (P : ℕ → Prop) (hP : ∀ k l, P k → P l → k ≤ l + 1 → l ≤ k + 1 → k = l) :
    (x ∩ {n | ∃ k, P k ∧ n ∈ I k} ∩ p).Subsingleton := by
  rintro a ⟨⟨hax, k, hPk, hak⟩, hap⟩ b ⟨⟨hbx, l, hPl, hbl⟩, hbp⟩
  by_contra hne
  by_cases hkl : k = l
  · subst hkl
    exact hne (hsub k ⟨hax, hak⟩ ⟨hbx, hbl⟩)
  · obtain ⟨h1, h2⟩ := hadj k l a b hak hbl hap hbp
    exact hkl (hP k l hPk hPl h1 h2)

/-- Halbeisen 11.9. For a free ultrafilter `U` on `ω`: `U` is a Q-point exactly when every interval partition of
`ω` admits a member of `U` that contains at most one element of each piece. -/
theorem isQPointUltrafilter_iff_forall_interval_partition (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    IsQPointUltrafilter U ↔
      ∀ u : ℕ → Set ℕ, IsIntervalPartition u → ∃ x ∈ U, ∀ n, (x ∩ u n).Subsingleton := by
  constructor
  · rintro ⟨-, h⟩ u hu
    refine h u hu.1 fun n => ?_
    obtain ⟨a, b, hab⟩ := hu.2 n
    rw [hab]
    exact Set.finite_Icc a b
  · intro h
    refine ⟨hU, fun u hu hfin => ?_⟩
    obtain ⟨hcov, hdisj⟩ := hu
    have hbd : ∀ t, ∃ B : ℕ, ∀ m, (u m ∩ Iic t).Nonempty → ∀ x ∈ u m, x ≤ B :=
      fun t => exists_bound_of_meets u hcov hdisj hfin t
    choose B hB using hbd
    -- The cut points: `a 0 = 0`, and `a (j+1)` is at least the bound for the pieces meeting `[0, a j]`.
    obtain ⟨a, ha0, haS⟩ : ∃ a : ℕ → ℕ, a 0 = 0 ∧ ∀ j, a (j + 1) = max (B (a j)) (a j + 1) :=
      ⟨fun k => Nat.rec (motive := fun _ => ℕ) 0 (fun j aj => max (B aj) (aj + 1)) k, rfl, fun j => rfl⟩
    have hstep : ∀ j, a j + 1 ≤ a (j + 1) := fun j => by
      rw [haS j]
      exact le_max_right _ _
    have hmono : Monotone a := monotone_nat_of_le_succ fun j => by
      have := hstep j
      omega
    have hid : ∀ j, j ≤ a j := by
      intro j
      induction j with
      | zero => omega
      | succ j ih =>
        have := hstep j
        omega
    have hbnd : ∀ k m, (u m ∩ Iic (a k)).Nonempty → ∀ x ∈ u m, x ≤ a (k + 1) := by
      intro k m hne x hx
      rw [haS k]
      exact le_trans (hB (a k) m hne x hx) (le_max_left _ _)
    -- The interval partition: `I 0 = [0, a 0]` and `I (j+1) = [a j + 1, a (j+1)]`.
    obtain ⟨I, hI0, hIs⟩ : ∃ I : ℕ → Set ℕ, I 0 = Icc 0 (a 0) ∧
        ∀ j, I (j + 1) = Icc (a j + 1) (a (j + 1)) :=
      ⟨fun k => Nat.rec (motive := fun _ => Set ℕ) (Icc 0 (a 0)) (fun j _ => Icc (a j + 1) (a (j + 1))) k,
        rfl, fun j => rfl⟩
    have hup : ∀ k, ∀ x ∈ I k, x ≤ a k := by
      intro k
      cases k with
      | zero =>
        intro x hx
        rw [hI0] at hx
        exact hx.2
      | succ j =>
        intro x hx
        rw [hIs j] at hx
        exact hx.2
    have hlow : ∀ j, ∀ y ∈ I (j + 1), a j < y := by
      intro j y hy
      rw [hIs j] at hy
      have := hy.1
      omega
    have hlt : ∀ k l, k < l → ∀ x ∈ I k, ∀ y ∈ I l, x < y := by
      intro k l hkl x hx y hy
      obtain ⟨j, rfl⟩ : ∃ j, l = j + 1 := ⟨l - 1, by omega⟩
      have h1 := hup k x hx
      have h2 := hlow j y hy
      have h3 : a k ≤ a j := hmono (by omega)
      omega
    have hcovI : ∀ n, ∃ k, n ∈ I k := by
      intro n
      have hex : ∃ k, n ≤ a k := ⟨n, hid n⟩
      obtain ⟨k, hk, hmin⟩ : ∃ k, n ≤ a k ∧ ∀ j < k, ¬ n ≤ a j :=
        ⟨Nat.find hex, Nat.find_spec hex, fun j hj => Nat.find_min hex hj⟩
      cases k with
      | zero => exact ⟨0, by rw [hI0]; exact ⟨Nat.zero_le n, hk⟩⟩
      | succ j =>
        refine ⟨j + 1, ?_⟩
        rw [hIs j]
        have := hmin j (Nat.lt_succ_self j)
        exact ⟨by omega, hk⟩
    have hIpart : IsIntervalPartition I := by
      refine ⟨⟨?_, ?_⟩, fun k => ?_⟩
      · exact eq_univ_of_forall fun n => mem_iUnion.2 (hcovI n)
      · intro m n hmn
        rw [eq_empty_iff_forall_notMem]
        rintro y ⟨hym, hyn⟩
        rcases Nat.lt_or_gt_of_ne hmn with h' | h'
        · have := hlt m n h' y hym y hyn
          omega
        · have := hlt n m h' y hyn y hym
          omega
      · cases k with
        | zero => exact ⟨0, a 0, hI0⟩
        | succ j => exact ⟨a j + 1, a (j + 1), hIs j⟩
    -- Two points of one piece lie in intervals whose indices differ by at most one.
    have hfar : ∀ k l, k + 2 ≤ l → ∀ x ∈ I k, ∀ y ∈ I l, ∀ m, x ∈ u m → y ∈ u m → False := by
      intro k l hkl x hx y hy m hxm hym
      obtain ⟨j, rfl⟩ : ∃ j, l = j + 1 := ⟨l - 1, by omega⟩
      have h1 := hbnd k m ⟨x, hxm, hup k x hx⟩ y hym
      have h2 := hlow j y hy
      have h3 : a (k + 1) ≤ a j := hmono (by omega)
      omega
    have hadj : ∀ k l x y m, x ∈ I k → y ∈ I l → x ∈ u m → y ∈ u m → k ≤ l + 1 ∧ l ≤ k + 1 := by
      intro k l x y m hx hy hxm hym
      constructor
      · by_contra h'
        exact hfar l k (by omega) y hy x hx m hym hxm
      · by_contra h'
        exact hfar k l (by omega) x hx y hy m hxm hym
    obtain ⟨x, hxU, hsub⟩ := h I hIpart
    by_cases hEv : {n | ∃ k, Even k ∧ n ∈ I k} ∈ U
    · refine ⟨x ∩ {n | ∃ k, Even k ∧ n ∈ I k}, Filter.inter_mem hxU hEv, fun n => ?_⟩
      exact core_subsingleton I x (u n) hsub
        (fun k l s t hs ht hsu htu => hadj k l s t n hs ht hsu htu) Even
        (fun k l hk hl h1 h2 => by
          rw [Nat.even_iff] at hk hl
          omega)
    · have hEvc : {n | ∃ k, Even k ∧ n ∈ I k}ᶜ ∈ U := (U.mem_or_compl_mem _).resolve_left hEv
      have hOd : {n | ∃ k, Odd k ∧ n ∈ I k} ∈ U := by
        refine Filter.mem_of_superset hEvc fun n hn => ?_
        obtain ⟨k, hk⟩ := hcovI n
        rcases Nat.even_or_odd k with he | ho
        · exact absurd ⟨k, he, hk⟩ hn
        · exact ⟨k, ho, hk⟩
      refine ⟨x ∩ {n | ∃ k, Odd k ∧ n ∈ I k}, Filter.inter_mem hxU hOd, fun n => ?_⟩
      exact core_subsingleton I x (u n) hsub
        (fun k l s t hs ht hsu htu => hadj k l s t n hs ht hsu htu) Odd
        (fun k l hk hl h1 h2 => by
          rw [Nat.odd_iff] at hk hl
          omega)

end Halbeisen

end I11_9

section I11_10

/-!
## Halbeisen 11.10: Ramsey ultrafilters as P-point and Q-point ultrafilters

The item characterises Ramsey ultrafilters: an ultrafilter on `ω` is Ramsey exactly when it is both a P-point
and a Q-point. The statement is a single biconditional between the glossary predicates `IsRamseyUltrafilter`,
`IsPPointUltrafilter` and `IsQPointUltrafilter`. Freeness is part of each glossary predicate, so no separate
freeness hypothesis is stated. No claim of the item is deferred.

The proof is self-contained. A Ramsey ultrafilter meets every partition of `ω` into pieces none of which lies
in the ultrafilter in a set that meets each piece at most once, by colouring pairs according to whether they
lie in a common piece; this gives both the P-point and the Q-point property. Conversely, from the two
properties we build a homogeneous set directly: a pseudo-intersection of countably many sets is obtained from
the P-point property, and a sparse selector is obtained from the Q-point property applied to a partition into
finite intervals.
-/

namespace Halbeisen

open Set

/-! ### Auxiliary facts -/

/-- A finite set of naturals has complement in every free ultrafilter. -/
private lemma ramsey10_compl_mem {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {t : Set ℕ} (ht : t.Finite) :
    tᶜ ∈ U :=
  ((isFreeFilter_iff (U : Filter ℕ)).1 hU).2 tᶜ (by rwa [compl_compl])

/-- Membership in `finSubsets` is membership of the finset in the set's powerset with the right size. -/
private lemma ramsey10_mem_finSubsets {x : Set ℕ} {n : ℕ} {s : Finset ℕ} :
    s ∈ finSubsets x n ↔ (s : Set ℕ) ⊆ x ∧ s.card = n :=
  Iff.rfl

/-- A colouring that is constant on the pairs of a set takes the same value on any two distinct members. -/
private lemma ramsey10_pair_colour {x : Set ℕ} {π : Finset ℕ → Fin 2} {κ : Fin 2}
    (hκ : ∀ y ∈ finSubsets x 2, π y = κ) {a b : ℕ} (ha : a ∈ x) (hb : b ∈ x) (hab : a ≠ b) :
    π {a, b} = κ := by
  refine hκ {a, b} (ramsey10_mem_finSubsets.2 ⟨fun z hz => ?_, Finset.card_pair hab⟩)
  simp at hz
  rcases hz with rfl | rfl
  · exact ha
  · exact hb

/-- A value in `Fin 2` other than `0` is `1`. -/
private lemma ramsey10_fin_two {v : Fin 2} (h : v ≠ 0) : v = 1 := by
  fin_cases v <;> simp_all

/-- For a natural number `x` and an increasing sequence `p` with `p 0 = 0`, `x` lies in some interval
`[p j, p (j + 1))`. -/
private lemma ramsey10_interval (p : ℕ → ℕ) (h0 : p 0 = 0) (hmono : StrictMono p) (x : ℕ) :
    ∃ j, p j ≤ x ∧ x < p (j + 1) := by
  classical
  have hex : ∃ m, x < p m := ⟨x + 1, lt_of_lt_of_le (Nat.lt_succ_self x) (hmono.id_le (x + 1))⟩
  obtain ⟨m, hm, hmin⟩ : ∃ m, x < p m ∧ ∀ k < m, ¬ x < p k :=
    ⟨Nat.find hex, Nat.find_spec hex, fun k hk => Nat.find_min hex hk⟩
  cases m with
  | zero =>
    rw [h0] at hm
    exact absurd hm (Nat.not_lt_zero x)
  | succ j => exact ⟨j, not_lt.1 (hmin j (Nat.lt_succ_self j)), hm⟩

/-! ### Pseudo-intersections from the P-point property -/

/-- The finite intersections `E 0 ∩ ⋯ ∩ E n`. -/
private def ramsey10_pseudoB (E : ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => E 0
  | n + 1 => ramsey10_pseudoB E n ∩ E (n + 1)

/-- The pieces of the partition used to extract a pseudo-intersection. -/
private def ramsey10_piece (E : ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => (ramsey10_pseudoB E 0)ᶜ ∪ ⋂ n, ramsey10_pseudoB E n
  | n + 1 => ramsey10_pseudoB E n \ ramsey10_pseudoB E (n + 1)

private lemma ramsey10_pseudoB_succ (E : ℕ → Set ℕ) (n : ℕ) :
    ramsey10_pseudoB E (n + 1) = ramsey10_pseudoB E n ∩ E (n + 1) :=
  rfl

private lemma ramsey10_pseudoB_mem {U : Ultrafilter ℕ} {E : ℕ → Set ℕ} (hE : ∀ c, E c ∈ U) :
    ∀ n, ramsey10_pseudoB E n ∈ U
  | 0 => hE 0
  | n + 1 => by
    rw [ramsey10_pseudoB_succ]
    exact Filter.inter_mem (ramsey10_pseudoB_mem hE n) (hE (n + 1))

private lemma ramsey10_pseudoB_subset (E : ℕ → Set ℕ) (n : ℕ) : ramsey10_pseudoB E n ⊆ E n := by
  cases n with
  | zero => exact Set.Subset.rfl
  | succ n =>
    rw [ramsey10_pseudoB_succ]
    exact Set.inter_subset_right

private lemma ramsey10_pseudoB_anti (E : ℕ → Set ℕ) : Antitone (ramsey10_pseudoB E) :=
  antitone_nat_of_succ_le (fun n => by
    rw [ramsey10_pseudoB_succ]
    exact Set.inter_subset_left)

private lemma ramsey10_piece_cover (E : ℕ → Set ℕ) (x : ℕ) : ∃ n, x ∈ ramsey10_piece E n := by
  classical
  by_cases h : ∀ n, x ∈ ramsey10_pseudoB E n
  · exact ⟨0, Or.inr (Set.mem_iInter.2 h)⟩
  · push Not at h
    obtain ⟨m, hm, hmin⟩ : ∃ m, x ∉ ramsey10_pseudoB E m ∧ ∀ k < m, x ∈ ramsey10_pseudoB E k :=
      ⟨Nat.find h, Nat.find_spec h, fun k hk => not_not.1 (Nat.find_min h hk)⟩
    cases m with
    | zero => exact ⟨0, Or.inl hm⟩
    | succ j => exact ⟨j + 1, hmin j (Nat.lt_succ_self j), hm⟩

private lemma ramsey10_piece_partition (E : ℕ → Set ℕ) : IsIndexedPartition (ramsey10_piece E) := by
  refine ⟨Set.eq_univ_of_forall (fun x => Set.mem_iUnion.2 (ramsey10_piece_cover E x)), fun m n hmn => ?_⟩
  rw [Set.eq_empty_iff_forall_notMem]
  rintro x ⟨hxm, hxn⟩
  rcases m with _ | m <;> rcases n with _ | n
  · exact absurd rfl hmn
  · rcases hxm with h | h
    · exact h (ramsey10_pseudoB_anti E (Nat.zero_le n) hxn.1)
    · exact hxn.2 (Set.mem_iInter.1 h (n + 1))
  · rcases hxn with h | h
    · exact h (ramsey10_pseudoB_anti E (Nat.zero_le m) hxm.1)
    · exact hxm.2 (Set.mem_iInter.1 h (m + 1))
  · rcases Nat.lt_or_gt_of_ne hmn with h | h
    · exact hxm.2 (ramsey10_pseudoB_anti E (show m + 1 ≤ n by omega) hxn.1)
    · exact hxn.2 (ramsey10_pseudoB_anti E (show n + 1 ≤ m by omega) hxm.1)

/-- The P-point property yields a pseudo-intersection of any countable family of members of the
ultrafilter: a member of the ultrafilter that is almost contained in each of them. -/
private theorem ramsey10_pseudo_inter {U : Ultrafilter ℕ} (hP : IsPPointUltrafilter U) (E : ℕ → Set ℕ)
    (hE : ∀ c, E c ∈ U) : ∃ y ∈ U, ∀ k, (y \ E k).Finite := by
  classical
  have hB := ramsey10_pseudoB_mem hE
  by_cases h0 : ramsey10_piece E 0 ∈ U
  · refine ⟨ramsey10_piece E 0 ∩ ramsey10_pseudoB E 0, Filter.inter_mem h0 (hB 0), fun k => ?_⟩
    refine Set.Finite.subset Set.finite_empty (fun x hx => ?_)
    rcases hx.1.1 with h | h
    · exact absurd hx.1.2 h
    · exact absurd (ramsey10_pseudoB_subset E k (Set.mem_iInter.1 h k)) hx.2
  · rcases hP.2 (ramsey10_piece E) (ramsey10_piece_partition E) with ⟨n, hn, _⟩ | ⟨y, hyU, hyfin⟩
    · cases n with
      | zero => exact absurd hn h0
      | succ m =>
        have h2 := Filter.inter_mem hn (hB (m + 1))
        have he : ramsey10_piece E (m + 1) ∩ ramsey10_pseudoB E (m + 1) = ∅ := by
          rw [Set.eq_empty_iff_forall_notMem]
          rintro x ⟨⟨_, hx2⟩, hx3⟩
          exact hx2 hx3
        rw [he] at h2
        exact absurd h2 U.empty_notMem
    · have hfinB : ∀ a, (y \ ramsey10_pseudoB E a).Finite := by
        intro a
        induction a with
        | zero => exact (hyfin 0).subset (fun x hx => ⟨hx.1, Or.inl hx.2⟩)
        | succ a ih =>
          refine (ih.union (hyfin (a + 1))).subset (fun x hx => ?_)
          by_cases hxa : x ∈ ramsey10_pseudoB E a
          · exact Or.inr ⟨hx.1, hxa, hx.2⟩
          · exact Or.inl ⟨hx.1, hxa⟩
      exact ⟨y, hyU, fun k => (hfinB k).subset (fun x hx => ⟨hx.1, fun h => hx.2 (ramsey10_pseudoB_subset E k h)⟩)⟩

/-! ### The core construction: a homogeneous set from the P-point and Q-point properties -/

private theorem ramsey10_core (U : Ultrafilter ℕ) (π : Finset ℕ → Fin 2) (i : Fin 2) (H : Set ℕ)
    (hH : H ∈ U) (E : ℕ → Set ℕ) (y : Set ℕ) (hyU : y ∈ U) (hyfin : ∀ k, (y \ E k).Finite)
    (hEsub : ∀ c b, c ∈ H → c < b → b ∈ H → b ∈ E c → π {c, b} = i)
    (hQ : ∀ K : ℕ → Set ℕ, IsIndexedPartition K → (∀ n, (K n).Finite) →
      ∃ x ∈ U, ∀ n, (x ∩ K n).Subsingleton) :
    ∃ T ∈ U, ∀ c ∈ T, ∀ b ∈ T, c < b → π {c, b} = i := by
  classical
  -- Bounds on the finitely many exceptional points of each `E k` inside `y`.
  have hbd : ∀ k, ∃ M : ℕ, ∀ m ∈ y \ E k, m ≤ M := by
    intro k
    obtain ⟨M, hM⟩ := (hyfin k).bddAbove
    exact ⟨M, fun m hm => hM hm⟩
  choose bd hbd using hbd
  -- A strictly increasing growth function dominating the bounds.
  obtain ⟨G, hG⟩ : ∃ G : ℕ → ℕ, ∀ c, G c = c + 1 + ∑ k ∈ Finset.range (c + 1), bd k :=
    ⟨fun c => c + 1 + ∑ k ∈ Finset.range (c + 1), bd k, fun c => rfl⟩
  have hbdG : ∀ c, bd c < G c := by
    intro c
    have h1 : bd c ≤ ∑ k ∈ Finset.range (c + 1), bd k :=
      Finset.single_le_sum (f := bd) (fun k _ => Nat.zero_le _) (Finset.self_mem_range_succ c)
    rw [hG c]
    omega
  have hGmono : StrictMono G := by
    refine strictMono_nat_of_lt_succ (fun n => ?_)
    rw [hG n, hG (n + 1), Finset.sum_range_succ bd (n + 1)]
    omega
  have hcG : ∀ c, c < G c := fun c => by
    rw [hG c]
    omega
  -- The sequence of interval endpoints `p 0 = 0`, `p (j + 1) = G (p j)`.
  obtain ⟨p, hp0, hpsucc⟩ : ∃ p : ℕ → ℕ, p 0 = 0 ∧ ∀ j, p (j + 1) = G (p j) :=
    ⟨fun j => G^[j] 0, rfl, fun j => Function.iterate_succ_apply' G j 0⟩
  have hpmono : StrictMono p :=
    strictMono_nat_of_lt_succ (fun j => by
      rw [hpsucc j]
      exact hcG _)
  -- The sets of points lying in intervals of a fixed parity.
  obtain ⟨S, hS⟩ : ∃ S : ℕ → Set ℕ, ∀ β x, x ∈ S β ↔ ∃ k, p (2 * k + β) ≤ x ∧ x < p (2 * k + β + 1) :=
    ⟨fun β => {x | ∃ k, p (2 * k + β) ≤ x ∧ x < p (2 * k + β + 1)}, fun β x => Iff.rfl⟩
  have hSU : ∃ β, β ≤ 1 ∧ S β ∈ U := by
    rcases U.mem_or_compl_mem (S 0) with h | h
    · exact ⟨0, zero_le_one, h⟩
    · refine ⟨1, le_refl _, Filter.mem_of_superset h (fun x hx => ?_)⟩
      obtain ⟨j, hj1, hj2⟩ := ramsey10_interval p hp0 hpmono x
      rcases Nat.even_or_odd' j with ⟨k, rfl | rfl⟩
      · exact (hx ((hS 0 x).2 ⟨k, by simpa using hj1, by simpa using hj2⟩)).elim
      · exact (hS 1 x).2 ⟨k, hj1, hj2⟩
  obtain ⟨β, hβ1, hβU⟩ := hSU
  -- The partition into the blocks `[p (2n), p (2n + 2))`, to which the Q-point property applies.
  have hKpart : IsIndexedPartition (fun n => Set.Ico (p (2 * n)) (p (2 * n + 2))) := by
    refine ⟨Set.eq_univ_of_forall (fun x => ?_), fun m n hmn => ?_⟩
    · obtain ⟨j, hj1, hj2⟩ := ramsey10_interval p hp0 hpmono x
      exact Set.mem_iUnion.2 ⟨j / 2, le_trans (hpmono.monotone (by omega)) hj1,
        lt_of_lt_of_le hj2 (hpmono.monotone (by omega))⟩
    · rw [Set.eq_empty_iff_forall_notMem]
      rintro x ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩
      rcases Nat.lt_or_gt_of_ne hmn with h | h
      · have := hpmono.monotone (show 2 * m + 2 ≤ 2 * n by omega)
        omega
      · have := hpmono.monotone (show 2 * n + 2 ≤ 2 * m by omega)
        omega
  obtain ⟨x', hx'U, hx'sub⟩ := hQ _ hKpart (fun n => Set.finite_Ico _ _)
  refine ⟨x' ∩ y ∩ H ∩ S β, Filter.inter_mem (Filter.inter_mem (Filter.inter_mem hx'U hyU) hH) hβU, ?_⟩
  intro c hc b hb hcb
  obtain ⟨⟨⟨hcx, _hcy⟩, hcH⟩, hcS⟩ := hc
  obtain ⟨⟨⟨hbx, hby⟩, hbH⟩, hbS⟩ := hb
  obtain ⟨k, hk1, hk2⟩ := (hS β c).1 hcS
  obtain ⟨k', hk1', hk2'⟩ := (hS β b).1 hbS
  -- Two chosen points are separated by more than the growth function.
  have hbG : G c < b := by
    rcases lt_trichotomy k k' with hkk | hkk | hkk
    · have h1 : p (2 * k + β + 1 + 1) ≤ p (2 * k' + β) := hpmono.monotone (by omega)
      have h2 : p (2 * k + β + 1 + 1) = G (p (2 * k + β + 1)) := hpsucc _
      have h3 : G c < G (p (2 * k + β + 1)) := hGmono hk2
      omega
    · subst hkk
      have hcK : c ∈ Set.Ico (p (2 * k)) (p (2 * k + 2)) :=
        ⟨le_trans (hpmono.monotone (by omega)) hk1, lt_of_lt_of_le hk2 (hpmono.monotone (by omega))⟩
      have hbK : b ∈ Set.Ico (p (2 * k)) (p (2 * k + 2)) :=
        ⟨le_trans (hpmono.monotone (by omega)) hk1', lt_of_lt_of_le hk2' (hpmono.monotone (by omega))⟩
      have hcb' := hx'sub k ⟨hcx, hcK⟩ ⟨hbx, hbK⟩
      exact absurd hcb' (ne_of_lt hcb)
    · have h1 : p (2 * k' + β + 1) ≤ p (2 * k + β) := hpmono.monotone (by omega)
      omega
  -- Then `b` lies in `E c`, since `E c` misses only points below the bound of `c`.
  have hbE : b ∈ E c := by
    by_contra hbE
    have h1 := hbd c b ⟨hby, hbE⟩
    have h2 := hbdG c
    omega
  exact hEsub c b hcH hcb hbH hbE

/-! ### Ramsey ultrafilters are P-point and Q-point ultrafilters -/

/-- In a Ramsey ultrafilter, a partition none of whose pieces lies in the ultrafilter is met by some
member of the ultrafilter in at most one point of each piece. -/
private theorem ramsey10_partition_of_ramsey {U : Ultrafilter ℕ} (hR : IsRamseyUltrafilter U)
    {u : ℕ → Set ℕ} (hu : IsIndexedPartition u) (hnot : ∀ n, u n ∉ U) :
    ∃ x ∈ U, ∀ n, (x ∩ u n).Subsingleton := by
  classical
  obtain ⟨hfree, hhom⟩ := hR
  obtain ⟨x, hxU, hx⟩ := hhom (fun s => if ∃ n, (s : Set ℕ) ⊆ u n then 0 else 1)
  obtain ⟨κ, hκ⟩ := hx
  have hinf : x.Infinite := ((isFreeFilter_iff (U : Filter ℕ)).1 hfree).1 x hxU
  fin_cases κ
  · exfalso
    obtain ⟨a, ha⟩ := hinf.nonempty
    have hcov : ∃ n, a ∈ u n := by
      have : a ∈ ⋃ n, u n := by
        rw [hu.1]
        exact Set.mem_univ a
      exact Set.mem_iUnion.1 this
    obtain ⟨n, hn⟩ := hcov
    have hsub : x ⊆ u n := by
      intro b hb
      by_cases hab : a = b
      · subst hab
        exact hn
      · have hc : (if ∃ n, (({a, b} : Finset ℕ) : Set ℕ) ⊆ u n then (0 : Fin 2) else 1) = 0 :=
          ramsey10_pair_colour hκ ha hb hab
        have hex : ∃ m, (({a, b} : Finset ℕ) : Set ℕ) ⊆ u m := by
          by_contra hno
          simp only [hno, ↓reduceIte] at hc
          revert hc
          decide
        obtain ⟨m, hm⟩ := hex
        have ham : a ∈ u m := hm (show a ∈ (({a, b} : Finset ℕ) : Set ℕ) by simp)
        have hbm : b ∈ u m := hm (show b ∈ (({a, b} : Finset ℕ) : Set ℕ) by simp)
        have hmn : m = n := by
          by_contra hmn
          have h2 : a ∈ u m ∩ u n := ⟨ham, hn⟩
          rw [hu.2 m n hmn] at h2
          exact h2
        rw [← hmn]
        exact hbm
    exact hnot n (Filter.mem_of_superset hxU hsub)
  · refine ⟨x, hxU, fun n a ha b hb => ?_⟩
    by_contra hab
    have hc : (if ∃ n, (({a, b} : Finset ℕ) : Set ℕ) ⊆ u n then (0 : Fin 2) else 1) = 1 :=
      ramsey10_pair_colour hκ ha.1 hb.1 hab
    have hex : ∃ m, (({a, b} : Finset ℕ) : Set ℕ) ⊆ u m := by
      refine ⟨n, fun z hz => ?_⟩
      simp at hz
      rcases hz with rfl | rfl
      · exact ha.2
      · exact hb.2
    simp only [hex, ↓reduceIte] at hc
    revert hc
    decide

/-- Every P-point and Q-point ultrafilter is Ramsey. -/
private theorem ramsey10_ramsey_of_pq {U : Ultrafilter ℕ} (hP : IsPPointUltrafilter U)
    (hQ : IsQPointUltrafilter U) : IsRamseyUltrafilter U := by
  classical
  refine ⟨hP.1, fun π => ?_⟩
  -- Every point `c` has a colour `v` such that the points above `c` coloured `v` with `c` form a member.
  have hcolour : ∀ c : ℕ, ∃ v : Fin 2, {m : ℕ | c < m ∧ π {c, m} = v} ∈ U := by
    intro c
    have hgt : {m : ℕ | c < m} ∈ U := by
      have e : {m : ℕ | c < m} = (Set.Iic c)ᶜ := by
        ext m
        simp
      rw [e]
      exact ramsey10_compl_mem hP.1 (Set.finite_Iic c)
    rcases U.mem_or_compl_mem {m : ℕ | π {c, m} = 0} with h | h
    · exact ⟨0, Filter.mem_of_superset (Filter.inter_mem hgt h) (fun m hm => hm)⟩
    · exact ⟨1, Filter.mem_of_superset (Filter.inter_mem hgt h)
        (fun m hm => ⟨hm.1, ramsey10_fin_two hm.2⟩)⟩
  choose col hcolU using hcolour
  obtain ⟨i, hH⟩ : ∃ i : Fin 2, {c : ℕ | col c = i} ∈ U := by
    rcases U.mem_or_compl_mem {c : ℕ | col c = 0} with h | h
    · exact ⟨0, h⟩
    · exact ⟨1, Filter.mem_of_superset h (fun c hc => ramsey10_fin_two hc)⟩
  obtain ⟨E, hEdef⟩ : ∃ E : ℕ → Set ℕ, ∀ c m, m ∈ E c ↔ (c < m ∧ π {c, m} = col c) ∨ col m ≠ i :=
    ⟨fun c => {m : ℕ | (c < m ∧ π {c, m} = col c) ∨ col m ≠ i}, fun c m => Iff.rfl⟩
  have hEU : ∀ c, E c ∈ U := fun c =>
    Filter.mem_of_superset (hcolU c) (fun m hm => (hEdef c m).2 (Or.inl hm))
  obtain ⟨y, hyU, hyfin⟩ := ramsey10_pseudo_inter hP E hEU
  have hEsub : ∀ c b, c ∈ {c : ℕ | col c = i} → c < b → b ∈ {c : ℕ | col c = i} → b ∈ E c →
      π {c, b} = i := by
    intro c b hc hcb hb hbE
    rcases (hEdef c b).1 hbE with ⟨_, h⟩ | h
    · exact h.trans (show col c = i from hc)
    · exact absurd (show col b = i from hb) h
  have hQ' : ∀ K : ℕ → Set ℕ, IsIndexedPartition K → (∀ n, (K n).Finite) →
      ∃ x ∈ U, ∀ n, (x ∩ K n).Subsingleton :=
    fun K hK hKf => hQ.2 K hK hKf
  obtain ⟨T, hTU, hT⟩ := ramsey10_core U π i {c : ℕ | col c = i} hH E y hyU hyfin hEsub hQ'
  refine ⟨T, hTU, ?_⟩
  refine ⟨i, fun s hs => ?_⟩
  obtain ⟨a, b, hab, rfl⟩ := Finset.card_eq_two.1 (ramsey10_mem_finSubsets.1 hs).2
  have ha : a ∈ T := (ramsey10_mem_finSubsets.1 hs).1 (show a ∈ (({a, b} : Finset ℕ) : Set ℕ) by simp)
  have hb : b ∈ T := (ramsey10_mem_finSubsets.1 hs).1 (show b ∈ (({a, b} : Finset ℕ) : Set ℕ) by simp)
  rcases lt_or_gt_of_ne hab with h | h
  · exact hT a ha b hb h
  · rw [Finset.pair_comm]
    exact hT b hb a ha h

/-- Halbeisen 11.10. An ultrafilter on `ω` is a Ramsey ultrafilter if and only if it is both a P-point and a
Q-point. -/
theorem isRamseyUltrafilter_iff_pPoint_and_qPoint (U : Ultrafilter ℕ) :
    IsRamseyUltrafilter U ↔ IsPPointUltrafilter U ∧ IsQPointUltrafilter U := by
  constructor
  · intro hR
    refine ⟨⟨hR.1, fun u hu => ?_⟩, ⟨hR.1, fun u hu hfin => ?_⟩⟩
    · by_cases h : ∃ n, u n ∈ U
      · obtain ⟨n, hn⟩ := h
        refine Or.inl ⟨n, hn, fun m hm => ?_⟩
        by_contra hmn
        have h2 : u m ∩ u n ∈ U := Filter.inter_mem hm hn
        rw [hu.2 m n hmn] at h2
        exact U.empty_notMem h2
      · push Not at h
        obtain ⟨x, hxU, hx⟩ := ramsey10_partition_of_ramsey hR hu h
        exact Or.inr ⟨x, hxU, fun n => (hx n).finite⟩
    · have hnotU : ∀ n, u n ∉ U := by
        intro n hn
        have h2 := Filter.inter_mem hn (ramsey10_compl_mem hR.1 (hfin n))
        rw [Set.inter_compl_self] at h2
        exact U.empty_notMem h2
      exact ramsey10_partition_of_ramsey hR hu hnotU
  · rintro ⟨hP, hQ⟩
    exact ramsey10_ramsey_of_pq hP hQ

end Halbeisen

end I11_10

section I11_11

/-!
## Halbeisen 11.11: two further characterisations of P-points

The item gives two conditions on a free ultrafilter, each a property of families of its members, and says they
are equivalent to being a P-point. The first asks for a single member almost contained in every member of a
countable family; the second asks for a function and a member of the ultrafilter whose complement-type
truncations lie inside the family's members. The three conditions are stated together as a list of propositions
with `List.TFAE`. A family `{x_n : n ∈ ω}` is a sequence `ℕ → Set ℕ`, and the book's `x ⊆* x_n` is
`AlmostSubset x (x_fam n)`. The book's `x ∖ f(n)`, where `f(n)` stands for the set `{0, …, f(n) - 1}`, is
`x \ Set.Iio (f n)`. The P-point condition is the glossary predicate `IsPPointUltrafilter`, which already
includes freeness; the freeness of `U` is the book's standing hypothesis for this item.

The book leaves the proof to the reader. The argument used here sorts the points of `ω` by their first failure
to lie in the family: the piece with index `j` holds the points that lie in the first `j` terms and not in the
`j`-th term, and the points lying in every term are added to the first piece. This indexed partition turns the
P-point property into the almost-containment condition, and the truncation condition is obtained from the
almost-containment condition by bounding the finite exceptional sets. No degenerate-case hypothesis is added and
no reading choice is needed.
-/

namespace Halbeisen

open Set

/-- The piece of the first-failure partition of a family `x`, with index `j`: the points lying in the first `j`
terms and missing the `j`-th term, together with, for `j = 0`, the points lying in every term. -/
private def firstFailPiece (x : ℕ → Set ℕ) (j : ℕ) : Set ℕ :=
  {m | (∀ i < j, m ∈ x i) ∧ (m ∉ x j ∨ (j = 0 ∧ ∀ i, m ∈ x i))}

private lemma firstFailPiece_disjoint (x : ℕ → Set ℕ) {j k : ℕ} (hjk : j < k) :
    firstFailPiece x j ∩ firstFailPiece x k = ∅ := by
  ext a
  constructor
  · rintro ⟨⟨_, hj2⟩, hk1, hk2⟩
    have hakj : a ∈ x j := hk1 j hjk
    rcases hj2 with h | ⟨hj0, hall⟩
    · exact (h hakj).elim
    · rcases hk2 with h | ⟨hk0, _⟩
      · exact (h (hall k)).elim
      · omega
  · intro h
    simp at h

private lemma firstFailPiece_exists_le (x : ℕ → Set ℕ) (a k : ℕ) (hk : a ∉ x k) :
    ∃ j ≤ k, a ∈ firstFailPiece x j := by
  classical
  have hex : ∃ i, a ∉ x i := ⟨k, hk⟩
  refine ⟨Nat.find hex, Nat.find_min' hex hk, ?_⟩
  refine ⟨fun i hi => ?_, Or.inl (Nat.find_spec hex)⟩
  by_contra h
  exact Nat.find_min hex hi h

private lemma firstFailPiece_cover (x : ℕ → Set ℕ) (a : ℕ) : ∃ j, a ∈ firstFailPiece x j := by
  by_cases h : ∀ i, a ∈ x i
  · exact ⟨0, fun i hi => absurd hi (Nat.not_lt_zero i), Or.inr ⟨rfl, h⟩⟩
  · obtain ⟨k, hk⟩ := not_forall.mp h
    obtain ⟨j, _, hj⟩ := firstFailPiece_exists_le x a k hk
    exact ⟨j, hj⟩

private lemma firstFailPiece_isIndexedPartition (x : ℕ → Set ℕ) :
    IsIndexedPartition (firstFailPiece x) := by
  refine ⟨?_, fun m n hmn => ?_⟩
  · ext a
    simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
    exact firstFailPiece_cover x a
  · rcases Nat.lt_or_gt_of_ne hmn with h | h
    · exact firstFailPiece_disjoint x h
    · rw [Set.inter_comm]
      exact firstFailPiece_disjoint x h

/-- Halbeisen 11.11. For a free ultrafilter `U` on `ω`, the following are equivalent: `U` is a P-point; for every
sequence of members of `U` there is a member `x` of `U` that is almost contained in each term of the sequence;
and for every sequence of members of `U` there are a function `f : ℕ → ℕ` and a member `x` of `U` such that
`x` minus the initial segment of length `f n` is contained in the `n`-th term, for every `n`. -/
theorem isPPointUltrafilter_tfae_family (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    List.TFAE
      [ IsPPointUltrafilter U,
        ∀ x_fam : ℕ → Set ℕ, (∀ n, x_fam n ∈ U) →
          ∃ x ∈ U, ∀ n, AlmostSubset x (x_fam n),
        ∀ x_fam : ℕ → Set ℕ, (∀ n, x_fam n ∈ U) →
          ∃ f : ℕ → ℕ, ∃ x ∈ U, ∀ n, x \ Set.Iio (f n) ⊆ x_fam n ] := by
  tfae_have 1 → 2 := by
    intro hP x_fam hfam
    unfold IsPPointUltrafilter at hP
    obtain ⟨-, hpart⟩ := hP
    rcases hpart (firstFailPiece x_fam) (firstFailPiece_isIndexedPartition x_fam) with
      ⟨n, hn, -⟩ | ⟨x, hxU, hxfin⟩
    · by_cases hn0 : n = 0
      · subst hn0
        refine ⟨x_fam 0 ∩ firstFailPiece x_fam 0, Filter.inter_mem (hfam 0) hn, fun k => ?_⟩
        unfold AlmostSubset
        have hempty : (x_fam 0 ∩ firstFailPiece x_fam 0) \ x_fam k = ∅ := by
          ext a
          constructor
          · rintro ⟨⟨ha0, _, hcase⟩, hak⟩
            rcases hcase with h | ⟨_, hall⟩
            · exact (h ha0).elim
            · exact (hak (hall k)).elim
          · intro h
            simp at h
        rw [hempty]
        exact Set.finite_empty
      · exfalso
        have hinter : firstFailPiece x_fam n ∩ x_fam n = ∅ := by
          ext a
          constructor
          · rintro ⟨⟨_, hcase⟩, han⟩
            rcases hcase with h | ⟨h0, _⟩
            · exact (h han).elim
            · exact (hn0 h0).elim
          · intro h
            simp at h
        have hbot := Filter.inter_mem hn (hfam n)
        rw [hinter] at hbot
        exact Filter.empty_notMem (U : Filter ℕ) hbot
    · refine ⟨x, hxU, fun k => ?_⟩
      unfold AlmostSubset
      refine Set.Finite.subset
        (Set.Finite.biUnion (Set.finite_Iic k) fun j _ => hxfin j) ?_
      intro a ha
      obtain ⟨hax, hak⟩ := ha
      obtain ⟨j, hjk, hj⟩ := firstFailPiece_exists_le x_fam a k hak
      exact Set.mem_iUnion₂.mpr ⟨j, Set.mem_Iic.mpr hjk, hax, hj⟩
  tfae_have 2 → 1 := by
    intro h
    unfold IsPPointUltrafilter
    refine ⟨hU, fun u hu => ?_⟩
    unfold IsIndexedPartition at hu
    obtain ⟨-, hdisj⟩ := hu
    by_cases hex : ∃ n, u n ∈ U
    · obtain ⟨n, hn⟩ := hex
      refine Or.inl ⟨n, hn, fun m hm => ?_⟩
      by_contra hne
      have hmem : u m ∩ u n ∈ U := Filter.inter_mem hm hn
      rw [hdisj m n hne] at hmem
      exact Filter.empty_notMem (U : Filter ℕ) hmem
    · have hnot : ∀ n, u n ∉ U := fun n h' => hex ⟨n, h'⟩
      have hcompl : ∀ n, (u n)ᶜ ∈ U := fun n => Ultrafilter.compl_mem_iff_notMem.mpr (hnot n)
      obtain ⟨x, hxU, hx⟩ := h (fun n => (u n)ᶜ) hcompl
      refine Or.inr ⟨x, hxU, fun n => ?_⟩
      have hn := hx n
      unfold AlmostSubset at hn
      rwa [Set.sdiff_compl] at hn
  tfae_have 2 → 3 := by
    intro h x_fam hfam
    obtain ⟨x, hxU, hx⟩ := h x_fam hfam
    have hfin : ∀ n, (x \ x_fam n).Finite := fun n => hx n
    have hb : ∀ n, ∃ M : ℕ, ∀ y ∈ x \ x_fam n, y < M := fun n => by
      obtain ⟨M, hM⟩ := (hfin n).bddAbove
      exact ⟨M + 1, fun y hy => Nat.lt_succ_of_le (hM hy)⟩
    choose f hf using hb
    refine ⟨f, x, hxU, fun n => ?_⟩
    intro y hy
    by_contra hyn
    exact hy.2 (hf n y ⟨hy.1, hyn⟩)
  tfae_have 3 → 2 := by
    intro h x_fam hfam
    obtain ⟨f, x, hxU, hx⟩ := h x_fam hfam
    refine ⟨x, hxU, fun n => ?_⟩
    unfold AlmostSubset
    refine (Set.finite_Iio (f n)).subset ?_
    intro y hy
    by_contra hlt
    exact hy.2 (hx n ⟨hy.1, hlt⟩)
  tfae_finish

end Halbeisen

end I11_11

section I11_12

/-!
## Halbeisen 11.12: a characterisation of P-points by tails of countable families

The item says that for a free ultrafilter `U` on `ω` the following are equivalent: `U` is a P-point; and for
every indexed family of members of `U` there is a member `x` of `U` such that, for infinitely many `n`, the set
`x` with its first `n` elements removed is contained in the `n`-th member of the family. The book presents the
second condition as seemingly stronger than the almost-inclusion characterisation of Fact 11.11.

The statement uses the glossary notions: `IsFreeUltrafilter` and `IsPPointUltrafilter` for the two conditions.
The book's set `n` is `Set.Iio n`, so the book's `x \ n` is `x \ Set.Iio n`, and "for infinitely many `n`" is
stated as the set of such indices being infinite. The family is a function `ℕ → Set ℕ` whose values all lie in `U`.

The proof uses the equivalence of Fact 11.11, formalized in the earlier file as `isPPointUltrafilter_tfae_family`.
The direction from the family condition to the P-point condition replaces the family by its finite intersections
along initial segments and reads off almost inclusion. The direction from the P-point condition uses the truncation
form of Fact 11.11 to build a strictly increasing thinning `g` of the index set, splits `ω` into the pieces between
consecutive values of `g` by the parity of their index, and keeps the piece lying in the ultrafilter.
-/

namespace Halbeisen

open Set

/-- The thinned sequence of a bounding function `f`: it starts at `0`, and each step is at least one more than the
previous value and at least `f` of the previous value. -/
private def thinSeq (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | j + 1 => max (thinSeq f j + 1) (f (thinSeq f j))

private lemma thinSeq_strictMono (f : ℕ → ℕ) : StrictMono (thinSeq f) := by
  refine strictMono_nat_of_lt_succ fun j => ?_
  show thinSeq f j < max (thinSeq f j + 1) (f (thinSeq f j))
  exact lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _)

private lemma le_thinSeq_succ (f : ℕ → ℕ) (j : ℕ) : f (thinSeq f j) ≤ thinSeq f (j + 1) :=
  le_max_right _ _

/-- The pieces of a thinning: `thinParity g p` is the union of the intervals `[g i, g (i+1))` with `i ≡ p` modulo
two. -/
private def thinParity (g : ℕ → ℕ) (p : ℕ) : Set ℕ :=
  {a | ∃ i, i % 2 = p ∧ g i ≤ a ∧ a < g (i + 1)}

/-- Every natural number lies in one interval `[g i, g (i+1))` of a strictly increasing thinning starting at `0`. -/
private lemma thin_cover {g : ℕ → ℕ} (hg : StrictMono g) (hg0 : g 0 = 0) (a : ℕ) :
    ∃ i, g i ≤ a ∧ a < g (i + 1) := by
  classical
  have hex : ∃ i, a < g i := ⟨a + 1, lt_of_lt_of_le (Nat.lt_succ_self a) (hg.id_le (a + 1) : a + 1 ≤ g (a + 1))⟩
  have hspec := Nat.find_spec hex
  have hmin : ∀ k < Nat.find hex, ¬ a < g k := fun k hk => Nat.find_min hex hk
  rcases hfind : Nat.find hex with _ | i'
  · rw [hfind, hg0] at hspec
    exact absurd hspec (Nat.not_lt_zero a)
  · refine ⟨i', not_lt.mp (hmin i' (by rw [hfind]; omega)), ?_⟩
    rw [hfind] at hspec
    exact hspec

/-- Intervals of a strictly increasing thinning are disjoint. -/
private lemma thin_interval_unique {g : ℕ → ℕ} (hg : StrictMono g) {i j a : ℕ}
    (hi1 : g i ≤ a) (hi2 : a < g (i + 1)) (hj1 : g j ≤ a) (hj2 : a < g (j + 1)) : i = j := by
  rcases lt_trichotomy i j with h | h | h
  · have : g (i + 1) ≤ g j := hg.monotone (Nat.succ_le_of_lt h)
    omega
  · exact h
  · have : g (j + 1) ≤ g i := hg.monotone (Nat.succ_le_of_lt h)
    omega

/-- The piece of a thinning with parity `p` meets each of its complementary intervals in the family, so
`(y ∩ thinParity g p)` is almost inside `x (g j)` beyond `g j` whenever `j` has the other parity. -/
private lemma thin_infinite (x : ℕ → Set ℕ) (y : Set ℕ) (g : ℕ → ℕ) (hg : StrictMono g)
    (hkey : ∀ j, y \ Iio (g (j + 1)) ⊆ x (g j)) (p : ℕ) :
    {n : ℕ | (y ∩ thinParity g p) \ Iio n ⊆ x n}.Infinite := by
  have hgood : ∀ j, j % 2 ≠ p → g j ∈ {n : ℕ | (y ∩ thinParity g p) \ Iio n ⊆ x n} := by
    intro j hjp b hb
    obtain ⟨⟨hby, hbA⟩, hbn⟩ := hb
    simp only [Set.mem_Iio, not_lt] at hbn
    by_cases hlt : b < g (j + 1)
    · exfalso
      obtain ⟨i, hi, hi1, hi2⟩ := hbA
      have hij : i = j := thin_interval_unique hg hi1 hi2 hbn hlt
      subst hij
      exact hjp hi
    · exact hkey j ⟨hby, hlt⟩
  refine Set.infinite_of_forall_exists_gt fun a => ?_
  refine ⟨g (2 * a + 1 + p), hgood _ (by omega), ?_⟩
  have h1 : 2 * a + 1 + p ≤ g (2 * a + 1 + p) := hg.id_le _
  omega

/-- The core of the P-point direction: a set `y` in the ultrafilter and a thinning `g` with
`y \ g (j+1) ⊆ x (g j)` yield a member of the ultrafilter with infinitely many good indices. -/
private lemma thin_core (U : Ultrafilter ℕ) (x : ℕ → Set ℕ) (y : Set ℕ) (hy : y ∈ U) (g : ℕ → ℕ)
    (hg : StrictMono g) (hg0 : g 0 = 0) (hkey : ∀ j, y \ Iio (g (j + 1)) ⊆ x (g j)) :
    ∃ y' ∈ U, {n : ℕ | y' \ Iio n ⊆ x n}.Infinite := by
  have hcov : ∀ a ∈ y, a ∈ y ∩ thinParity g 0 ∪ y ∩ thinParity g 1 := by
    intro a ha
    obtain ⟨i, hi1, hi2⟩ := thin_cover hg hg0 a
    rcases Nat.mod_two_eq_zero_or_one i with h | h
    · exact Or.inl ⟨ha, i, h, hi1, hi2⟩
    · exact Or.inr ⟨ha, i, h, hi1, hi2⟩
  have hsplit : y ∩ thinParity g 0 ∪ y ∩ thinParity g 1 ∈ U := by
    have heq : y ∩ thinParity g 0 ∪ y ∩ thinParity g 1 = y := by
      ext a
      constructor
      · rintro (h | h) <;> exact h.1
      · exact hcov a
    rw [heq]
    exact hy
  rcases Ultrafilter.union_mem_iff.mp hsplit with h0 | h1
  · exact ⟨_, h0, thin_infinite x y g hg hkey 0⟩
  · exact ⟨_, h1, thin_infinite x y g hg hkey 1⟩

/-- From a bounding function `f` with `y \ f n ⊆ x n` for all `n`, the thinned sequence gives the required set. -/
private lemma thin_of_bound (U : Ultrafilter ℕ) (x : ℕ → Set ℕ) (y : Set ℕ) (hy : y ∈ U) (f : ℕ → ℕ)
    (hf : ∀ n, y \ Iio (f n) ⊆ x n) :
    ∃ y' ∈ U, {n : ℕ | y' \ Iio n ⊆ x n}.Infinite := by
  refine thin_core U x y hy (thinSeq f) (thinSeq_strictMono f) rfl fun j a ha => ?_
  exact hf (thinSeq f j) ⟨ha.1, fun h => ha.2 (lt_of_lt_of_le h (le_thinSeq_succ f j))⟩

/-- Halbeisen 11.12. For a free ultrafilter `U` on `ω`, the following are equivalent: `U` is a P-point; and for
every indexed family `x` of members of `U` there is a member `y` of `U` such that the set of indices `n` with
`y \ n ⊆ x n` is infinite. -/
theorem isPPointUltrafilter_iff_family_infinitely_many_subset (U : Ultrafilter ℕ)
    (hU : IsFreeUltrafilter U) :
    IsPPointUltrafilter U ↔
      ∀ x : ℕ → Set ℕ, (∀ n, x n ∈ U) →
        ∃ y ∈ U, {n : ℕ | y \ Set.Iio n ⊆ x n}.Infinite := by
  constructor
  · intro hP x hx
    have H3 : ∀ x_fam : ℕ → Set ℕ, (∀ n, x_fam n ∈ U) →
        ∃ f : ℕ → ℕ, ∃ y ∈ U, ∀ n, y \ Set.Iio (f n) ⊆ x_fam n :=
      ((isPPointUltrafilter_tfae_family U hU).out 1 3).mp hP
    obtain ⟨f, y, hy, hf⟩ := H3 x hx
    exact thin_of_bound U x y hy f hf
  · intro H
    have H2 : ∀ x_fam : ℕ → Set ℕ, (∀ n, x_fam n ∈ U) →
        ∃ x ∈ U, ∀ n, AlmostSubset x (x_fam n) := by
      intro x_fam hfam
      have hzU : ∀ n, (⋂ k ∈ Set.Iic n, x_fam k) ∈ U := fun n =>
        (Filter.biInter_mem (Set.finite_Iic n)).2 fun k _ => hfam k
      obtain ⟨y, hy, hS⟩ := H (fun n => ⋂ k ∈ Set.Iic n, x_fam k) hzU
      refine ⟨y, hy, fun m => ?_⟩
      obtain ⟨n, hn, hmn⟩ := hS.exists_gt m
      have hn' : y \ Iio n ⊆ ⋂ k ∈ Set.Iic n, x_fam k := hn
      refine (Set.finite_Iio n).subset fun a ha => ?_
      rcases ha with ⟨hay, ham⟩
      by_contra hcon
      simp only [Set.mem_Iio, not_lt] at hcon
      have haz : a ∈ ⋂ k ∈ Set.Iic n, x_fam k := hn' ⟨hay, not_lt.mpr hcon⟩
      exact ham (Set.mem_iInter₂.mp haz m (Set.mem_Iic.mpr hmn.le))
    have H1 : IsPPointUltrafilter U := ((isPPointUltrafilter_tfae_family U hU).out 2 1).mp H2
    exact H1

end Halbeisen

end I11_12

section I11_13

/-!
## Halbeisen 11.13: P-points, Q-points and Ramsey ultrafilters through functions

The item characterises three kinds of free ultrafilter on `ω` by a condition on functions `ω → ω`. A
function `f` is finite-to-one when each of its fibres is finite. The restriction of `f` to a set `x` is
constant, finite-to-one, or one-to-one according to the usual condition on the values `f n` for `n ∈ x`. The
three parts are stated as three separate theorems, each a biconditional between a glossary predicate
(`IsPPointUltrafilter`, `IsQPointUltrafilter`, `IsRamseyUltrafilter`) and a condition on functions.

The restriction is written with `∃ c, ∀ n ∈ x, f n = c` (constant), `IsFiniteToOneOn f x` (finite-to-one) and
`Set.InjOn f x` (one-to-one). Membership in the ultrafilter is `x ∈ U`. The ultrafilter is free, as the item
assumes; the freeness hypothesis is kept as an explicit hypothesis of each theorem, since the right-hand side
of each biconditional holds for a principal ultrafilter.

Each function `f` is turned into the indexed partition of `ω` by its fibres, and conversely every indexed
partition arises this way from a function; the three parts then follow from the glossary definitions. Part (c)
uses the characterisation of Ramsey ultrafilters as the ultrafilters that are both P-points and Q-points, which
is Halbeisen 11.10 (imported from `Halbeisen.Ch11.I11_10`), together with the fact that a constant restriction
of a finite-to-one map cannot lie in a free ultrafilter. In the other direction, Ramsey ultrafilters are
handled by colouring pairs with the test "the two values agree".
-/

namespace Halbeisen

open Set

/-- A member of a free ultrafilter is infinite. -/
private lemma infinite_of_mem_free_I11_13 {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {x : Set ℕ}
    (hx : x ∈ U) : x.Infinite :=
  ((isFreeFilter_iff _).1 hU).1 x hx

/-- The fibres of a function form an indexed partition of `ω`. -/
private lemma fibre_isIndexedPartition (f : ℕ → ℕ) :
    IsIndexedPartition (fun k => {n | f n = k}) := by
  refine ⟨?_, fun m n hmn => ?_⟩
  · ext n
    simp only [mem_iUnion, mem_ofPred_eq, mem_univ, iff_true]
    exact ⟨f n, rfl⟩
  · ext x
    simp only [mem_inter_iff, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
    intro h1 h2
    exact hmn (h1.symm.trans h2)

/-- Every indexed partition of `ω` is the family of fibres of some function. -/
private lemma exists_fun_of_isIndexedPartition {u : ℕ → Set ℕ} (hu : IsIndexedPartition u) :
    ∃ f : ℕ → ℕ, ∀ k n, n ∈ u k ↔ f n = k := by
  have hcov : ∀ n, ∃ k, n ∈ u k := by
    intro n
    have hn : n ∈ ⋃ k, u k := by
      rw [hu.1]
      exact mem_univ n
    simpa using hn
  choose f hf using hcov
  refine ⟨f, fun k n => ⟨fun hn => ?_, fun hk => ?_⟩⟩
  · by_contra hne
    have hmem : n ∈ u k ∩ u (f n) := ⟨hn, hf n⟩
    rw [hu.2 k (f n) (Ne.symm hne)] at hmem
    simp at hmem
  · rw [← hk]
    exact hf n

/-- The sufficiency half of 11.13(a), with the finite-to-one alternative. -/
private lemma isPPoint_of_forall (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U)
    (h : ∀ f : ℕ → ℕ, ∃ x ∈ U, (∃ c : ℕ, ∀ n ∈ x, f n = c) ∨ IsFiniteToOneOn f x) :
    IsPPointUltrafilter U := by
  unfold IsPPointUltrafilter
  refine ⟨hU, fun u hu => ?_⟩
  obtain ⟨f, hf⟩ := exists_fun_of_isIndexedPartition hu
  obtain ⟨x, hxU, hx⟩ := h f
  rcases hx with ⟨c, hc⟩ | hfin
  · have hsub : x ⊆ u c := fun n hn => (hf c n).2 (hc n hn)
    have huc : u c ∈ U := Filter.mem_of_superset hxU hsub
    refine Or.inl ⟨c, huc, fun m hm => ?_⟩
    by_contra hne
    have hmem : u m ∩ u c ∈ U := Filter.inter_mem hm huc
    rw [hu.2 m c hne] at hmem
    exact (Set.finite_empty.not_infinite) (infinite_of_mem_free_I11_13 hU hmem)
  · refine Or.inr ⟨x, hxU, fun k => ?_⟩
    exact (hfin k).subset (fun n hn => ⟨hn.1, (hf k n).1 hn.2⟩)

/-- The sufficiency half of 11.13(b). -/
private lemma isQPoint_of_forall (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U)
    (h : ∀ f : ℕ → ℕ, IsFiniteToOne f → ∃ x ∈ U, Set.InjOn f x) :
    IsQPointUltrafilter U := by
  unfold IsQPointUltrafilter
  refine ⟨hU, fun u hu hfin => ?_⟩
  obtain ⟨f, hf⟩ := exists_fun_of_isIndexedPartition hu
  have hfibre : ∀ k, {n | f n = k} = u k := fun k => Set.ext fun n => (hf k n).symm
  have hfin' : IsFiniteToOne f := fun k => by
    rw [hfibre k]
    exact hfin k
  obtain ⟨x, hxU, hinj⟩ := h f hfin'
  refine ⟨x, hxU, fun n => ?_⟩
  intro a ha b hb
  apply hinj ha.1 hb.1
  rw [(hf n a).1 ha.2, (hf n b).1 hb.2]

/-- The colour of a pair `{a, b}` with `a ≠ b` is `0` exactly when `f` takes the same value on both. -/
private lemma pairColour_eq_zero_iff (f : ℕ → ℕ) {a b : ℕ} (hab : a ≠ b) :
    (if ((({a, b} : Finset ℕ)).image f).card < ({a, b} : Finset ℕ).card then (0 : Fin 2) else 1) = 0 ↔
      f a = f b := by
  rw [Finset.card_pair hab]
  by_cases h : f a = f b
  · simp [Finset.image_insert, h]
  · simp [Finset.image_insert, Finset.card_pair h, h]

/-- Halbeisen 11.13(a). A free ultrafilter `U` on `ω` is a P-point exactly when every map `f : ω → ω` becomes
constant or finite-to-one on some member of `U`. -/
theorem isPPointUltrafilter_iff_exists_const_or_finiteToOneOn (U : Ultrafilter ℕ)
    (hU : IsFreeUltrafilter U) :
    IsPPointUltrafilter U ↔
      ∀ f : ℕ → ℕ, ∃ x ∈ U, (∃ c : ℕ, ∀ n ∈ x, f n = c) ∨ IsFiniteToOneOn f x := by
  refine ⟨fun hP f => ?_, isPPoint_of_forall U hU⟩
  obtain ⟨-, hPart⟩ := hP
  rcases hPart (fun k => {n | f n = k}) (fibre_isIndexedPartition f) with
    ⟨c, hc, -⟩ | ⟨x, hxU, hfin⟩
  · exact ⟨{n | f n = c}, hc, Or.inl ⟨c, fun n hn => hn⟩⟩
  · exact ⟨x, hxU, Or.inr fun k => (hfin k).subset fun n hn => ⟨hn.1, hn.2⟩⟩

/-- Halbeisen 11.13(b). A free ultrafilter `U` on `ω` is a Q-point exactly when each finite-to-one map
`f : ω → ω` is injective on some member of `U`. -/
theorem isQPointUltrafilter_iff_exists_injOn_of_finiteToOne (U : Ultrafilter ℕ)
    (hU : IsFreeUltrafilter U) :
    IsQPointUltrafilter U ↔
      ∀ f : ℕ → ℕ, IsFiniteToOne f → ∃ x ∈ U, Set.InjOn f x := by
  refine ⟨fun hQ f hf => ?_, isQPoint_of_forall U hU⟩
  obtain ⟨-, hQPart⟩ := hQ
  obtain ⟨x, hxU, hx⟩ := hQPart (fun k => {n | f n = k}) (fibre_isIndexedPartition f) hf
  refine ⟨x, hxU, fun a ha b hb hab => ?_⟩
  exact hx (f a) ⟨ha, rfl⟩ ⟨hb, hab.symm⟩

/-- Halbeisen 11.13(c). A free ultrafilter `U` on `ω` is Ramsey exactly when every map `f : ω → ω` becomes
constant or injective on some member of `U`. -/
theorem isRamseyUltrafilter_iff_exists_const_or_injOn (U : Ultrafilter ℕ)
    (hU : IsFreeUltrafilter U) :
    IsRamseyUltrafilter U ↔
      ∀ f : ℕ → ℕ, ∃ x ∈ U, (∃ c : ℕ, ∀ n ∈ x, f n = c) ∨ Set.InjOn f x := by
  refine ⟨fun hR f => ?_, fun h => ?_⟩
  · obtain ⟨-, hRam⟩ := hR
    -- Colour a pair by whether `f` separates its two points.
    let col : Finset ℕ → Fin 2 := fun s => if (s.image f).card < s.card then 0 else 1
    obtain ⟨x, hxU, c, hc⟩ := hRam col
    have hpair : ∀ {a b : ℕ}, a ∈ x → b ∈ x → a ≠ b → col {a, b} = c := by
      intro a b ha hb hab
      refine hc {a, b} ?_
      show (({a, b} : Finset ℕ) : Set ℕ) ⊆ x ∧ ({a, b} : Finset ℕ).card = 2
      refine ⟨?_, Finset.card_pair hab⟩
      intro y hy
      rw [Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton] at hy
      rcases hy with rfl | rfl
      · exact ha
      · exact hb
    have key : ∀ {a b : ℕ}, a ≠ b → (col {a, b} = 0 ↔ f a = f b) :=
      fun hab => pairColour_eq_zero_iff f hab
    by_cases hc0 : c = 0
    · obtain ⟨n0, hn0⟩ := (infinite_of_mem_free_I11_13 hU hxU).nonempty
      refine ⟨x, hxU, Or.inl ⟨f n0, fun n hn => ?_⟩⟩
      by_cases hn0' : n = n0
      · rw [hn0']
      · have h1 : col {n0, n} = 0 := by
          rw [hpair hn0 hn (Ne.symm hn0'), hc0]
        exact ((key (Ne.symm hn0')).1 h1).symm
    · refine ⟨x, hxU, Or.inr fun a ha b hb hab => ?_⟩
      by_contra hne
      have h1 : col {a, b} = c := hpair ha hb hne
      have h2 : col {a, b} = 0 := (key hne).2 hab
      exact hc0 (h1.symm.trans h2)
  · have hP : IsPPointUltrafilter U := by
      refine isPPoint_of_forall U hU fun f => ?_
      obtain ⟨x, hxU, hx⟩ := h f
      refine ⟨x, hxU, ?_⟩
      rcases hx with ⟨c, hc⟩ | hinj
      · exact Or.inl ⟨c, hc⟩
      · refine Or.inr fun k => ?_
        apply Set.Subsingleton.finite
        rintro a ⟨ha1, ha2⟩ b ⟨hb1, hb2⟩
        exact hinj ha1 hb1 (ha2.trans hb2.symm)
    have hQ : IsQPointUltrafilter U := by
      refine isQPoint_of_forall U hU fun f hf => ?_
      obtain ⟨x, hxU, hx⟩ := h f
      rcases hx with ⟨c, hc⟩ | hinj
      · exfalso
        have hsub : x ⊆ {n | f n = c} := fun n hn => hc n hn
        exact infinite_of_mem_free_I11_13 hU hxU ((hf c).subset hsub)
      · exact ⟨x, hxU, hinj⟩
    exact (isRamseyUltrafilter_iff_pPoint_and_qPoint U).2 ⟨hP, hQ⟩

end Halbeisen

end I11_13

section I11_14

/-!
## Halbeisen 11.14: the increasing enumerations of an ultrafilter

The item concerns the family of increasing enumerations `f_x`, for `x` ranging over the members of an
ultrafilter `U` on `ω`. Part (a) says that for a free ultrafilter this family is unbounded (no single
function eventually dominates all of its members). Part (b) says that for a Q-point this family is
dominating (every function is eventually dominated by one of its members). Both are stated for the
glossary predicates `IsFreeUltrafilter`, `IsQPointUltrafilter`, `IsUnboundedFamily` and `IsDominatingFamily`,
with the family written as `incEnum '' {x | x ∈ U}`. Freeness is part of each hypothesis, so every member
`x` of `U` is infinite and `incEnum x` is the book's `f_x`; no separate infiniteness hypothesis is stated.
The preamble's "free family `U ⊆ [ω]^ω`" is carried by these hypotheses. No claim of the item is deferred.

The proofs cut `ω` into consecutive finite blocks at cut points that grow faster than the given function.
In part (a) the two complementary unions of alternate blocks are the sets whose enumerations escape the
function; a counting bound on the members below each cut point gives the escape. In part (b) the blocks
form a partition into finite pieces, and the Q-point property yields a member of `U` meeting each piece in
at most one point, which forces the enumeration of that member above the cut points.
-/

namespace Halbeisen

open Set

/-! ### Counting and enumerations -/

/-- If every member of `p` below `M` lies below `N`, then `p` has at most `N` members below `M`. -/
private lemma count_le_of_forall_lt {p : ℕ → Prop} [DecidablePred p] {M N : ℕ}
    (h : ∀ n, n < M → p n → n < N) : Nat.count p M ≤ N := by
  rw [Nat.count_eq_card_filter_range]
  refine le_trans (Finset.card_le_card ?_) (Finset.card_range N).le
  intro n hn
  simp only [Finset.mem_filter, Finset.mem_range] at hn ⊢
  exact h n hn.1 hn.2

open scoped Classical in
/-- An infinite set `z` has its `j`-th element at least `M` as soon as at most `j` of its members lie below
`M`. -/
private lemma le_incEnum_of_count {z : Set ℕ} (hz : z.Infinite) (M j : ℕ)
    (h : Nat.count (· ∈ z) M ≤ j) : M ≤ incEnum z j := by
  by_contra hlt
  rw [not_le] at hlt
  have hmem : incEnum z j ∈ z := Nat.nth_mem_of_infinite (p := fun x => x ∈ z) hz j
  have hcount : Nat.count (· ∈ z) (incEnum z j) = j := Nat.count_nth_of_infinite (p := fun x => x ∈ z) hz j
  have h1 : Nat.count (· ∈ z) (incEnum z j + 1) = j + 1 := by
    rw [Nat.count_succ, hcount]
    simp [hmem]
  have h2 : Nat.count (· ∈ z) (incEnum z j + 1) ≤ Nat.count (· ∈ z) M :=
    Nat.count_monotone (p := fun x => x ∈ z) (Nat.succ_le_of_lt hlt)
  omega

/-- Membership of an infinite set in a free ultrafilter. -/
private lemma infinite_of_free {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {z : Set ℕ} (hz : z ∈ U) :
    z.Infinite :=
  ((isFreeFilter_iff (U : Filter ℕ)).1 hU).1 z hz

/-! ### Part (a): the cut points and the two complementary block unions -/

/-- The cut points of part (a): `blk f 0 = 0` and `blk f (k + 1) = blk f k + f (blk f k) + 1`. The extra `+ 1`
makes the cut points strictly increasing, so every block is nonempty. -/
private def blk_I11_14 (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => blk_I11_14 f k + f (blk_I11_14 f k) + 1

private lemma blk_succ (f : ℕ → ℕ) (k : ℕ) : blk_I11_14 f (k + 1) = blk_I11_14 f k + f (blk_I11_14 f k) + 1 := rfl

private lemma blk_strictMono_I11_14 (f : ℕ → ℕ) : StrictMono (blk_I11_14 f) :=
  strictMono_nat_of_lt_succ fun k => by rw [blk_succ]; omega

/-- Two blocks with distinct indices are disjoint. -/
private lemma not_mem_both_blocks (f : ℕ → ℕ) {k k' n : ℕ} (hne : k' ≠ k)
    (h1 : blk_I11_14 f k' ≤ n) (h2 : n < blk_I11_14 f (k' + 1)) (h3 : blk_I11_14 f k ≤ n) (h4 : n < blk_I11_14 f (k + 1)) :
    False := by
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have := (blk_strictMono_I11_14 f).monotone (show k' + 1 ≤ k by omega)
    omega
  · have := (blk_strictMono_I11_14 f).monotone (show k + 1 ≤ k' by omega)
    omega

/-- The union of the blocks with even index. -/
private def evenBlocks (f : ℕ → ℕ) : Set ℕ :=
  {n | ∃ k, Even k ∧ blk_I11_14 f k ≤ n ∧ n < blk_I11_14 f (k + 1)}

private lemma mem_evenBlocks_of_even (f : ℕ → ℕ) {k : ℕ} (hk : Even k) {n : ℕ}
    (h1 : blk_I11_14 f k ≤ n) (h2 : n < blk_I11_14 f (k + 1)) : n ∈ evenBlocks f :=
  ⟨k, hk, h1, h2⟩

private lemma not_mem_evenBlocks_of_odd (f : ℕ → ℕ) {k : ℕ} (hk : ¬ Even k) {n : ℕ}
    (h1 : blk_I11_14 f k ≤ n) (h2 : n < blk_I11_14 f (k + 1)) : n ∉ evenBlocks f := by
  rintro ⟨k', hk', h1', h2'⟩
  exact not_mem_both_blocks f (fun h => hk (by rw [← h]; exact hk')) h1' h2' h1 h2

open scoped Classical in
/-- A block of cut points omitted by an infinite set `z` forces `f (blk f k) < incEnum z (blk f k)`. -/
private lemma lt_incEnum_of_block_missed (f : ℕ → ℕ) {z : Set ℕ} (hz : z.Infinite) (k : ℕ)
    (hk : ∀ n, blk_I11_14 f k ≤ n → n < blk_I11_14 f (k + 1) → n ∉ z) :
    f (blk_I11_14 f k) < incEnum z (blk_I11_14 f k) := by
  have hc : Nat.count (· ∈ z) (blk_I11_14 f (k + 1)) ≤ blk_I11_14 f k :=
    count_le_of_forall_lt fun n hn hnz => by
      by_contra hcon
      exact hk n (not_lt.1 hcon) hn hnz
  have := le_incEnum_of_count hz (blk_I11_14 f (k + 1)) (blk_I11_14 f k) hc
  rw [blk_succ] at this
  omega

/-- Halbeisen 11.14 (a). If `U` is a free ultrafilter on `ω`, then the family `{f_x : x ∈ U}` of increasing
enumerations of its members is unbounded in `ω^ω`. -/
theorem incEnum_unbounded_of_free_ultrafilter (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    IsUnboundedFamily (incEnum '' {x : Set ℕ | x ∈ U}) := by
  intro f
  classical
  have key : ∃ z ∈ U, ∀ N, ∃ k, N ≤ k ∧ ∀ n, blk_I11_14 f k ≤ n → n < blk_I11_14 f (k + 1) → n ∉ z := by
    rcases U.mem_or_compl_mem (evenBlocks f) with h | h
    · refine ⟨evenBlocks f, h, fun N => ⟨2 * N + 1, by omega, ?_⟩⟩
      have hodd : ¬ Even (2 * N + 1) := by
        rw [Nat.even_add_one, not_not]
        exact even_two_mul N
      intro n h1 h2
      exact not_mem_evenBlocks_of_odd f hodd h1 h2
    · refine ⟨(evenBlocks f)ᶜ, h, fun N => ⟨2 * N, by omega, ?_⟩⟩
      intro n h1 h2 hn
      exact absurd (mem_evenBlocks_of_even f (even_two_mul N) h1 h2) hn
  obtain ⟨z, hzU, hz⟩ := key
  refine ⟨incEnum z, ⟨z, hzU, rfl⟩, ?_⟩
  rintro ⟨N₀, hN₀⟩
  obtain ⟨k, hk, hmiss⟩ := hz N₀
  have hlt := lt_incEnum_of_block_missed f (infinite_of_free hU hzU) k hmiss
  have hle : N₀ ≤ blk_I11_14 f k := le_trans hk ((blk_strictMono_I11_14 f).id_le k)
  have := hN₀ (blk_I11_14 f k) hle
  omega

/-! ### Part (b): a partition into finite intervals -/

/-- The majorant of part (b): `Fsum f n = ∑_{i ≤ n+1} (f i + 1)`. It is strictly increasing and exceeds `f (n + 1)`. -/
private def Fsum (f : ℕ → ℕ) (n : ℕ) : ℕ := ∑ i ∈ Finset.range (n + 2), (f i + 1)

private lemma Fsum_succ (f : ℕ → ℕ) (n : ℕ) : Fsum f (n + 1) = Fsum f n + (f (n + 2) + 1) := by
  unfold Fsum
  rw [show n + 1 + 2 = (n + 2) + 1 by omega, Finset.sum_range_succ]

private lemma succ_lt_Fsum (f : ℕ → ℕ) (n : ℕ) : f (n + 1) < Fsum f n := by
  have h : f (n + 1) + 1 ≤ Fsum f n :=
    Finset.single_le_sum (f := fun i => f i + 1) (fun i _ => Nat.zero_le _)
      (Finset.mem_range.2 (show n + 1 < n + 2 by omega))
  omega

/-- The cut points of part (b): `bdry f 0 = 0` and `bdry f (m + 1) = Fsum f m + 1`. -/
private def bdry (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | m + 1 => Fsum f m + 1

private lemma bdry_strictMono (f : ℕ → ℕ) : StrictMono (bdry f) := by
  refine strictMono_nat_of_lt_succ fun m => ?_
  cases m with
  | zero =>
    show 0 < Fsum f 0 + 1
    omega
  | succ m =>
    show Fsum f m + 1 < Fsum f (m + 1) + 1
    rw [Fsum_succ]
    omega

/-- For each `n` some piece `[b m, b (m + 1))` of a strictly increasing cut sequence starting at `0`
contains `n`. -/
private lemma exists_piece_I11_14 (b : ℕ → ℕ) (hb : StrictMono b) (h0 : b 0 = 0) (n : ℕ) :
    ∃ m, b m ≤ n ∧ n < b (m + 1) := by
  classical
  have hex : ∃ m, n < b m := ⟨n + 1, lt_of_lt_of_le (Nat.lt_succ_self n) (hb.id_le (n + 1))⟩
  have hspec := Nat.find_spec hex
  have hpos : Nat.find hex ≠ 0 := by
    intro h
    rw [h, h0] at hspec
    omega
  obtain ⟨m, hm⟩ : ∃ m, Nat.find hex = m + 1 := ⟨Nat.find hex - 1, by omega⟩
  refine ⟨m, ?_, ?_⟩
  · have hmin := Nat.find_min hex (show m < Nat.find hex by omega)
    exact not_lt.1 hmin
  · rw [← hm]
    exact hspec

/-- The pieces `[b m, b (m + 1))` of a strictly increasing cut sequence starting at `0` form an indexed
partition of `ω`. -/
private lemma isIndexedPartition_Ico (b : ℕ → ℕ) (hb : StrictMono b) (h0 : b 0 = 0) :
    IsIndexedPartition (fun m => Set.Ico (b m) (b (m + 1))) := by
  unfold IsIndexedPartition
  refine ⟨Set.eq_univ_of_forall fun n => ?_, fun m n hne => ?_⟩
  · obtain ⟨m, h1, h2⟩ := exists_piece_I11_14 b hb h0 n
    exact Set.mem_iUnion.2 ⟨m, Set.mem_Ico.2 ⟨h1, h2⟩⟩
  · refine Set.eq_empty_iff_forall_notMem.2 fun p hp => ?_
    have h1 := Set.mem_Ico.1 hp.1
    have h2 := Set.mem_Ico.1 hp.2
    rcases lt_or_gt_of_ne hne with h | h
    · have := hb.monotone (show m + 1 ≤ n by omega)
      omega
    · have := hb.monotone (show n + 1 ≤ m by omega)
      omega

open scoped Classical in
/-- Adding one interval, which contains at most one member of `z`, raises the count by at most one. -/
private lemma count_le_succ (z : Set ℕ) {a c : ℕ} (hac : a ≤ c)
    (hsub : (z ∩ Set.Ico a c).Subsingleton) :
    Nat.count (· ∈ z) c ≤ Nat.count (· ∈ z) a + 1 := by
  have hsplit : Finset.range c = Finset.range a ∪ Finset.Ico a c := by
    ext i
    simp only [Finset.mem_range, Finset.mem_union, Finset.mem_Ico]
    omega
  simp only [Nat.count_eq_card_filter_range]
  rw [hsplit, Finset.filter_union]
  have h1 := Finset.card_union_le (Finset.filter (fun x => x ∈ z) (Finset.range a))
    (Finset.filter (fun x => x ∈ z) (Finset.Ico a c))
  have h2 : (Finset.filter (fun x => x ∈ z) (Finset.Ico a c)).card ≤ 1 := by
    rw [Finset.card_le_one]
    intro i hi j hj
    simp only [Finset.mem_filter, Finset.mem_Ico] at hi hj
    exact hsub (Set.mem_inter hi.2 (Set.mem_Ico.2 hi.1)) (Set.mem_inter hj.2 (Set.mem_Ico.2 hj.1))
  omega

/-- Halbeisen 11.14 (b). If `U` is a Q-point on `ω`, then the family `{f_x : x ∈ U}` of increasing
enumerations of its members is dominating in `ω^ω`. -/
theorem incEnum_dominating_of_qPoint_ultrafilter (U : Ultrafilter ℕ) (hU : IsQPointUltrafilter U) :
    IsDominatingFamily (incEnum '' {x : Set ℕ | x ∈ U}) := by
  intro f
  classical
  have hpart := isIndexedPartition_Ico (bdry f) (bdry_strictMono f) rfl
  obtain ⟨z, hzU, hzsub⟩ := hU.2 (fun m => Set.Ico (bdry f m) (bdry f (m + 1)))
    hpart (fun m => Set.finite_Ico _ _)
  have hsub : ∀ m, (z ∩ Set.Ico (bdry f m) (bdry f (m + 1))).Subsingleton := hzsub
  have hz : z.Infinite := infinite_of_free hU.1 hzU
  have hcnt : ∀ j, Nat.count (· ∈ z) (bdry f j) ≤ j := by
    intro j
    induction j with
    | zero => simp [bdry]
    | succ m ih =>
      have hle : bdry f m ≤ bdry f (m + 1) := (bdry_strictMono f).monotone (Nat.le_succ m)
      have := count_le_succ z hle (hsub m)
      omega
  refine ⟨incEnum z, ⟨z, hzU, rfl⟩, ?_⟩
  unfold EventuallyLT
  refine ⟨1, fun k hk => ?_⟩
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
  have h1 : bdry f (m + 1) ≤ incEnum z (m + 1) := le_incEnum_of_count hz _ _ (hcnt (m + 1))
  have h2 : f (m + 1) < Fsum f m := succ_lt_Fsum f m
  have h3 : bdry f (m + 1) = Fsum f m + 1 := rfl
  omega

end Halbeisen

end I11_14

section I11_15

/-!
## Halbeisen 11.15: the dominating number and P-points

The item says that the dominating number equals the continuum exactly when every free filter on a countable
set, generated by fewer than continuum many sets, extends to a P-point on that set; and that the equality
yields a P-point on ω. The glossary's P-point predicate `IsPPointUltrafilter` is stated only on ω, while the
first clause quantifies over arbitrary countable sets, so the file gives generic copies `IsFreeFilterOn` and
`IsPPointOn` (marked LOCAL DEF, same clauses as the glossary) for filters and ultrafilters on an arbitrary
type. The universe of the countable set is free; the generated family is compared with the continuum by
`Cardinal.lift`. The "in particular" clause is a separate theorem about ω.

Nothing of the item is deferred. The forward direction builds the P-point by a transfinite recursion of
length the continuum, with one pseudo-intersection step for each countable family of sets, after a bijection
reduces the countable set to `ℕ`. The converse direction builds, from a dominating family of fewer than
continuum functions, a free filter generated by fewer than continuum sets that no P-point can extend
without contradicting the family's dominance. The "in particular" clause is the case of the countable set `ℕ`
with the cofinite filter.
-/

namespace Halbeisen

open Set
open scoped Cardinal

universe u

-- LOCAL DEF
/-- Halbeisen 11.15 (local form of the free filter notion, for an arbitrary type). A filter is free when all
its members are infinite and it contains every cofinite set. Same clauses as the glossary's `IsFreeFilter`,
stated for an arbitrary type. -/
def IsFreeFilterOn {α : Type u} (F : Filter α) : Prop :=
  (∀ x ∈ F, x.Infinite) ∧ F ≤ Filter.cofinite

-- LOCAL DEF
/-- Halbeisen 11.15 (local form of the P-point notion, for an arbitrary type). A free ultrafilter is a P-point
when for every partition of the type into countably many pieces, either one piece lies in the ultrafilter, or
some member of the ultrafilter meets every piece in a finite set. Same clauses as the glossary's
`IsPPointUltrafilter`, stated for an arbitrary type. -/
def IsPPointOn {α : Type u} (U : Ultrafilter α) : Prop :=
  IsFreeFilterOn (U : Filter α) ∧
    ∀ w : ℕ → Set α, ((⋃ n, w n) = Set.univ ∧ ∀ m n, m ≠ n → w m ∩ w n = ∅) →
      ((∃! n, w n ∈ (U : Filter α)) ∨ ∃ x ∈ (U : Filter α), ∀ n, (x ∩ w n).Finite)

/-! ### Auxiliary material for the proof of the equivalence

Everything below is private. The construction works on `ℕ`; the general countable type is reduced to it by a
bijection. -/

/-- The hypothesis on dominating families used in the forward direction: a family of fewer than continuum
many functions is never dominating. -/
private abbrev HndT : Prop :=
  ∀ D : Set (ℕ → ℕ), #D < Cardinal.continuum.{0} → ∃ f : ℕ → ℕ, ∀ g ∈ D, ¬ EventuallyLT f g

/-- The finite intersections of members of a family. -/
private def gstar (G : Set (Set ℕ)) : Set (Set ℕ) :=
  {w | ∃ t : Set (Set ℕ), t.Finite ∧ t ⊆ G ∧ w = ⋂₀ t}

private lemma card_gstar_lt (G : Set (Set ℕ)) (hG : #G < Cardinal.continuum.{0}) :
    #(gstar G) < Cardinal.continuum.{0} := by
  have hfin : #(Finset G) < Cardinal.continuum.{0} := by
    by_cases hi : Finite G
    · have : Finite (Finset G) := inferInstance
      exact (Cardinal.lt_aleph0_of_finite _).trans_le Cardinal.aleph0_le_continuum
    · have : Infinite G := not_finite_iff_infinite.mp hi
      rw [Cardinal.mk_finset_of_infinite]
      exact hG
  refine lt_of_le_of_lt ?_ hfin
  let Φ : Finset G → gstar G := fun T =>
    ⟨⋂₀ ((Subtype.val : G → Set ℕ) '' (T : Set G)),
      ⟨(Subtype.val : G → Set ℕ) '' (T : Set G), T.finite_toSet.image _,
        by rintro _ ⟨g, _, rfl⟩; exact g.2, rfl⟩⟩
  have hΦ : Function.Surjective Φ := by
    rintro ⟨w, t, ht, htG, rfl⟩
    have hS : ((Subtype.val : G → Set ℕ) ⁻¹' t : Set G).Finite :=
      Set.Finite.preimage Subtype.val_injective.injOn ht
    refine ⟨hS.toFinset, Subtype.ext ?_⟩
    show ⋂₀ ((Subtype.val : G → Set ℕ) '' ((hS.toFinset : Finset G) : Set G)) = ⋂₀ t
    rw [Set.Finite.coe_toFinset, Subtype.image_preimage_coe, Set.inter_eq_right.mpr htG]
  exact Cardinal.mk_le_of_surjective hΦ

/-- The pseudo-intersection lemma (Halbeisen's Claim in 11.15). Let `F` be a free filter generated by fewer than
continuum many sets, and suppose that no family of fewer than continuum functions is dominating. Then every
sequence `s` of members of `F` has a pseudo-intersection `x` that meets every member of `F` in an infinite set.
The proof takes the members `Y n` of `F` that are finite intersections of the first `n + 1` sets, the functions
`g_w n = min (w ∩ Y n)` for the finite intersections `w`, and a function `f` not dominated by any of them. -/
private lemma claim_pseudo (G : Set (Set ℕ)) (hG : #G < Cardinal.continuum.{0})
    (hF : ∀ s ∈ Filter.generate G, s.Infinite)
    (hcof : ∀ s : Set ℕ, sᶜ.Finite → s ∈ Filter.generate G)
    (hnd : HndT) (s : ℕ → Set ℕ) (hs : ∀ n, s n ∈ Filter.generate G) :
    ∃ x : Set ℕ, (∀ n, (x \ s n).Finite) ∧ ∀ y ∈ Filter.generate G, (x ∩ y).Infinite := by
  let Y : ℕ → Set ℕ := fun n => ⋂ k ∈ Set.Iic n, s k
  have hY : ∀ n, Y n ∈ Filter.generate G := fun n =>
    (Filter.biInter_mem (Set.finite_Iic n)).2 (fun k _ => hs k)
  have hgstar_mem : ∀ w ∈ gstar G, w ∈ Filter.generate G := by
    rintro w ⟨t, ht, htG, rfl⟩
    exact (Filter.sInter_mem ht).2 (fun U hU => Filter.GenerateSets.basic (htG hU))
  have hgne : ∀ w ∈ gstar G, ∀ n, (w ∩ Y n).Nonempty := by
    intro w hw n
    exact (hF _ (Filter.inter_mem (hgstar_mem w hw) (hY n))).nonempty
  let g : Set ℕ → ℕ → ℕ := fun w n => sInf (w ∩ Y n)
  obtain ⟨f, hf⟩ := hnd ((fun w => g w) '' gstar G)
    (lt_of_le_of_lt Cardinal.mk_image_le (card_gstar_lt G hG))
  have hex : ∀ w ∈ gstar G, ∃ n, g w n ≤ f n := by
    intro w hw
    by_contra hcon
    push Not at hcon
    exact hf (g w) ⟨w, hw, rfl⟩ ⟨0, fun k _ => hcon k⟩
  refine ⟨⋃ n, Y n ∩ {p | p ≤ f n}, ?_, ?_⟩
  · intro m
    refine (Set.Finite.biUnion (Set.finite_Iio m) (fun k _ => Set.finite_Iic (f k))).subset ?_
    rintro p ⟨hp, hpm⟩
    obtain ⟨k, hk⟩ := Set.mem_iUnion.1 hp
    rcases lt_or_ge k m with hkm | hkm
    · exact Set.mem_biUnion (show k ∈ Set.Iio m from hkm) (show p ∈ Set.Iic (f k) from hk.2)
    · exact absurd ((Set.biInter_subset_of_mem (show m ∈ Set.Iic k from hkm)) hk.1) hpm
  · intro y hy
    apply Set.infinite_of_not_bddAbove
    rintro ⟨M, hM⟩
    have hz : y ∩ Set.Ioi M ∈ Filter.generate G :=
      Filter.inter_mem hy (hcof _ (by rw [Set.compl_Ioi]; exact Set.finite_Iic M))
    obtain ⟨t, htG, ht, hsub⟩ := Filter.mem_generate_iff.1 hz
    have hw : (⋂₀ t) ∈ gstar G := ⟨t, ht, htG, rfl⟩
    obtain ⟨n, hn⟩ := hex _ hw
    have hp := Nat.sInf_mem (hgne _ hw n)
    have hpz : sInf ((⋂₀ t) ∩ Y n) ∈ y ∩ Set.Ioi M := hsub hp.1
    have hpx : sInf ((⋂₀ t) ∩ Y n) ∈ ⋃ n, Y n ∩ {p | p ≤ f n} :=
      Set.mem_iUnion.2 ⟨n, hp.2, hn⟩
    have hle := hM ⟨hpx, hpz.1⟩
    exact absurd hpz.2 (not_lt.2 hle)

private lemma gen_mono {α : Type*} {A B : Set (Set α)} (h : A ⊆ B) {s : Set α}
    (hs : s ∈ Filter.generate A) : s ∈ Filter.generate B := by
  obtain ⟨t, ht, hfin, hsub⟩ := Filter.mem_generate_iff.1 hs
  exact Filter.mem_generate_iff.2 ⟨t, ht.trans h, hfin, hsub⟩

/-- The transfinite construction's firing condition for a generating family `Gs` and a sequence `σ`. -/
private abbrev PCond (Gs : Set (Set ℕ)) (σ : ℕ → Set ℕ) : Prop :=
  #Gs < Cardinal.continuum.{0} ∧ (∀ s ∈ Filter.generate Gs, s.Infinite) ∧
    (∀ s : Set ℕ, sᶜ.Finite → s ∈ Filter.generate Gs) ∧ ∀ n, σ n ∈ Gs

open Classical in
/-- The step of the construction: when the firing condition holds, a pseudo-intersection of the sequence `σ`
that meets every member of the generated filter infinitely; otherwise the whole space. -/
private noncomputable def pickX (hnd : HndT) (Gs : Set (Set ℕ)) (σ : ℕ → Set ℕ) : Set ℕ :=
  if h : PCond Gs σ then
    Classical.choose (claim_pseudo Gs h.1 h.2.1 h.2.2.1 hnd σ
      (fun n => Filter.GenerateSets.basic (h.2.2.2 n)))
  else Set.univ

private lemma pickX_spec (hnd : HndT) (Gs : Set (Set ℕ)) (σ : ℕ → Set ℕ) (h : PCond Gs σ) :
    (∀ n, (pickX hnd Gs σ \ σ n).Finite) ∧ ∀ y ∈ Filter.generate Gs, (pickX hnd Gs σ ∩ y).Infinite := by
  unfold pickX
  split
  · exact Classical.choose_spec (claim_pseudo Gs h.1 h.2.1 h.2.2.1 hnd σ
      (fun n => Filter.GenerateSets.basic (h.2.2.2 n)))
  · exact absurd h (by assumption)

private lemma pickX_univ (hnd : HndT) (Gs : Set (Set ℕ)) (σ : ℕ → Set ℕ) (h : ¬ PCond Gs σ) :
    pickX hnd Gs σ = Set.univ := by
  unfold pickX
  split
  · exact absurd (by assumption) h
  · rfl

/-- The generating family at stage `β`: the members of `G` and the sets chosen before `β`. -/
private def Fam (G : Set (Set ℕ)) (xs : Ordinal.{0} → Set ℕ) (β : Ordinal.{0}) : Set (Set ℕ) :=
  G ∪ {w | ∃ γ, ∃ _ : γ < β, w = xs γ}

/-- The generating family at stage `β` together with the sequence that is offered at that stage. -/
private def Gset (G : Set (Set ℕ)) (E : Ordinal.{0} → ℕ → Set ℕ) (xs : Ordinal.{0} → Set ℕ)
    (β : Ordinal.{0}) : Set (Set ℕ) :=
  Fam G xs β ∪ Set.range (E β)

/-- The transfinite sequence of chosen sets, defined by well-founded recursion on the ordinals. -/
private noncomputable def xsAux (hnd : HndT) (G : Set (Set ℕ)) (E : Ordinal.{0} → ℕ → Set ℕ) :
    Ordinal.{0} → Set ℕ :=
  WellFounded.fix Ordinal.lt_wf (fun β ih =>
    pickX hnd (G ∪ {w | ∃ γ, ∃ h : γ < β, w = ih γ h} ∪ Set.range (E β)) (E β))

private lemma xsAux_spec (hnd : HndT) (G : Set (Set ℕ)) (E : Ordinal.{0} → ℕ → Set ℕ)
    (β : Ordinal.{0}) :
    xsAux hnd G E β = pickX hnd (Gset G E (xsAux hnd G E) β) (E β) := by
  unfold xsAux
  rw [WellFounded.fix_eq]
  rfl

private lemma fam_mono (G : Set (Set ℕ)) (xs : Ordinal.{0} → Set ℕ) {β β' : Ordinal.{0}} (h : β ≤ β') :
    Fam G xs β ⊆ Fam G xs β' := by
  rintro w (hw | ⟨γ, hγ, rfl⟩)
  · exact Or.inl hw
  · exact Or.inr ⟨γ, lt_of_lt_of_le hγ h, rfl⟩

private lemma fam_succ_subset (G : Set (Set ℕ)) (xs : Ordinal.{0} → Set ℕ) (γ : Ordinal.{0}) :
    ∀ w ∈ Fam G xs (Order.succ γ), w ∈ Fam G xs γ ∨ w = xs γ := by
  rintro w (hw | ⟨δ, hδ, rfl⟩)
  · exact Or.inl (Or.inl hw)
  · rcases (Order.lt_succ_iff.1 hδ).lt_or_eq with h | h
    · exact Or.inl (Or.inr ⟨δ, h, rfl⟩)
    · exact Or.inr (congrArg xs h)

/-- Every stage of the recursion generates a free filter (the invariant of the construction). -/
private lemma fam_free (hnd : HndT) (G : Set (Set ℕ)) (E : Ordinal.{0} → ℕ → Set ℕ)
    (hF0 : ∀ s ∈ Filter.generate G, s.Infinite)
    (xs : Ordinal.{0} → Set ℕ) (hxs : ∀ β, xs β = pickX hnd (Gset G E xs β) (E β)) :
    ∀ β, ∀ y ∈ Filter.generate (Fam G xs β), y.Infinite := by
  intro β
  induction β using WellFoundedLT.induction with
  | ind β ih =>
    rcases Ordinal.zero_or_succ_or_isSuccLimit β with rfl | ⟨γ, rfl⟩ | hlim
    · intro y hy
      have hsub : Fam G xs 0 ⊆ G := by
        rintro w (hw | ⟨δ, hδ, _⟩)
        · exact hw
        · exact absurd hδ (not_lt_of_ge zero_le)
      exact hF0 y (gen_mono hsub hy)
    · -- successor stage: one new set `x = xs γ`, which meets every member of the earlier filter infinitely
      have hstep : ∀ z ∈ Filter.generate (Fam G xs γ), (xs γ ∩ z).Infinite := by
        intro z hz
        by_cases hP : PCond (Gset G E xs γ) (E γ)
        · have hPz := (pickX_spec hnd _ _ hP).2 z (gen_mono (fun w hw => Or.inl hw) hz)
          rw [hxs γ]
          exact hPz
        · rw [hxs γ, pickX_univ hnd _ _ hP, Set.univ_inter]
          exact ih γ (Order.lt_succ γ) z hz
      intro y hy
      obtain ⟨t, htF, htfin, hsub⟩ := Filter.mem_generate_iff.1 hy
      by_cases hx : xs γ ∈ t
      · have hA : ∀ U ∈ t \ {xs γ}, U ∈ Fam G xs γ := by
          rintro U ⟨hU, hUx⟩
          rcases fam_succ_subset G xs γ U (htF hU) with h | h
          · exact h
          · exact absurd h hUx
        have hz : ⋂₀ (t \ {xs γ}) ∈ Filter.generate (Fam G xs γ) :=
          (Filter.sInter_mem (htfin.sdiff)).2 (fun U hU => Filter.GenerateSets.basic (hA U hU))
        have hxz := hstep _ hz
        have hxt : xs γ ∩ ⋂₀ (t \ {xs γ}) ⊆ ⋂₀ t := by
          rintro p ⟨hpx, hpz⟩ s hs
          by_cases hsx : s = xs γ
          · rw [hsx]; exact hpx
          · exact hpz s ⟨hs, hsx⟩
        exact (hxz.mono (hxt.trans hsub)).mono (fun _ h => h)
      · have hA : ∀ U ∈ t, U ∈ Fam G xs γ := by
          intro U hU
          rcases fam_succ_subset G xs γ U (htF hU) with h | h
          · exact h
          · exact absurd (h ▸ hU) hx
        have hz : ⋂₀ t ∈ Filter.generate (Fam G xs γ) :=
          (Filter.sInter_mem htfin).2 (fun U hU => Filter.GenerateSets.basic (hA U hU))
        exact (ih γ (Order.lt_succ γ) _ hz).mono hsub
    · -- limit stage: a finite part of the family lies in an earlier stage
      have hpos : (0 : Ordinal.{0}) < β := hlim.pos
      have hbelow : ∀ a ∈ Fam G xs β, ∃ δ < β, a ∈ Fam G xs δ := by
        rintro a (ha | ⟨δ, hδ, rfl⟩)
        · exact ⟨0, hpos, Or.inl ha⟩
        · exact ⟨Order.succ δ, hlim.succ_lt hδ, Or.inr ⟨δ, Order.lt_succ δ, rfl⟩⟩
      have key : ∀ t : Set (Set ℕ), t.Finite → t ⊆ Fam G xs β → ∃ γ < β, t ⊆ Fam G xs γ := by
        intro t ht
        induction t, ht using Set.Finite.induction_on with
        | empty => intro _; exact ⟨0, hpos, fun _ h => absurd h (Set.notMem_empty _)⟩
        | @insert a s has hs IH =>
          intro hsub
          obtain ⟨γ₁, hγ₁, hs₁⟩ := IH (fun u hu => hsub (Set.mem_insert_of_mem a hu))
          obtain ⟨δ, hδ, ha₁⟩ := hbelow a (hsub (Set.mem_insert a s))
          refine ⟨max γ₁ δ, max_lt hγ₁ hδ, ?_⟩
          intro u hu
          rcases hu with rfl | hu
          · exact fam_mono G xs (le_max_right _ _) ha₁
          · exact fam_mono G xs (le_max_left _ _) (hs₁ hu)
      intro y hy
      obtain ⟨t, htF, htfin, hsub⟩ := Filter.mem_generate_iff.1 hy
      obtain ⟨γ, hγ, htγ⟩ := key t htfin htF
      have hz : ⋂₀ t ∈ Filter.generate (Fam G xs γ) :=
        (Filter.sInter_mem htfin).2 (fun U hU => Filter.GenerateSets.basic (htγ hU))
      exact (ih γ hγ _ hz).mono hsub

/-- The generating families of the construction stay below the continuum for stages below its ordinal. -/
private lemma card_Gset_lt (G : Set (Set ℕ)) (hG : #G < Cardinal.continuum.{0})
    (E : Ordinal.{0} → ℕ → Set ℕ) (xs : Ordinal.{0} → Set ℕ) (β : Ordinal.{0})
    (hβ : β < Cardinal.ord Cardinal.continuum.{0}) : #(Gset G E xs β) < Cardinal.continuum.{0} := by
  have hIio : Cardinal.lift.{1} (β.card) < Cardinal.lift.{1} Cardinal.continuum.{0} :=
    Cardinal.lift_lt.2 (Cardinal.lt_ord.1 hβ)
  have hset : {w | ∃ γ, ∃ _ : γ < β, w = xs γ} = Set.range (fun γ : Set.Iio β => xs γ.1) := by
    ext w
    simp only [Set.mem_range, Subtype.exists, Set.mem_Iio]
    constructor
    · rintro ⟨γ, hγ, rfl⟩
      exact ⟨γ, hγ, rfl⟩
    · rintro ⟨γ, hγ, rfl⟩
      exact ⟨γ, hγ, rfl⟩
  have hR : #{w | ∃ γ, ∃ _ : γ < β, w = xs γ} < Cardinal.continuum.{0} := by
    rw [hset]
    have h := Cardinal.mk_range_le_lift (f := fun γ : Set.Iio β => xs γ.1)
    rw [Ordinal.cardinalMk_Iio, Cardinal.lift_lift] at h
    exact Cardinal.lift_lt.1 (lt_of_le_of_lt h hIio)
  have hFam : #(Fam G xs β) < Cardinal.continuum.{0} := by
    refine lt_of_le_of_lt ?_ (Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum hG hR)
    exact Cardinal.mk_union_le _ _
  refine lt_of_le_of_lt (Cardinal.mk_union_le _ _) (Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum hFam ?_)
  exact lt_of_le_of_lt Cardinal.mk_range_le (by rw [Cardinal.mk_nat]; exact Cardinal.aleph0_lt_continuum)


/-- There is an enumeration of the countable sequences of subsets of `ℕ` by the ordinals below the continuum. -/
private lemma enum_exists :
    ∃ E : Ordinal.{0} → ℕ → Set ℕ, ∀ σ : ℕ → Set ℕ,
      ∃ β, β < Cardinal.ord Cardinal.continuum.{0} ∧ E β = σ := by
  have hc : #(ℕ → Set ℕ) = Cardinal.continuum.{0} := by
    rw [← Cardinal.power_def, Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0,
      Cardinal.continuum_power_aleph0]
  have hle : Cardinal.lift.{1} #(ℕ → Set ℕ) ≤
      Cardinal.lift.{0} #(Set.Iio (Cardinal.ord Cardinal.continuum.{0})) := by
    rw [hc, Ordinal.cardinalMk_Iio, Cardinal.card_ord]
    simp
  obtain ⟨ι⟩ := Cardinal.lift_mk_le'.1 hle
  classical
  let E : Ordinal.{0} → ℕ → Set ℕ := fun β =>
    if h : ∃ σ, (ι σ).1 = β then h.choose else fun _ => ∅
  refine ⟨E, fun σ => ⟨(ι σ).1, (ι σ).2, ?_⟩⟩
  have hex : ∃ σ', (ι σ').1 = (ι σ).1 := ⟨σ, rfl⟩
  have hE : E (ι σ).1 = hex.choose := by
    dsimp only [E]
    split
    · rfl
    · exact absurd hex ‹_›
  have hch : (ι hex.choose).1 = (ι σ).1 := hex.choose_spec
  have hinj : hex.choose = σ := ι.injective (Subtype.ext hch)
  rw [hE, hinj]

/-- The final filter: the filter generated by the members of `G` and all the chosen sets. -/
private abbrev finF (G : Set (Set ℕ)) (xs : Ordinal.{0} → Set ℕ) : Filter ℕ :=
  Filter.generate (G ∪ Set.range xs)

private lemma fam_sub_fin (G : Set (Set ℕ)) (xs : Ordinal.{0} → Set ℕ) (β : Ordinal.{0}) :
    Fam G xs β ⊆ G ∪ Set.range xs := by
  rintro w (hw | ⟨γ, _, rfl⟩)
  · exact Or.inl hw
  · exact Or.inr ⟨γ, rfl⟩

/-- A finite part of the generating family of the final filter lies in one stage of the construction. -/
private lemma fin_sub_fam (G : Set (Set ℕ)) (xs : Ordinal.{0} → Set ℕ) (t : Set (Set ℕ)) (ht : t.Finite)
    (h : t ⊆ G ∪ Set.range xs) : ∃ β, t ⊆ Fam G xs β := by
  induction t, ht using Set.Finite.induction_on with
  | empty => exact ⟨0, fun _ h => absurd h (Set.notMem_empty _)⟩
  | @insert a s has hs IH =>
    obtain ⟨γ₁, hγ₁⟩ := IH (fun u hu => h (Set.mem_insert_of_mem a hu))
    obtain ⟨δ, hδ⟩ : ∃ δ, a ∈ Fam G xs δ := by
      rcases h (Set.mem_insert a s) with ha | ⟨δ, rfl⟩
      · exact ⟨0, Or.inl ha⟩
      · exact ⟨Order.succ δ, Or.inr ⟨δ, Order.lt_succ δ, rfl⟩⟩
    refine ⟨max γ₁ δ, ?_⟩
    intro u hu
    rcases hu with rfl | hu
    · exact fam_mono G xs (le_max_right _ _) hδ
    · exact fam_mono G xs (le_max_left _ _) (hγ₁ hu)

private lemma fin_infinite (G : Set (Set ℕ)) (xs : Ordinal.{0} → Set ℕ)
    (hfree : ∀ β, ∀ y ∈ Filter.generate (Fam G xs β), y.Infinite) :
    ∀ s ∈ finF G xs, s.Infinite := by
  intro s hs
  obtain ⟨t, htsub, htfin, hsub⟩ := Filter.mem_generate_iff.1 hs
  obtain ⟨β, hβ⟩ := fin_sub_fam G xs t htfin htsub
  have hmem : ⋂₀ t ∈ Filter.generate (Fam G xs β) :=
    (Filter.sInter_mem htfin).2 (fun U hU => Filter.GenerateSets.basic (hβ hU))
  exact (hfree β _ hmem).mono hsub

/-- For every set `s`, either `s` or its complement belongs to the final filter. -/
private lemma fin_ultra (hnd : HndT) (G : Set (Set ℕ)) (hG : #G < Cardinal.continuum.{0})
    (hcof0 : ∀ s : Set ℕ, sᶜ.Finite → s ∈ Filter.generate G)
    (E : Ordinal.{0} → ℕ → Set ℕ) (xs : Ordinal.{0} → Set ℕ)
    (hxs : ∀ β, xs β = pickX hnd (Gset G E xs β) (E β))
    (hfree : ∀ β, ∀ y ∈ Filter.generate (Fam G xs β), y.Infinite)
    (β : Ordinal.{0}) (hβ : β < Cardinal.ord Cardinal.continuum.{0})
    (s : Set ℕ) (hEβ : E β = fun _ => s) :
    s ∈ finF G xs ∨ sᶜ ∈ finF G xs := by
  have hGF : G ⊆ G ∪ Set.range xs := Set.subset_union_left
  have hcofF : ∀ s' : Set ℕ, s'ᶜ.Finite → s' ∈ finF G xs := fun s' hs' => gen_mono hGF (hcof0 s' hs')
  by_cases hP : PCond (Gset G E xs β) (E β)
  · left
    have hsp := pickX_spec hnd _ _ hP
    rw [← hxs β] at hsp
    have hfin : (xs β \ s).Finite := by
      have := hsp.1 0
      rw [hEβ] at this
      exact this
    have hx : xs β ∈ finF G xs := Filter.GenerateSets.basic (Or.inr ⟨β, rfl⟩)
    have hmem : (xs β \ s)ᶜ ∈ finF G xs := hcofF _ (by rw [compl_compl]; exact hfin)
    refine Filter.mem_of_superset (Filter.inter_mem hx hmem) ?_
    rintro p ⟨hpx, hpn⟩
    by_contra hps
    exact hpn ⟨hpx, hps⟩
  · right
    have hcard : #(Gset G E xs β) < Cardinal.continuum.{0} := card_Gset_lt G hG E xs β hβ
    have hnotfree : ¬ ∀ s' ∈ Filter.generate (Gset G E xs β), s'.Infinite := fun h =>
      hP ⟨hcard, h, fun s' hs' => gen_mono (fun w hw => Or.inl (Or.inl hw)) (hcof0 s' hs'),
        fun n => Or.inr ⟨n, rfl⟩⟩
    obtain ⟨s', hs', hs'inf⟩ := not_forall₂.1 hnotfree
    have hfs' : s'.Finite := Set.not_infinite.1 hs'inf
    obtain ⟨t, htG, htfin, htsub⟩ := Filter.mem_generate_iff.1 hs'
    have htfinite : (⋂₀ t).Finite := hfs'.subset htsub
    have hmemFam : ∀ u ∈ t, u ≠ s → u ∈ Fam G xs β := by
      intro u hu hus
      rcases htG hu with hu' | ⟨n, hn⟩
      · exact hu'
      · exact absurd (by rw [← hn, hEβ]) hus
    by_cases hst : s ∈ t
    · have ht'sub : t \ {s} ⊆ Fam G xs β := fun u hu => hmemFam u hu.1 hu.2
      have hy : ⋂₀ (t \ {s}) ∈ Filter.generate (Fam G xs β) :=
        (Filter.sInter_mem (htfin.sdiff)).2 (fun U hU => Filter.GenerateSets.basic (ht'sub hU))
      have hysfin : (⋂₀ (t \ {s}) ∩ s).Finite := htfinite.subset (by
        rintro p ⟨hpy, hps⟩ u hu
        by_cases hus : u = s
        · rw [hus]; exact hps
        · exact hpy u ⟨hu, hus⟩)
      have hcomp : (⋂₀ (t \ {s}) ∩ s)ᶜ ∈ Filter.generate (Fam G xs β) :=
        gen_mono (fun w hw => Or.inl hw) (hcof0 _ (by rw [compl_compl]; exact hysfin))
      have hw := Filter.inter_mem hy hcomp
      exact Filter.mem_of_superset (gen_mono (fam_sub_fin G xs β) hw)
        (fun p hp hps => hp.2 ⟨hp.1, hps⟩)
    · exfalso
      have hsubt : t ⊆ Fam G xs β := fun u hu => hmemFam u hu (fun h => hst (h ▸ hu))
      have hmem : ⋂₀ t ∈ Filter.generate (Fam G xs β) :=
        (Filter.sInter_mem htfin).2 (fun U hU => Filter.GenerateSets.basic (hsubt hU))
      exact hfree β _ hmem htfinite

/-- If every member of a family lies in a filter, so does every member of the filter it generates. -/
private lemma gen_of_sub {A : Set (Set ℕ)} {F : Filter ℕ} (h : ∀ a ∈ A, a ∈ F) {s : Set ℕ}
    (hs : s ∈ Filter.generate A) : s ∈ F := by
  obtain ⟨t, htA, htfin, hsub⟩ := Filter.mem_generate_iff.1 hs
  exact Filter.mem_of_superset ((Filter.sInter_mem htfin).2 (fun U hU => h U (htA hU))) hsub

/-- The P-point step: a partition whose pieces all lie outside the final filter has a pseudo-intersection in it. -/
private lemma fin_pointpoint (hnd : HndT) (G : Set (Set ℕ)) (hG : #G < Cardinal.continuum.{0})
    (hcof0 : ∀ s : Set ℕ, sᶜ.Finite → s ∈ Filter.generate G)
    (E : Ordinal.{0} → ℕ → Set ℕ)
    (hEsurj : ∀ σ : ℕ → Set ℕ, ∃ β, β < Cardinal.ord Cardinal.continuum.{0} ∧ E β = σ)
    (xs : Ordinal.{0} → Set ℕ) (hxs : ∀ β, xs β = pickX hnd (Gset G E xs β) (E β))
    (hfree : ∀ β, ∀ y ∈ Filter.generate (Fam G xs β), y.Infinite)
    (w : ℕ → Set ℕ) (hsig : ∀ n, (w n)ᶜ ∈ finF G xs) :
    ∃ x ∈ finF G xs, ∀ n, (x ∩ w n).Finite := by
  obtain ⟨β, hβ, hEβ⟩ := hEsurj (fun n => (w n)ᶜ)
  by_cases hP : PCond (Gset G E xs β) (E β)
  · have hsp := pickX_spec hnd _ _ hP
    rw [← hxs β] at hsp
    refine ⟨xs β, Filter.GenerateSets.basic (Or.inr ⟨β, rfl⟩), fun n => ?_⟩
    have hn := hsp.1 n
    rw [hEβ] at hn
    refine hn.subset ?_
    rintro p ⟨hpx, hpw⟩
    exact ⟨hpx, fun h => h hpw⟩
  · exfalso
    have hsubF : ∀ a ∈ Gset G E xs β, a ∈ finF G xs := by
      rintro u (hu | ⟨n, rfl⟩)
      · exact Filter.GenerateSets.basic (fam_sub_fin G xs β hu)
      · rw [hEβ]
        exact hsig n
    have hfreeβ : ∀ s' ∈ Filter.generate (Gset G E xs β), s'.Infinite := fun s' hs' =>
      fin_infinite G xs hfree s' (gen_of_sub hsubF hs')
    have hcard : #(Gset G E xs β) < Cardinal.continuum.{0} := card_Gset_lt G hG E xs β hβ
    exact hP ⟨hcard, hfreeβ, fun s' hs' => gen_mono (fun w hw => Or.inl (Or.inl hw)) (hcof0 s' hs'),
      fun n => Or.inr ⟨n, rfl⟩⟩

/-- The forward direction for a free filter on `ℕ`, generated by fewer than continuum sets, when no family of
fewer than continuum functions is dominating: a P-point extending it. -/
private lemma core_nat (hnd : HndT) (G : Set (Set ℕ)) (hG : #G < Cardinal.continuum.{0})
    (hF0 : ∀ s ∈ Filter.generate G, s.Infinite)
    (hcof0 : ∀ s : Set ℕ, sᶜ.Finite → s ∈ Filter.generate G) :
    ∃ U : Ultrafilter ℕ, IsPPointOn U ∧ ∀ s ∈ Filter.generate G, s ∈ (U : Filter ℕ) := by
  obtain ⟨E, hEsurj⟩ := enum_exists
  obtain ⟨xs, hxs⟩ : ∃ xs : Ordinal.{0} → Set ℕ, ∀ β, xs β = pickX hnd (Gset G E xs β) (E β) :=
    ⟨xsAux hnd G E, xsAux_spec hnd G E⟩
  have hfree := fam_free hnd G E hF0 xs hxs
  have hultra : ∀ s : Set ℕ, s ∈ finF G xs ∨ sᶜ ∈ finF G xs := by
    intro s
    obtain ⟨β, hβ, hEβ⟩ := hEsurj (fun _ => s)
    exact fin_ultra hnd G hG hcof0 E xs hxs hfree β hβ s hEβ
  have hnot : ∀ s : Set ℕ, ¬ (s ∈ finF G xs ∧ sᶜ ∈ finF G xs) := by
    rintro s ⟨h1, h2⟩
    have hint := Filter.inter_mem h1 h2
    rw [Set.inter_compl_self] at hint
    exact fin_infinite G xs hfree ∅ hint Set.finite_empty
  have hiff : ∀ s : Set ℕ, sᶜ ∉ finF G xs ↔ s ∈ finF G xs := by
    intro s
    constructor
    · intro hs
      exact (hultra s).resolve_right hs
    · intro hs hsc
      exact hnot s ⟨hs, hsc⟩
  refine ⟨Ultrafilter.ofComplNotMemIff (finF G xs) hiff, ⟨?_, ?_⟩, ?_⟩
  · refine ⟨fin_infinite G xs hfree, ?_⟩
    intro s hs
    exact gen_mono Set.subset_union_left (hcof0 s (Filter.mem_cofinite.1 hs))
  · rintro w ⟨_, hdisj⟩
    by_cases hex : ∃ n, w n ∈ finF G xs
    · obtain ⟨n, hn⟩ := hex
      refine Or.inl ⟨n, hn, fun m hm => ?_⟩
      by_contra hne
      exact fin_infinite G xs hfree ∅
        (by rw [← hdisj m n hne]; exact Filter.inter_mem hm hn) Set.finite_empty
    · have hex' : ∀ n, w n ∉ finF G xs := fun n h => hex ⟨n, h⟩
      have hsig : ∀ n, (w n)ᶜ ∈ finF G xs := fun n => (hultra (w n)).resolve_left (hex' n)
      exact Or.inr (fin_pointpoint hnd G hG hcof0 E hEsurj xs hxs hfree w hsig)
  · exact fun s hs => gen_mono Set.subset_union_left hs

private lemma finite_preimage_equiv {α β : Type*} (e : α ≃ β) (s : Set β) :
    (e ⁻¹' s).Finite ↔ s.Finite := by
  constructor
  · intro h
    rw [← e.image_preimage s]
    exact h.image e
  · intro h
    exact h.preimage e.injective.injOn

/-- Mapping a generated filter along an equivalence generates the filter of the mapped family. -/
private lemma map_generate_equiv {α β : Type*} (e : α ≃ β) (G : Set (Set α)) :
    Filter.map e (Filter.generate G) = Filter.generate (Set.image (Set.image e) G) := by
  have hL : ∀ t, Filter.GenerateSets G t → e '' t ∈ Filter.generate (Set.image (Set.image e) G) := by
    intro t ht
    induction ht with
    | basic h => exact Filter.GenerateSets.basic ⟨_, h, rfl⟩
    | univ =>
      rw [Set.image_univ, Equiv.range_eq_univ]
      exact Filter.univ_mem
    | superset _ hst ih => exact Filter.mem_of_superset ih (Set.image_mono hst)
    | inter _ _ ih1 ih2 =>
      rw [Set.image_inter e.injective]
      exact Filter.inter_mem ih1 ih2
  have hR : ∀ t, Filter.GenerateSets (Set.image (Set.image e) G) t → e ⁻¹' t ∈ Filter.generate G := by
    intro t ht
    induction ht with
    | basic h =>
      obtain ⟨A, hA, hAt⟩ := h
      rw [← hAt, e.preimage_image]
      exact Filter.GenerateSets.basic hA
    | univ =>
      rw [Set.preimage_univ]
      exact Filter.univ_mem
    | superset _ hst ih => exact Filter.mem_of_superset ih (Set.preimage_mono hst)
    | inter _ _ ih1 ih2 =>
      rw [Set.preimage_inter]
      exact Filter.inter_mem ih1 ih2
  ext s
  rw [Filter.mem_map]
  constructor
  · intro hs
    have := hL _ hs
    rwa [e.image_preimage] at this
  · intro hs
    exact hR s hs

/-- The forward direction for a countable type: a P-point extending a free filter generated by fewer than
continuum sets, when the dominating number is the continuum. The type is transported to `ℕ`. -/
private lemma forward (hd : dominatingNumber = Cardinal.continuum.{0}) (α : Type u) [Countable α]
    (F : Filter α) (hF : IsFreeFilterOn F) (G : Set (Set α))
    (hG : #G < Cardinal.lift.{u} Cardinal.continuum.{0}) (hFG : F = Filter.generate G) :
    ∃ U : Ultrafilter α, IsPPointOn U ∧ ∀ s ∈ F, s ∈ (U : Filter α) := by
  have hnd : HndT := by
    intro D hD
    by_contra hcon
    have hdom : IsDominatingFamily D := by
      intro f
      by_contra hf
      exact hcon ⟨f, fun g hg hlt => hf ⟨g, hg, hlt⟩⟩
    have hle := dominatingNumber_le_of_witness hdom
    rw [hd] at hle
    exact absurd hD (not_lt.2 hle)
  have hinf : Infinite α := Set.infinite_univ_iff.1 (hF.1 _ Filter.univ_mem)
  obtain ⟨e⟩ := nonempty_denumerable α
  let e' : α ≃ ℕ := Denumerable.eqv α
  have hF'eq : Filter.map e' F = Filter.generate (Set.image (Set.image e') G) := by
    rw [hFG, map_generate_equiv]
  have hcard' : #(Set.image (Set.image e') G) < Cardinal.continuum.{0} := by
    have h1 := Cardinal.mk_image_le_lift (f := Set.image e') (s := G)
    simp only [Cardinal.lift_id'] at h1
    exact Cardinal.lift_lt.1 (lt_of_le_of_lt h1 hG)
  have hfree' : ∀ s ∈ Filter.generate (Set.image (Set.image e') G), s.Infinite := by
    intro s hs
    rw [← hF'eq] at hs
    exact fun hfin => hF.1 _ (Filter.mem_map.1 hs) ((finite_preimage_equiv e' s).2 hfin)
  have hcof' : ∀ s : Set ℕ, sᶜ.Finite → s ∈ Filter.generate (Set.image (Set.image e') G) := by
    intro s hs
    rw [← hF'eq]
    refine Filter.mem_map.2 (hF.2 (Filter.mem_cofinite.2 ?_))
    rw [← Set.preimage_compl]
    exact (finite_preimage_equiv e' _).2 hs
  obtain ⟨U', hU'P, hU'F⟩ := core_nat hnd _ hcard' hfree' hcof'
  unfold IsPPointOn IsFreeFilterOn at hU'P
  obtain ⟨⟨hU'inf, hU'cof⟩, hU'pp⟩ := hU'P
  have hmem : ∀ s : Set α, s ∈ (Ultrafilter.map e'.symm U' : Filter α) ↔
      e'.symm ⁻¹' s ∈ (U' : Filter ℕ) := fun s => Ultrafilter.mem_map
  refine ⟨Ultrafilter.map e'.symm U', ?_, ?_⟩
  · unfold IsPPointOn IsFreeFilterOn
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · intro x hx
      rw [hmem] at hx
      exact fun hfin => hU'inf _ hx ((finite_preimage_equiv e'.symm x).2 hfin)
    · intro x hx
      rw [hmem]
      exact hU'cof (Filter.mem_cofinite.2 (by
        rw [← Set.preimage_compl]
        exact (finite_preimage_equiv e'.symm _).2 (Filter.mem_cofinite.1 hx)))
    · rintro w ⟨hunion, hdisj⟩
      have hunion' : (⋃ n, e'.symm ⁻¹' (w n)) = Set.univ := by
        rw [← Set.preimage_iUnion, hunion, Set.preimage_univ]
      have hdisj' : ∀ m n, m ≠ n → e'.symm ⁻¹' (w m) ∩ e'.symm ⁻¹' (w n) = ∅ := by
        intro m n hmn
        rw [← Set.preimage_inter, hdisj m n hmn, Set.preimage_empty]
      rcases hU'pp (fun n => e'.symm ⁻¹' (w n)) ⟨hunion', hdisj'⟩ with
        ⟨n, hn, huniq⟩ | ⟨x', hx', hfin⟩
      · exact Or.inl ⟨n, (hmem _).2 hn, fun m hm => huniq m ((hmem _).1 hm)⟩
      · refine Or.inr ⟨e'.symm '' x', ?_, fun n => ?_⟩
        · rw [hmem, Equiv.preimage_image]
          exact hx'
        · refine ((hfin n).image e'.symm).subset ?_
          rintro p ⟨⟨a, ha, rfl⟩, hpw⟩
          exact ⟨a, ⟨ha, hpw⟩, rfl⟩
  · intro s hs
    rw [hmem]
    have hpre : e' ⁻¹' (e'.symm ⁻¹' s) = s := by
      ext p
      simp
    have hmemF : e'.symm ⁻¹' s ∈ Filter.generate (Set.image (Set.image e') G) := by
      rw [← hF'eq]
      exact Filter.mem_map.2 (by rw [hpre]; exact hs)
    exact hU'F _ hmemF

/-- The cofinite filter is generated by the complements of singletons. -/
private lemma gen_cof_sub {α : Type*} (s : Set α) (hs : sᶜ.Finite) :
    s ∈ Filter.generate (Set.range fun p : α => ({p}ᶜ : Set α)) := by
  have hfin : ((fun p : α => ({p}ᶜ : Set α)) '' sᶜ).Finite := hs.image _
  have hsub : ⋂₀ ((fun p : α => ({p}ᶜ : Set α)) '' sᶜ) ⊆ s := by
    intro x hx
    by_contra hxs
    exact hx ({x}ᶜ) ⟨x, hxs, rfl⟩ (Set.mem_singleton x)
  have hmem : ⋂₀ ((fun p : α => ({p}ᶜ : Set α)) '' sᶜ) ∈ Filter.generate
      (Set.range fun p : α => ({p}ᶜ : Set α)) :=
    (Filter.sInter_mem hfin).2 (fun U hU => by
      obtain ⟨p, _, rfl⟩ := hU
      exact Filter.GenerateSets.basic ⟨p, rfl⟩)
  exact Filter.mem_of_superset hmem hsub

private lemma gen_cof_le {α : Type*} (s : Set α)
    (hs : s ∈ Filter.generate (Set.range fun p : α => ({p}ᶜ : Set α))) : sᶜ.Finite := by
  change Filter.GenerateSets _ s at hs
  induction hs with
  | basic h =>
    obtain ⟨p, rfl⟩ := h
    simp
  | univ => simp
  | superset _ hst ih => exact ih.subset (Set.compl_subset_compl.2 hst)
  | inter _ _ ih1 ih2 => rw [Set.compl_inter]; exact ih1.union ih2

private lemma cofinite_eq_gen (α : Type*) :
    (Filter.cofinite : Filter α) = Filter.generate (Set.range fun p : α => ({p}ᶜ : Set α)) := by
  ext s
  exact ⟨fun h => gen_cof_sub s (Filter.mem_cofinite.1 h), fun h => Filter.mem_cofinite.2 (gen_cof_le s h)⟩

/-- The grid of the converse direction: pairs of naturals, as a universe-lifted countable type. -/
private abbrev Grid := ULift.{u} (ℕ × ℕ)

/-- The points of the grid above the graph of `h`. -/
private def xH (h : ℕ → ℕ) : Set Grid := {p | h p.down.1 < p.down.2}

/-- The points of the grid in the columns from `n` onwards. -/
private def xN (n : ℕ) : Set Grid := {p | n ≤ p.down.1}

/-- The generators of the filter in the converse direction. -/
private def gridGen (D : Set (ℕ → ℕ)) : Set (Set Grid) :=
  (xH '' D) ∪ Set.range xN ∪ Set.range fun p : Grid => ({p}ᶜ : Set Grid)

/-- Every member of the generated filter is eventually large in some column. -/
private lemma grid_col (D : Set (ℕ → ℕ)) :
    ∀ s, Filter.GenerateSets (gridGen D) s →
      ∃ n0 : ℕ, ∀ m, n0 ≤ m → {k : ℕ | (ULift.up (m, k) : Grid) ∉ s}.Finite := by
  intro s hs
  induction hs with
  | basic h =>
    rcases h with (⟨h', _, rfl⟩ | ⟨n, rfl⟩) | ⟨p, rfl⟩
    · refine ⟨0, fun m _ => (Set.finite_Iic (h' m)).subset ?_⟩
      intro k hk
      exact not_lt.1 (show ¬ (h' m < k) from hk)
    · refine ⟨n, fun m hm => Set.Finite.subset Set.finite_empty ?_⟩
      intro k hk
      exact absurd hm hk
    · refine ⟨0, fun m _ => (Set.finite_singleton p.down.2).subset ?_⟩
      intro k hk
      have hk' : (ULift.up (m, k) : Grid) = p := by simpa using hk
      rw [← hk']
      rfl
  | univ => exact ⟨0, fun m _ => Set.Finite.subset Set.finite_empty (fun k hk => absurd (Set.mem_univ _) hk)⟩
  | superset hs' hst ih =>
    obtain ⟨n0, hn0⟩ := ih
    exact ⟨n0, fun m hm => (hn0 m hm).subset (fun k hk hk' => hk (hst hk'))⟩
  | @inter s t _ _ ih1 ih2 =>
    obtain ⟨n1, hn1⟩ := ih1
    obtain ⟨n2, hn2⟩ := ih2
    refine ⟨max n1 n2, fun m hm => ?_⟩
    refine ((hn1 m (le_trans (le_max_left _ _) hm)).union (hn2 m (le_trans (le_max_right _ _) hm))).subset ?_
    intro k hk
    by_cases h1 : (ULift.up (m, k) : Grid) ∈ s
    · exact Or.inr (fun h2 => hk ⟨h1, h2⟩)
    · exact Or.inl h1


/-- The generating family of the converse direction is small when `D` is. -/
private lemma grid_cardinal (D : Set (ℕ → ℕ)) (hD : #D < Cardinal.continuum.{0}) :
    #(gridGen D) < Cardinal.lift.{u} Cardinal.continuum.{0} := by
  have hℵ : Cardinal.lift.{u} Cardinal.aleph0.{0} < Cardinal.lift.{u} Cardinal.continuum.{0} :=
    Cardinal.lift_lt.2 Cardinal.aleph0_lt_continuum
  rw [Cardinal.lift_aleph0] at hℵ
  have hA : #(xH '' D) < Cardinal.lift.{u} Cardinal.continuum.{0} := by
    have h := Cardinal.mk_image_le_lift (f := xH) (s := D)
    simp only [Cardinal.lift_id'] at h
    exact lt_of_le_of_lt h (Cardinal.lift_lt.2 hD)
  have hN : #(Set.range xN) < Cardinal.lift.{u} Cardinal.continuum.{0} := by
    have h := Cardinal.mk_range_le_lift (f := xN)
    simp only [Cardinal.lift_id', Cardinal.lift_aleph0, Cardinal.mk_nat] at h
    exact lt_of_le_of_lt h hℵ
  have hC : #(Set.range fun p : Grid => ({p}ᶜ : Set Grid)) < Cardinal.lift.{u} Cardinal.continuum.{0} :=
    lt_of_le_of_lt (Cardinal.mk_range_le.trans Cardinal.mk_le_aleph0) hℵ
  have hc : Cardinal.aleph0.{u} ≤ Cardinal.lift.{u} Cardinal.continuum.{0} := by
    have := Cardinal.lift_le.2 Cardinal.aleph0_le_continuum
    rwa [Cardinal.lift_aleph0] at this
  unfold gridGen
  exact (Cardinal.mk_union_le _ _).trans_lt
    (Cardinal.add_lt_of_lt hc ((Cardinal.mk_union_le _ _).trans_lt (Cardinal.add_lt_of_lt hc hA hN)) hC)

/-- The converse direction: if every free filter generated by fewer than continuum sets extends to a P-point, the
dominating number is the continuum. -/
private lemma backward (H : ∀ (α : Type u) [Countable α] (F : Filter α), IsFreeFilterOn F →
    (∃ G : Set (Set α), #G < Cardinal.lift.{u} Cardinal.continuum.{0} ∧ F = Filter.generate G) →
    ∃ U : Ultrafilter α, IsPPointOn U ∧ ∀ s ∈ F, s ∈ (U : Filter α)) :
    dominatingNumber = Cardinal.continuum.{0} := by
  refine le_antisymm dominatingNumber_le_continuum ?_
  by_contra hlt
  have hlt' : dominatingNumber < Cardinal.continuum.{0} := not_le.1 hlt
  obtain ⟨D, hDdom, hDcard⟩ := dominatingNumber_exists_witness
  have hDlt : #D < Cardinal.continuum.{0} := hDcard ▸ hlt'
  have hfreeF : IsFreeFilterOn (Filter.generate (gridGen D)) := by
    refine ⟨fun s hs hfin => ?_, fun s hs => gen_mono (A := Set.range fun p : Grid => ({p}ᶜ : Set Grid)) (B := gridGen D)
      (fun t ht => by unfold gridGen; exact Or.inr ht) (gen_cof_sub s (Filter.mem_cofinite.1 hs))⟩
    obtain ⟨n0, hn0⟩ := grid_col D s hs
    have hinj : Function.Injective (fun k : ℕ => (ULift.up (n0, k) : Grid)) := by
      intro a b hab
      simpa using hab
    have hT : ((fun k : ℕ => (ULift.up (n0, k) : Grid)) ⁻¹' s).Finite := hfin.preimage hinj.injOn
    refine Set.infinite_univ (((hn0 n0 le_rfl).union hT).subset (fun k _ => ?_))
    by_cases hk : (ULift.up (n0, k) : Grid) ∈ s
    · exact Or.inr hk
    · exact Or.inl hk
  obtain ⟨U, hUP, hUF⟩ := H Grid (Filter.generate (gridGen D)) hfreeF ⟨gridGen D, grid_cardinal D hDlt, rfl⟩
  obtain ⟨hUfree, hUpp⟩ := hUP
  have hUinf : ∀ x ∈ (U : Filter Grid), x.Infinite := hUfree.1
  have hunion : (⋃ m, {p : Grid | p.down.1 = m}) = Set.univ :=
    Set.eq_univ_of_forall fun p => Set.mem_iUnion.2 ⟨p.down.1, rfl⟩
  have hdisj : ∀ m n : ℕ, m ≠ n → {p : Grid | p.down.1 = m} ∩ {p : Grid | p.down.1 = n} = ∅ := by
    intro m n hmn
    refine Set.eq_empty_iff_forall_notMem.2 (fun p hp => hmn ?_)
    exact hp.1.symm.trans hp.2
  rcases hUpp (fun m => {p : Grid | p.down.1 = m}) ⟨hunion, hdisj⟩ with ⟨n, hn, _⟩ | ⟨y, hy, hfin⟩
  · exfalso
    have hxN : xN (n + 1) ∈ (U : Filter Grid) :=
      hUF _ (Filter.GenerateSets.basic (Or.inl (Or.inr ⟨n + 1, rfl⟩)))
    have hcompl : {p : Grid | p.down.1 = n}ᶜ ∈ (U : Filter Grid) := by
      refine Filter.mem_of_superset hxN (fun p hp hpn => ?_)
      have h1 : n + 1 ≤ p.down.1 := hp
      have h2 : p.down.1 = n := hpn
      omega
    have hempty := Filter.inter_mem hn hcompl
    rw [Set.inter_compl_self] at hempty
    exact hUinf _ hempty Set.finite_empty
  · have hS : ∀ n : ℕ, {k : ℕ | (ULift.up (n, k) : Grid) ∈ y}.Finite := by
      intro n
      refine Set.Finite.of_finite_image (f := fun k : ℕ => (ULift.up (n, k) : Grid)) ?_ ?_
      · refine (hfin n).subset ?_
        rintro _ ⟨k, hk, rfl⟩
        exact ⟨hk, rfl⟩
      · intro a _ b _ hab
        simpa using hab
    have hb : ∀ n : ℕ, ∃ b : ℕ, ∀ k : ℕ, (ULift.up (n, k) : Grid) ∈ y → k ≤ b := fun n => by
      obtain ⟨b, hb⟩ := (hS n).bddAbove
      exact ⟨b, fun k hk => hb hk⟩
    choose g hg using hb
    obtain ⟨h, hhD, n0, hn0⟩ := hDdom g
    have hxH : xH h ∈ (U : Filter Grid) :=
      hUF _ (Filter.GenerateSets.basic (Or.inl (Or.inl ⟨h, hhD, rfl⟩)))
    refine hUinf (y ∩ xH h) (Filter.inter_mem hy hxH) ?_
    refine Set.Finite.subset (Set.Finite.biUnion (Set.finite_Iio n0) (fun m _ => hfin m)) ?_
    rintro ⟨⟨m, k⟩⟩ ⟨hpy, hph⟩
    have hph' : h m < k := hph
    by_cases hm : m < n0
    · exact Set.mem_biUnion (show m ∈ Set.Iio n0 from hm) ⟨hpy, rfl⟩
    · have h1 := hn0 m (not_lt.1 hm)
      have h2 := hg m k hpy
      omega

/-- Halbeisen 11.15. The dominating number equals the continuum if and only if every free filter on a
countable set, which is generated by fewer than continuum many sets, extends to a P-point on that set.
The countable set is an arbitrary type, and the extension is inclusion of members. new; the P-point
clause is the local form `IsPPointOn`, and the cardinal bound is taken in the universe of the set. -/
theorem dominatingNumber_eq_continuum_iff :
    dominatingNumber = Cardinal.continuum.{0} ↔
      ∀ (α : Type u) [Countable α] (F : Filter α), IsFreeFilterOn F →
        (∃ G : Set (Set α), #G < Cardinal.lift.{u} Cardinal.continuum.{0} ∧ F = Filter.generate G) →
        ∃ U : Ultrafilter α, IsPPointOn U ∧ ∀ s ∈ F, s ∈ (U : Filter α) := by
  constructor
  · intro hd α _ F hF hG
    obtain ⟨G, hGc, hFG⟩ := hG
    exact forward hd α F hF G hGc hFG
  · exact backward

/-- Halbeisen 11.15 (the consequence for ω). If the dominating number equals the continuum, then there is a
P-point on ω. new. -/
theorem exists_isPPointUltrafilter_of_dominatingNumber_eq_continuum
    (h : dominatingNumber = Cardinal.continuum.{0}) :
    ∃ U : Ultrafilter ℕ, IsPPointUltrafilter U := by
  have hfree : IsFreeFilterOn (Filter.cofinite : Filter ℕ) := by
    refine ⟨fun x hx hfin => ?_, le_refl _⟩
    exact Set.infinite_univ (((Filter.mem_cofinite.1 hx).union hfin).subset (fun k _ => by
      by_cases hk : k ∈ x
      · exact Or.inr hk
      · exact Or.inl hk))
  have hG : #(Set.range fun p : ℕ => ({p}ᶜ : Set ℕ)) < Cardinal.lift.{0} Cardinal.continuum.{0} := by
    rw [Cardinal.lift_id]
    exact lt_of_le_of_lt Cardinal.mk_range_le (by rw [Cardinal.mk_nat]; exact Cardinal.aleph0_lt_continuum)
  obtain ⟨U, hU, -⟩ := forward h ℕ Filter.cofinite hfree _ hG (cofinite_eq_gen ℕ)
  refine ⟨U, ?_⟩
  unfold IsPPointOn IsFreeFilterOn at hU
  obtain ⟨⟨hinf, hcof⟩, hpp⟩ := hU
  unfold IsPPointUltrafilter IsFreeUltrafilter IsFreeFilter IsFilterInInfSubsets
  exact ⟨⟨hinf, hcof⟩, fun u hu => hpp u hu⟩

end Halbeisen

end I11_15

section S_ramsey_p_family_inclusion

/-!
## Halbeisen 11.S.ramsey_p_family_inclusion: the infinite subsets form a Ramsey family, and Ramsey families are P-families

The item makes two claims, both left to the reader: one about the infinite subsets of ω as a
Ramsey family, and one comparing the Ramsey and P-families. The first is stated for the family `[ω]^ω`, written
`infSubsets Set.univ` from the basic glossary, and the second for an arbitrary family `E` of subsets of ω,
through the glossary predicates `IsRamseyFamily` and `IsPFamily`. Both predicates include freeness of the
family, so the freeness the book takes for granted is part of each statement. No degenerate-case hypothesis
is added and no condition is dropped. The item's proof is omitted in the book as obvious, and nothing is
deferred.

The first claim is proved by letting Death answer any Maiden strategy with an increasing sequence of
numbers, whose range is infinite and so lies in the family. The second is proved by transferring a winning
strategy for the Maiden in the game with finite Death moves to the game with single numbers as Death moves:
a Maiden strategy into the family for the first game then wins the second.
-/

namespace Halbeisen

open Set

open Classical in
/-- Death's answer in the game for a family: an element of `x` above `b` (the previous answer), or `0` when
there is no such element. -/
private noncomputable def deathPick (x : Set ℕ) (b : ℕ) : ℕ :=
  if h : ∃ y, y ∈ x ∧ b < y then Classical.choose h else 0

/-- An infinite set has an element above any bound, and `deathPick` picks one. -/
private theorem deathPick_spec {x : Set ℕ} (hx : x.Infinite) (b : ℕ) :
    deathPick x b ∈ x ∧ b < deathPick x b := by
  have h : ∃ y, y ∈ x ∧ b < y := by
    obtain ⟨y, hy, hby⟩ := hx.exists_gt b
    exact ⟨y, hy, hby⟩
  unfold deathPick
  split
  · next h' => exact Classical.choose_spec h'
  · next h' => exact absurd h h'

/-- The last number Death has played in a position, and `0` for the empty position. -/
private def lastDeath (h : List (Set ℕ × ℕ)) : ℕ :=
  (h.getLast?.map Prod.snd).getD 0

private theorem lastDeath_append_singleton (l : List (Set ℕ × ℕ)) (p : Set ℕ × ℕ) :
    lastDeath (l ++ [p]) = p.2 := by
  simp [lastDeath]

/-- One round against a Maiden strategy `σ`: her set is `σ h`, and Death answers with `deathPick`. -/
private noncomputable def stepRound (σ : List (Set ℕ × ℕ) → Set ℕ) (h : List (Set ℕ × ℕ)) :
    Set ℕ × ℕ :=
  (σ h, deathPick (σ h) (lastDeath h))

/-- The positions reached after `n` rounds of the play against `σ`. -/
private noncomputable def historyAgainst (σ : List (Set ℕ × ℕ) → Set ℕ) : ℕ → List (Set ℕ × ℕ)
  | 0 => []
  | n + 1 => historyAgainst σ n ++ [stepRound σ (historyAgainst σ n)]

/-- The run of the play against `σ`. -/
private noncomputable def runAgainst (σ : List (Set ℕ × ℕ) → Set ℕ) : Run (Set ℕ) ℕ :=
  fun n => stepRound σ (historyAgainst σ n)

private theorem runHistory_succ'_S_ramsey_p_family_inclusion {α β : Type} (r : Run α β) (n : ℕ) :
    runHistory r (n + 1) = runHistory r n ++ [r n] := by
  unfold runHistory
  rw [List.range_succ, List.map_append]
  rfl

private theorem runHistory_runAgainst (σ : List (Set ℕ × ℕ) → Set ℕ) (n : ℕ) :
    runHistory (runAgainst σ) n = historyAgainst σ n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [runHistory_succ'_S_ramsey_p_family_inclusion, ih]; rfl

/-- In the play against a strategy into the infinite subsets, every Maiden move is an infinite subset. -/
private theorem historyAgainst_mem {σ : List (Set ℕ × ℕ) → Set ℕ}
    (hσ : IsStrategyInto (infSubsets (Set.univ : Set ℕ)) σ) (n : ℕ) :
    ∀ p ∈ historyAgainst σ n, p.1 ∈ infSubsets (Set.univ : Set ℕ) := by
  induction n with
  | zero => intro p hp; simp [historyAgainst] at hp
  | succ n ih =>
    intro p hp
    simp only [historyAgainst, List.mem_append, List.mem_singleton] at hp
    rcases hp with hp | rfl
    · exact ih p hp
    · exact hσ _ ih

private theorem historyAgainst_infinite {σ : List (Set ℕ × ℕ) → Set ℕ}
    (hσ : IsStrategyInto (infSubsets (Set.univ : Set ℕ)) σ) (n : ℕ) :
    (σ (historyAgainst σ n)).Infinite :=
  ((mem_infSubsets_nat _ _).1 (hσ _ (historyAgainst_mem hσ n))).2

private theorem runAgainst_succ_gt {σ : List (Set ℕ × ℕ) → Set ℕ}
    (hσ : IsStrategyInto (infSubsets (Set.univ : Set ℕ)) σ) (i : ℕ) :
    (runAgainst σ i).2 < (runAgainst σ (i + 1)).2 := by
  have h2 : lastDeath (historyAgainst σ (i + 1)) = (runAgainst σ i).2 := by
    simp only [historyAgainst]
    exact lastDeath_append_singleton _ _
  have h1 : (runAgainst σ (i + 1)).2 =
      deathPick (σ (historyAgainst σ (i + 1))) (lastDeath (historyAgainst σ (i + 1))) := rfl
  rw [h1, h2]
  exact (deathPick_spec (historyAgainst_infinite hσ (i + 1)) _).2

/-- Halbeisen 11.S.ramsey_p_family_inclusion. The family of all infinite subsets of ω is a Ramsey family:
the Maiden has no winning strategy in the game for this family. -/
theorem infSubsets_univ_isRamseyFamily : IsRamseyFamily (infSubsets (Set.univ : Set ℕ)) := by
  unfold IsRamseyFamily
  refine ⟨?_, ?_⟩
  · -- Freeness: the family is the positive sets of the cofinite filter, which is free.
    unfold IsFreeFamily
    refine ⟨Filter.cofinite, ?_, ?_⟩
    · rw [isFreeFilter_iff]
      refine ⟨fun x hx => ?_, fun s hs => Filter.mem_cofinite.mpr hs⟩
      by_contra hfin
      rw [Set.not_infinite] at hfin
      exact (Set.Finite.infinite_compl hfin) (Filter.mem_cofinite.1 hx)
    · ext x
      simp [positiveSets, mem_infSubsets_nat, Filter.mem_cofinite]
  · -- No winning strategy: Death answers with increasing numbers, so his range is infinite.
    rintro ⟨σ, hσ, hwin⟩
    have hfol : FollowsStrategy σ (runAgainst σ) := fun n => by
      rw [runHistory_runAgainst]
      rfl
    have hdl : maidenDeathLegal (runAgainst σ) := by
      intro i
      exact ⟨(deathPick_spec (historyAgainst_infinite hσ i) (lastDeath (historyAgainst σ i))).1,
        runAgainst_succ_gt hσ i⟩
    have hnot := (hwin (runAgainst σ) hfol hdl).2
    apply hnot
    have hmono : StrictMono (fun i : ℕ => (runAgainst σ i).2) :=
      strictMono_nat_of_lt_succ (fun i => runAgainst_succ_gt hσ i)
    show Set.range (fun i => (runAgainst σ i).2) ∈ infSubsets (Set.univ : Set ℕ)
    rw [mem_infSubsets_nat]
    exact ⟨subset_univ _, Set.infinite_range_of_injective hmono.injective⟩

/-- A P-game strategy, as a Ramsey-game strategy: Death's single number is passed on as the singleton
finite set of the P-game. -/
private def toStarRound (p : Set ℕ × ℕ) : Set ℕ × Finset ℕ := (p.1, {p.2})

/-- The Maiden's strategy in the Ramsey game built from a strategy in the P-game, by turning Death's numbers
into singletons. -/
private def starStrategy (σ : MaidenStrategy (Set ℕ) (Finset ℕ)) : MaidenStrategy (Set ℕ) ℕ :=
  fun h => σ (h.map toStarRound)

private theorem runHistory_starRun (r : Run (Set ℕ) ℕ) (n : ℕ) :
    runHistory (fun i => toStarRound (r i)) n = (runHistory r n).map toStarRound := by
  unfold runHistory
  rw [List.map_map]
  rfl

/-- Halbeisen 11.S.ramsey_p_family_inclusion. Every Ramsey family is a P-family. -/
theorem isPFamily_of_isRamseyFamily {E : Set (Set ℕ)} (hE : IsRamseyFamily E) : IsPFamily E := by
  unfold IsRamseyFamily at hE
  unfold IsPFamily
  obtain ⟨hfree, hno⟩ := hE
  refine ⟨hfree, ?_⟩
  rintro ⟨σs, hσsE, hwins⟩
  apply hno
  refine ⟨starStrategy σs, ?_, ?_⟩
  · -- The Maiden's sets of the Ramsey game are the P-game's sets.
    unfold IsStrategyInto at hσsE ⊢
    intro h hh
    apply hσsE
    intro p hp
    obtain ⟨q, hq, rfl⟩ := List.mem_map.1 hp
    exact hh q hq
  · unfold IsWinningStrategy at hwins ⊢
    intro r hfol hdl
    unfold maidenDeathLegal at hdl
    have hf : FollowsStrategy σs (fun i => toStarRound (r i)) := by
      intro n
      rw [runHistory_starRun]
      exact hfol n
    have hds : maidenStarDeathLegal (fun i => toStarRound (r i)) := by
      intro i
      show ((({(r i).2} : Finset ℕ)) : Set ℕ) ⊆ (r i).1
      rw [Finset.coe_singleton, Set.singleton_subset_iff]
      exact (hdl i).1
    obtain ⟨hSL, hSnot⟩ := hwins (fun i => toStarRound (r i)) hf hds
    unfold maidenStarLegal at hSL
    unfold maidenStarDeathWins at hSnot
    refine ⟨?_, ?_⟩
    · unfold maidenLegal
      intro i
      refine ⟨(hSL i).1, (hdl i).1, fun x hx => ((hSL i).2.2 hx).1, (hdl i).2⟩
    · intro hdw
      apply hSnot
      have hset : (⋃ i, (({(r i).2} : Finset ℕ) : Set ℕ)) = Set.range (fun i => (r i).2) := by
        ext x
        simp only [Set.mem_iUnion, Finset.coe_singleton, Set.mem_singleton_iff, Set.mem_range]
        exact ⟨fun ⟨i, hi⟩ => ⟨i, hi.symm⟩, fun ⟨i, hi⟩ => ⟨i, hi.symm⟩⟩
      show (⋃ i, (({(r i).2} : Finset ℕ) : Set ℕ)) ∈ E
      rw [hset]
      exact hdw

end Halbeisen

end S_ramsey_p_family_inclusion

section I11_16

/-!
## Halbeisen 11.16: free ultrafilters that are P-points or Ramsey ultrafilters, and the matching families

The item takes a free ultrafilter `U` on `ω`, regarded as the family of its members, and states two
equivalences: `U` is a P-point exactly when this family is a P-family (part (a)); and `U` is a Ramsey
ultrafilter exactly when this family is a Ramsey family (part (b)). The two conditions are the glossary
predicates `IsPPointUltrafilter`, `IsPFamily`, `IsRamseyUltrafilter` and `IsRamseyFamily`. The family of an
ultrafilter is `(U : Filter ℕ).sets`. The hypothesis that `U` is free is `IsFreeUltrafilter U`; it also
supplies the book's standing inclusion of `U` in `[ω]^ω`.

Both statements are formalized exactly as the book states them. The glossary definitions of the P-family and
Ramsey family include the freeness of the family, which the book takes for granted, so no condition is added.

Each direction is played out in the games of the glossary. For part (b) the Ramsey ultrafilters are the happy
families (Halbeisen 11.6), and the selection form of happiness (Halbeisen 11.5) is what a Maiden's strategy
exploits when no selection exists; conversely, a happy family lets Death play through a diagonal set. For part
(a) the P-point form of Halbeisen 11.11 supplies the Maiden's strategy, and the P-point property supplies Death's
moves in the game with finite sets.
-/

namespace Halbeisen

open Set
open scoped Classical

/-! ### Plays of the games -/

/-- The history of the first `n` rounds of a run. -/
private lemma runHistory_zero' {α β : Type} (r : Run α β) : runHistory r 0 = [] := by
  simp [runHistory]

/-- The history after one more round appends that round. -/
private lemma runHistory_succ'_I11_16 {α β : Type} (r : Run α β) (n : ℕ) :
    runHistory r (n + 1) = runHistory r n ++ [r n] := by
  simp [runHistory, List.range_succ]

/-- The Maiden's strategy that answers with the set `y k`, where `k` is Death's last number (`0` at the start). -/
private def selectionStrategy (y : ℕ → Set ℕ) : MaidenStrategy (Set ℕ) ℕ :=
  fun h => y (h.getLast?.elim 0 Prod.snd)

/-- If no selection exists in a decreasing sequence of members of a Ramsey family, the Maiden's selection
strategy would be winning, so a Ramsey family has a selection. -/
private lemma selection_of_ramsey_family {E : Set (Set ℕ)}
    (hR : ¬ ∃ σ : MaidenStrategy (Set ℕ) ℕ, IsStrategyInto E σ ∧
      IsWinningStrategy maidenDeathLegal (maidenLegal E) (maidenDeathWins E) σ)
    (y : ℕ → Set ℕ) (hyE : ∀ i, y i ∈ E) (hdec : ∀ i, y (i + 1) ⊆ y i) :
    ∃ f : ℕ → ℕ, Set.range f ∈ E ∧ f 0 ∈ y 0 ∧ ∀ n, f (n + 1) ∈ y (f n) := by
  by_contra hcon
  refine hR ⟨selectionStrategy y, fun h _ => ?_, ?_⟩
  · unfold selectionStrategy
    exact hyE _
  · have hAnti : Antitone y := antitone_nat_of_succ_le fun n => hdec n
    intro r hfol hDL
    unfold FollowsStrategy at hfol
    unfold maidenDeathLegal at hDL
    have h0 : (r 0).1 = y 0 := by
      rw [hfol 0, runHistory_zero']
      simp [selectionStrategy]
    have hS : ∀ n, (r (n + 1)).1 = y (r n).2 := by
      intro n
      rw [hfol (n + 1), runHistory_succ'_I11_16]
      simp [selectionStrategy]
    have hmem : ∀ i, (r i).1 ∈ E := by
      intro i
      cases i with
      | zero => rw [h0]; exact hyE 0
      | succ j => rw [hS j]; exact hyE _
    have hsub : ∀ i, (r (i + 1)).1 ⊆ (r i).1 := by
      intro i
      cases i with
      | zero => rw [hS 0, h0]; exact hAnti (Nat.zero_le _)
      | succ j => rw [hS (j + 1), hS j]; exact hAnti (le_of_lt (hDL j).2)
    unfold maidenLegal maidenDeathWins
    refine ⟨fun i => ⟨hmem i, (hDL i).1, hsub i, (hDL i).2⟩, ?_⟩
    intro hDW
    refine hcon ⟨fun i => (r i).2, hDW, ?_, fun n => ?_⟩
    · show (r 0).2 ∈ y 0
      rw [← h0]
      exact (hDL 0).1
    · show (r (n + 1)).2 ∈ y (r n).2
      rw [← hS n]
      exact (hDL (n + 1)).1

/-- A free ultrafilter's family is a free family, and its members are its sets. -/
private lemma isFreeFamily_ultrafilter_sets {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) :
    IsFreeFamily (U : Filter ℕ).sets := by
  refine ⟨(U : Filter ℕ), hU, ?_⟩
  ext x
  change x ∈ (U : Filter ℕ) ↔ xᶜ ∉ (U : Filter ℕ)
  constructor
  · intro hx hc
    have h := Filter.inter_mem hx hc
    rw [Set.inter_compl_self] at h
    exact Filter.empty_notMem (U : Filter ℕ) h
  · intro hx
    by_contra h
    exact hx (Ultrafilter.compl_mem_iff_notMem.mpr h)

/-- The plays of a Maiden strategy against a fixed sequence of Death's numbers: the history of the first `n`
rounds, where the Maiden's move in each round is the strategy applied to the history before it. -/
private def playPrefix {β : Type} (σ : MaidenStrategy (Set ℕ) β) (d : ℕ → β) : ℕ → List (Set ℕ × β)
  | 0 => []
  | n + 1 => playPrefix σ d n ++ [(σ (playPrefix σ d n), d n)]

/-- The run in which the Maiden follows `σ` and Death plays `d n` in round `n`. -/
private def playRun {β : Type} (σ : MaidenStrategy (Set ℕ) β) (d : ℕ → β) : Run (Set ℕ) β :=
  fun n => (σ (playPrefix σ d n), d n)

private lemma runHistory_playRun {β : Type} (σ : MaidenStrategy (Set ℕ) β) (d : ℕ → β) (n : ℕ) :
    runHistory (playRun σ d) n = playPrefix σ d n := by
  induction n with
  | zero => simp [runHistory, playPrefix]
  | succ n ih => rw [runHistory_succ'_I11_16, ih]; rfl

private lemma followsStrategy_playRun {β : Type} (σ : MaidenStrategy (Set ℕ) β) (d : ℕ → β) :
    FollowsStrategy σ (playRun σ d) := by
  intro n
  rw [runHistory_playRun]
  rfl

private lemma playPrefix_mem {β : Type} {E : Set (Set ℕ)} {σ : MaidenStrategy (Set ℕ) β}
    (hσ : IsStrategyInto E σ) (d : ℕ → β) (n : ℕ) : ∀ p ∈ playPrefix σ d n, p.1 ∈ E := by
  induction n with
  | zero => simp [playPrefix]
  | succ n ih =>
    intro p hp
    simp only [playPrefix, List.mem_append, List.mem_singleton] at hp
    rcases hp with hp | rfl
    · exact ih p hp
    · exact hσ _ ih

/-- The strictly increasing enumeration of the finite set `{d 0, …, d (n-1)}` is `d` below `n`. -/
private lemma sort_image_range {d : ℕ → ℕ} (hd : StrictMono d) (n : ℕ) :
    ((Finset.range n).image d).sort (· ≤ ·) = (List.range n).map d := by
  refine List.Perm.eq_of_pairwise' (r := fun a b : ℕ => a ≤ b) ?_ ?_ ?_
  · exact Finset.pairwise_sort _ _
  · exact List.Pairwise.map d (fun a b h => (hd h).le) List.pairwise_lt_range
  · rw [List.perm_ext_iff_of_nodup (Finset.sort_nodup _ _) ((List.nodup_range).map hd.injective)]
    intro a
    simp [Finset.mem_sort]

/-- The sorted list of the finite set `s`, read as a sequence of numbers (with junk beyond its length). -/
private def seqOf_I11_16 (s : Finset ℕ) : ℕ → ℕ := fun i => (s.sort (· ≤ ·)).getD i 0

private lemma seqOf_image {d : ℕ → ℕ} (hd : StrictMono d) {n i : ℕ} (hi : i < n) :
    seqOf_I11_16 ((Finset.range n).image d) i = d i := by
  simp [seqOf_I11_16, sort_image_range hd n, List.getD_eq_getElem?_getD, hi]

/-- Two Death sequences that agree below `n` give the same history of length `n`. -/
private lemma playPrefix_congr {β : Type} (σ : MaidenStrategy (Set ℕ) β) {d d' : ℕ → β} (n : ℕ)
    (h : ∀ i < n, d i = d' i) : playPrefix σ d n = playPrefix σ d' n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [playPrefix]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

/-- The Maiden's move that a strategy makes after the finite set `s` of Death's numbers, Death having played
them in increasing order. -/
private def fSet (σ : MaidenStrategy (Set ℕ) ℕ) (s : Finset ℕ) : Set ℕ :=
  σ (playPrefix σ (seqOf_I11_16 s) s.card)

private lemma fSet_image {d : ℕ → ℕ} (hd : StrictMono d) (σ : MaidenStrategy (Set ℕ) ℕ) (n : ℕ) :
    fSet σ ((Finset.range n).image d) = σ (playPrefix σ d n) := by
  unfold fSet
  rw [Finset.card_image_of_injective _ hd.injective, Finset.card_range]
  exact congrArg σ (playPrefix_congr σ n (fun i hi => seqOf_image hd hi))

/-- Halbeisen 11.16(b), the Ramsey part, first half: a happy family has no winning Maiden strategy, because
Death can play the increasing enumeration of a diagonalising set. -/
private lemma no_winning_of_happy {F : Filter ℕ} (hF : IsFreeFilter F) (hH : IsHappyFamily F.sets) :
    ¬ ∃ σ : MaidenStrategy (Set ℕ) ℕ, IsStrategyInto F.sets σ ∧
      IsWinningStrategy maidenDeathLegal (maidenLegal F.sets) (maidenDeathWins F.sets) σ := by
  rintro ⟨σ, hσ, hwin⟩
  unfold IsWinningStrategy at hwin
  have hinf : ∀ x ∈ F, x.Infinite := ((isFreeFilter_iff F).1 hF).1
  have hfs : ∀ s : Finset ℕ, fSet σ s ∈ F.sets := fun s => hσ _ (playPrefix_mem hσ _ _)
  obtain ⟨x, hxE, hx0, hdiagStep⟩ := hH.2 (fSet σ) (fun s => hinf _ (hfs s)) (by
    intro y hy
    obtain ⟨t, ht, htfin, hsub⟩ := Filter.mem_generate_iff.1 hy
    refine Filter.mem_of_superset ((Filter.sInter_mem htfin).2 ?_) hsub
    intro u hu
    obtain ⟨s, rfl⟩ := ht hu
    exact hfs s)
  have hxinf : x.Infinite := hinf x hxE
  have hd : StrictMono (incEnum x) := strictMono_incEnum hxinf
  have hrange : Set.range (incEnum x) = x := range_incEnum hxinf
  have hmemx : ∀ n, incEnum x n ∈ x := fun n => by
    have h : incEnum x n ∈ Set.range (incEnum x) := Set.mem_range_self n
    rwa [hrange] at h
  have hmem : ∀ n, incEnum x n ∈ (playRun σ (incEnum x) n).1 := by
    intro n
    cases n with
    | zero =>
      have e0 : (playRun σ (incEnum x) 0).1 = fSet σ ∅ := by
        simp [playRun, fSet, playPrefix]
      rw [e0]
      exact hx0 (hmemx 0)
    | succ k =>
      have hbar : bar ((Finset.range (k + 1)).image (incEnum x)) = incEnum x k := by
        unfold bar
        apply le_antisymm
        · apply Finset.sup_le
          intro b hb
          obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hb
          have hjk : j ≤ k := Nat.lt_succ_iff.1 (Finset.mem_range.1 hj)
          exact hd.monotone hjk
        · exact Finset.le_sup (f := id)
            (Finset.mem_image_of_mem _ (Finset.mem_range.2 (Nat.lt_succ_self k)))
      have hstep := hdiagStep ((Finset.range (k + 1)).image (incEnum x)) (by
        rw [hbar]
        exact hmemx k)
      have hlt := hd (Nat.lt_succ_self k)
      have hnext : incEnum x (k + 1) ∈ x \ Set.Iio (bar ((Finset.range (k + 1)).image (incEnum x)) + 1) := by
        rw [hbar]
        exact ⟨hmemx _, Nat.not_lt.2 (Nat.succ_le_of_lt hlt)⟩
      have hfin := hstep hnext
      rw [fSet_image hd σ (k + 1)] at hfin
      exact hfin
  have hDL : maidenDeathLegal (playRun σ (incEnum x)) := by
    unfold maidenDeathLegal
    intro n
    exact ⟨hmem n, hd (Nat.lt_succ_self n)⟩
  have hDW : maidenDeathWins F.sets (playRun σ (incEnum x)) := by
    unfold maidenDeathWins
    show Set.range (incEnum x) ∈ F.sets
    rw [hrange]
    exact hxE
  exact (hwin (playRun σ (incEnum x)) (followsStrategy_playRun σ _) hDL).2 hDW

/-! ### Part (a): the P-point games -/

/-- The Maiden's move in the game with finite sets: the intersection of the first `n + 1` sets of a sequence
`y`, where `n` is the number of rounds played, minus the numbers Death has played. -/
private def pSigma (y : ℕ → Set ℕ) (h : List (Set ℕ × Finset ℕ)) : Set ℕ :=
  (⋂ k ∈ Set.Iic h.length, y k) \ ⋃ p ∈ h, (p.2 : Set ℕ)

private lemma finite_biUnion_snd : ∀ h : List (Set ℕ × Finset ℕ), (⋃ p ∈ h, (p.2 : Set ℕ)).Finite
  | [] => by simp
  | a :: t => by
    have ih := finite_biUnion_snd t
    have e : (⋃ p ∈ a :: t, (p.2 : Set ℕ)) = (a.2 : Set ℕ) ∪ ⋃ p ∈ t, (p.2 : Set ℕ) := by
      simp
    rw [e]
    exact (Finset.finite_toSet _).union ih

private lemma pSigma_mem {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {y : ℕ → Set ℕ}
    (hy : ∀ n, y n ∈ U) (h : List (Set ℕ × Finset ℕ)) : pSigma y h ∈ (U : Filter ℕ) := by
  unfold pSigma
  rw [Set.sdiff_eq]
  refine Filter.inter_mem ?_ ?_
  · exact (Filter.biInter_mem (Set.finite_Iic _)).2 (fun n _ => hy n)
  · apply ((isFreeFilter_iff (U : Filter ℕ)).1 hU).2
    rw [compl_compl]
    exact finite_biUnion_snd h

private lemma mem_pSigma_iff (y : ℕ → Set ℕ) (h : List (Set ℕ × Finset ℕ)) (a : ℕ) :
    a ∈ pSigma y h ↔ (∀ k ≤ h.length, a ∈ y k) ∧ ∀ p ∈ h, a ∉ p.2 := by
  unfold pSigma
  simp

private lemma mem_run_iff {y : ℕ → Set ℕ} {r : Run (Set ℕ) (Finset ℕ)}
    (hfol : FollowsStrategy (pSigma y) r) (n a : ℕ) :
    a ∈ (r n).1 ↔ (∀ k ≤ n, a ∈ y k) ∧ ∀ j < n, a ∉ (r j).2 := by
  rw [hfol n, mem_pSigma_iff]
  simp [runHistory]

/-- Halbeisen 11.16(a), the easy half: when `U` is not a P-point, the Maiden wins the game with finite sets
by playing `pSigma` for a witnessing sequence. -/
private lemma exists_winning_of_not_ppoint {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U)
    (hnP : ¬ IsPPointUltrafilter U) :
    ∃ σ : MaidenStrategy (Set ℕ) (Finset ℕ), IsStrategyInto (U : Filter ℕ).sets σ ∧
      IsWinningStrategy maidenStarDeathLegal (maidenStarLegal (U : Filter ℕ).sets)
        (maidenStarDeathWins (U : Filter ℕ).sets) σ := by
  have hT := (isPPointUltrafilter_tfae_family U hU).out 1 2
  have hnot : ¬ (∀ x_fam : ℕ → Set ℕ, (∀ n, x_fam n ∈ U) →
      ∃ x ∈ U, ∀ n, AlmostSubset x (x_fam n)) :=
    fun h => hnP (hT.2 h)
  obtain ⟨y, hy⟩ := not_forall.1 hnot
  obtain ⟨hyU, hy⟩ := not_imp.1 hy
  refine ⟨pSigma y, fun h _ => pSigma_mem hU hyU h, ?_⟩
  intro r hfol hDL
  unfold maidenStarDeathLegal at hDL
  have hmem : ∀ n, (r n).1 ∈ (U : Filter ℕ) := fun n => by
    rw [hfol n]
    exact pSigma_mem hU hyU _
  unfold maidenStarLegal maidenStarDeathWins
  refine ⟨fun i => ⟨hmem i, hDL i, ?_⟩, ?_⟩
  · intro a ha
    have ha' := (mem_run_iff hfol (i + 1) a).1 ha
    refine ⟨(mem_run_iff hfol i a).2 ⟨fun k hk => ha'.1 k (by omega), fun j hj => ha'.2 j (by omega)⟩, ?_⟩
    intro hmemU
    obtain ⟨j, hji, haj⟩ := Set.mem_iUnion₂.1 hmemU
    exact ha'.2 j (by omega) haj
  · intro hZ
    have hfin : ∀ n, AlmostSubset (⋃ i, (↑(r i).2 : Set ℕ)) (y n) := by
      intro n
      unfold AlmostSubset
      refine ((Set.finite_Iic n).biUnion fun j _ => (r j).2.finite_toSet).subset ?_
      rintro a ⟨haZ, hay⟩
      obtain ⟨j, haj⟩ := Set.mem_iUnion.1 haZ
      by_cases hjn : j ≤ n
      · exact Set.mem_iUnion₂.2 ⟨j, Set.mem_Iic.2 hjn, haj⟩
      · exfalso
        have haj' := hDL j haj
        exact hay (((mem_run_iff hfol j a).1 haj').1 n (by omega))
    exact hy ⟨_, hZ, hfin⟩

/-! ### Part (a): the sparse Death schedule -/

/-- The Maiden's possible moves after `n` rounds when Death's earlier moves are subsets of `n`. -/
private def reachSet (σ : MaidenStrategy (Set ℕ) (Finset ℕ)) (n : ℕ) : Set (Set ℕ) :=
  (fun e : Fin n → Finset ℕ => σ (playPrefix σ (fun i => if h : i < n then e ⟨i, h⟩ else ∅) n)) ''
    Set.pi Set.univ (fun _ : Fin n => ((Finset.range n).powerset : Set (Finset ℕ)))

private lemma reachSet_finite (σ : MaidenStrategy (Set ℕ) (Finset ℕ)) (n : ℕ) :
    (reachSet σ n).Finite :=
  (Set.Finite.pi (fun _ : Fin n => Finset.finite_toSet _)).image _

private lemma mem_reachSet {σ : MaidenStrategy (Set ℕ) (Finset ℕ)} {n : ℕ} {d : ℕ → Finset ℕ}
    (hd : ∀ i < n, d i ⊆ Finset.range n) : σ (playPrefix σ d n) ∈ reachSet σ n := by
  refine ⟨fun i : Fin n => d i, fun i _ => Finset.mem_coe.2 (Finset.mem_powerset.2 (hd i i.2)), ?_⟩
  dsimp only
  congr 1
  exact playPrefix_congr σ n (fun i hi => by simp [hi])

/-- The intersection of the reachable Maiden moves at stage `n`, a member of the ultrafilter. -/
private lemma sInter_reachSet_mem {U : Ultrafilter ℕ} (σ : MaidenStrategy (Set ℕ) (Finset ℕ))
    (hσ : IsStrategyInto (U : Filter ℕ).sets σ) (n : ℕ) :
    (⋂₀ reachSet σ n) ∈ (U : Filter ℕ) := by
  refine (Filter.sInter_mem (reachSet_finite σ n)).2 ?_
  rintro t ⟨e, -, rfl⟩
  exact hσ _ (playPrefix_mem hσ _ _)

/-- Death's move in the schedule: at an active time `k (2 j + c)` he plays the points of `ys` in
`[k (2 j + c + 1), k (2 j + c + 2))`; at other times he plays nothing. -/
private noncomputable def deathMove (k : ℕ → ℕ) (c : ℕ) (ys : Set ℕ) (n : ℕ) : Finset ℕ :=
  if h : ∃ j, k (2 * j + c) = n then
    (Finset.Ico (k (2 * h.choose + c + 1)) (k (2 * h.choose + c + 2))).filter (· ∈ ys)
  else ∅

private lemma deathMove_active {k : ℕ → ℕ} (hk : StrictMono k) (c : ℕ) (ys : Set ℕ) (j : ℕ) :
    deathMove k c ys (k (2 * j + c)) =
      (Finset.Ico (k (2 * j + c + 1)) (k (2 * j + c + 2))).filter (· ∈ ys) := by
  unfold deathMove
  split_ifs with h
  · have hch : h.choose = j := by
      have h1 := hk.injective h.choose_spec
      omega
    rw [hch]
  · exact absurd ⟨j, rfl⟩ h

private lemma deathMove_inactive {k : ℕ → ℕ} (c : ℕ) (ys : Set ℕ) {n : ℕ}
    (h : ∀ j, k (2 * j + c) ≠ n) : deathMove k c ys n = ∅ := by
  unfold deathMove
  split_ifs with hc
  · exact absurd hc (fun ⟨j, hj⟩ => h j hj)
  · rfl

/-- The intervals used by Death, for the parity `c`. -/
private def ivSet (k : ℕ → ℕ) (c : ℕ) : Set ℕ :=
  {x | ∃ j, x ∈ Set.Ico (k (2 * j + c + 1)) (k (2 * j + c + 2))}

/-- The two parity classes of the intervals `[k m, k (m + 1))` cover `ω` when `k 0 = 0`. -/
private lemma cover_ivSet (k : ℕ → ℕ) (hk : StrictMono k) (hk0 : k 0 = 0) (x : ℕ) :
    x ∈ ivSet k 0 ∨ x ∈ ivSet k 1 ∨ x < k 1 := by
  classical
  have hex : ∃ m, x < k m := ⟨x + 1, lt_of_lt_of_le (Nat.lt_succ_self x) (hk.id_le _)⟩
  have hspec := Nat.find_spec hex
  have hmin : ∀ m < Nat.find hex, ¬ x < k m := fun m hm => Nat.find_min hex hm
  generalize hq : Nat.find hex = q at hspec hmin
  cases q with
  | zero => rw [hk0] at hspec; exact absurd hspec (Nat.not_lt_zero x)
  | succ p =>
    have hp : k p ≤ x := not_lt.1 (hmin p (Nat.lt_succ_self p))
    obtain ⟨j, hj | hj⟩ := Nat.even_or_odd' p
    · subst hj
      cases j with
      | zero =>
        right; right
        simpa using hspec
      | succ j' =>
        right; left
        refine ⟨j', ⟨?_, ?_⟩⟩
        · have e : 2 * j' + 1 + 1 = 2 * (j' + 1) := by omega
          rw [e]; exact hp
        · have e : 2 * j' + 1 + 2 = 2 * (j' + 1) + 1 := by omega
          rw [e]; exact hspec
    · subst hj
      left
      exact ⟨j, ⟨hp, hspec⟩⟩

/-- The schedule of Death's numbers yields a Death-legal run in which Death's union is a member of `U`,
against any winning strategy: this is the heart of part (a). -/
private lemma death_case {U : Ultrafilter ℕ} (σ : MaidenStrategy (Set ℕ) (Finset ℕ))
    (hwin : IsWinningStrategy maidenStarDeathLegal (maidenStarLegal (U : Filter ℕ).sets)
      (maidenStarDeathWins (U : Filter ℕ).sets) σ)
    (Y : ℕ → Set ℕ)
    (hYreach : ∀ (d : ℕ → Finset ℕ) (n : ℕ), (∀ i < n, d i ⊆ Finset.range n) →
      Y n ⊆ σ (playPrefix σ d n))
    (ys : Set ℕ) (k : ℕ → ℕ) (hk : StrictMono k) (F : ℕ → ℕ) (hkF : ∀ m, k (m + 1) = F (k m))
    (hYsub : ∀ n, ys \ Set.Iio (F n) ⊆ Y n) (c : ℕ) (hA : ys ∩ ivSet k c ∈ (U : Filter ℕ)) :
    False := by
  -- Death's earlier moves lie below the current active time.
  have hE1 : ∀ j i, i < k (2 * j + c) → ∀ x ∈ deathMove k c ys i, x < k (2 * j + c) := by
    intro j i hi x hx
    by_cases hact : ∃ j', k (2 * j' + c) = i
    · obtain ⟨j', rfl⟩ := hact
      rw [deathMove_active hk c ys j'] at hx
      rw [Finset.mem_filter, Finset.mem_Ico] at hx
      have hjj : j' < j := by
        have := (hk.lt_iff_lt).1 hi
        omega
      have hmono : k (2 * j' + c + 2) ≤ k (2 * j + c) := hk.monotone (by omega)
      omega
    · rw [deathMove_inactive c ys (fun j' h => hact ⟨j', h⟩)] at hx
      simp at hx
  have hD1 : ∀ n, ↑(deathMove k c ys n) ⊆ σ (playPrefix σ (deathMove k c ys) n) := by
    intro n
    by_cases hact : ∃ j, k (2 * j + c) = n
    · obtain ⟨j, rfl⟩ := hact
      have hb : ∀ i < k (2 * j + c), deathMove k c ys i ⊆ Finset.range (k (2 * j + c)) :=
        fun i hi x hx => Finset.mem_range.2 (hE1 j i hi x hx)
      refine Set.Subset.trans ?_ (hYreach _ _ hb)
      intro x hx
      rw [Finset.mem_coe, deathMove_active hk c ys j, Finset.mem_filter, Finset.mem_Ico] at hx
      apply hYsub (k (2 * j + c))
      refine ⟨hx.2, ?_⟩
      rw [← hkF (2 * j + c)]
      exact not_lt.2 hx.1.1
    · rw [deathMove_inactive c ys (fun j h => hact ⟨j, h⟩)]
      simp
  have hDU : (⋃ i, (↑(deathMove k c ys i) : Set ℕ)) ∈ (U : Filter ℕ) := by
    refine Filter.mem_of_superset hA ?_
    rintro x ⟨hxys, j, hxj⟩
    refine Set.mem_iUnion.2 ⟨k (2 * j + c), ?_⟩
    rw [deathMove_active hk c ys j]
    exact Finset.mem_coe.2 (Finset.mem_filter.2 ⟨Finset.mem_Ico.2 hxj, hxys⟩)
  unfold IsWinningStrategy at hwin
  have hDL : maidenStarDeathLegal (playRun σ (deathMove k c ys)) := by
    unfold maidenStarDeathLegal
    exact hD1
  exact (hwin _ (followsStrategy_playRun σ _) hDL).2 hDU


/-- Helper: a sequence with `k 0 = 0` and `k (m + 1) = F (k m)`, strictly increasing when `n < F n`. -/
private lemma exists_iterate_seq (F : ℕ → ℕ) (hF : ∀ n, n < F n) :
    ∃ k : ℕ → ℕ, StrictMono k ∧ k 0 = 0 ∧ ∀ m, k (m + 1) = F (k m) :=
  ⟨fun m => F^[m] 0,
    strictMono_nat_of_lt_succ fun m => by
      show F^[m] 0 < F^[m + 1] 0
      rw [Function.iterate_succ_apply']
      exact hF _,
    rfl,
    fun m => by
      show F^[m + 1] 0 = F (F^[m] 0)
      rw [Function.iterate_succ_apply']⟩

/-- Halbeisen 11.16(a), the hard half: when `U` is a P-point, Death wins against every strategy for the Maiden
in the game with finite sets. -/
private lemma not_winning_of_ppoint {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U)
    (hP : IsPPointUltrafilter U) :
    ¬ ∃ σ : MaidenStrategy (Set ℕ) (Finset ℕ), IsStrategyInto (U : Filter ℕ).sets σ ∧
      IsWinningStrategy maidenStarDeathLegal (maidenStarLegal (U : Filter ℕ).sets)
        (maidenStarDeathWins (U : Filter ℕ).sets) σ := by
  rintro ⟨σ, hσ, hwin⟩
  have hP3 := ((isPPointUltrafilter_tfae_family U hU).out 1 3).1 hP
  obtain ⟨f, ys, hysU, hsubf⟩ := hP3 (fun n => ⋂₀ reachSet σ n) (fun n => sInter_reachSet_mem σ hσ n)
  obtain ⟨F, hFdef⟩ : ∃ F : ℕ → ℕ, ∀ n, F n = f n + n + 1 := ⟨fun n => f n + n + 1, fun n => rfl⟩
  have hFgt : ∀ n, n < F n := fun n => by rw [hFdef]; omega
  have hFf : ∀ n, f n ≤ F n := fun n => by rw [hFdef]; omega
  obtain ⟨k, hk, hk0, hkF⟩ := exists_iterate_seq F hFgt
  have hYsub : ∀ n, ys \ Set.Iio (F n) ⊆ ⋂₀ reachSet σ n := fun n x hx =>
    hsubf n ⟨hx.1, fun h => hx.2 (lt_of_lt_of_le (Set.mem_Iio.1 h) (hFf n))⟩
  have hYreach : ∀ (d : ℕ → Finset ℕ) (n : ℕ), (∀ i < n, d i ⊆ Finset.range n) →
      (⋂₀ reachSet σ n) ⊆ σ (playPrefix σ d n) := fun d n hd => Set.sInter_subset_of_mem (mem_reachSet hd)
  have hcov := cover_ivSet k hk hk0
  by_cases hI0 : ivSet k 0 ∈ (U : Filter ℕ)
  · exact death_case σ hwin (fun n => ⋂₀ reachSet σ n) hYreach ys k hk F hkF hYsub 0
      (Filter.inter_mem hysU hI0)
  · have hI1 : ivSet k 1 ∈ (U : Filter ℕ) := by
      have hc : (ivSet k 0)ᶜ ∈ (U : Filter ℕ) := Ultrafilter.compl_mem_iff_notMem.2 hI0
      have hici : Set.Ici (k 1) ∈ (U : Filter ℕ) := by
        apply ((isFreeFilter_iff (U : Filter ℕ)).1 hU).2
        rw [Set.compl_Ici]
        exact Set.finite_Iio _
      refine Filter.mem_of_superset (Filter.inter_mem hc hici) ?_
      rintro x ⟨hx0, hx1⟩
      rcases hcov x with h | h | h
      · exact absurd h hx0
      · exact h
      · exact absurd (Set.mem_Ici.1 hx1) (not_le.2 h)
    exact death_case σ hwin (fun n => ⋂₀ reachSet σ n) hYreach ys k hk F hkF hYsub 1
      (Filter.inter_mem hysU hI1)

/-- Halbeisen 11.16(a). Fix a free ultrafilter `U` on `ω`. Its being a P-point is equivalent to its collection of
members being a P-family. -/
theorem isPPointUltrafilter_iff_isPFamily_sets (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    IsPPointUltrafilter U ↔ IsPFamily (U : Filter ℕ).sets := by
  constructor
  · intro hP
    exact ⟨isFreeFamily_ultrafilter_sets hU, fun h => not_winning_of_ppoint hU hP h⟩
  · intro hPF
    by_contra hnP
    exact hPF.2 (exists_winning_of_not_ppoint hU hnP)

/-- Halbeisen 11.16(b). Fix a free ultrafilter `U` on `ω`. Its being a Ramsey ultrafilter is equivalent to its
collection of members being a Ramsey family. -/
theorem isRamseyUltrafilter_iff_isRamseyFamily_sets (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    IsRamseyUltrafilter U ↔ IsRamseyFamily (U : Filter ℕ).sets := by
  have hT := (ramsey_iff_partition_iff_happy U hU).out 1 3
  rw [hT]
  have hfree := isFreeFamily_ultrafilter_sets hU
  constructor
  · intro hH
    exact ⟨hfree, no_winning_of_happy hU hH⟩
  · intro hR
    refine (isHappyFamily_iff_decreasing_sequence_selection hfree).2 fun y hyE hdec => ?_
    exact selection_of_ramsey_family hR.2 y hyE hdec

end Halbeisen

end I11_16
