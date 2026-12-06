/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.S.free_positive_description: positive sets of free filters and of ultrafilters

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

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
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
