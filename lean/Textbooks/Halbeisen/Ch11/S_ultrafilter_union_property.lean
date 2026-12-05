/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.S.ultrafilter_union_property: the union property of ultrafilters and positive sets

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

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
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
