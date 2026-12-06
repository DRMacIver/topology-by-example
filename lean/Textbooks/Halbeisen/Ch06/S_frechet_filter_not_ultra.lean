/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch06

/-!
# Halbeisen 6.S.frechet_filter_not_ultra: the Fréchet filter and ideal over ω

The item says that the Fréchet filter on the subsets of ω is a non-principal filter but is not an ultrafilter,
and that the Fréchet ideal is not prime but is non-principal. The glossary objects `frechetFilter` and
`frechetIdeal` are used, and the non-principal notions are the glossary's `IsPrincipalBooleanFilter` and
`IsPrincipalBooleanIdeal`, each read with the glossary's filter or ideal predicate. The book gives an explicit
witness for the failure of ultrafilter-hood: the set of even numbers and its complement are both missing from the
Fréchet filter. This witness is the local definition `evenNumbers`, and the two membership facts are stated about
it. The ultrafilter claim is then stated as a separate theorem. The book's standing non-emptiness conditions and
its other degenerate-case conditions do not arise, since the objects are fixed. No hypothesis is added and nothing
is cited.

Nothing in the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF
/-- Halbeisen 6.S.frechet_filter_not_ultra (local). The set of all doubles of natural numbers, used as the
explicit witness in the book's argument that the Fréchet filter is not an ultrafilter. -/
def evenNumbers : Set ℕ := Set.range (fun n : ℕ => 2 * n)

/-- A set of natural numbers lies in the Fréchet filter exactly when its complement is finite. -/
private lemma mem_frechetFilter_iff (x : Set ℕ) : x ∈ frechetFilter ↔ xᶜ.Finite := by
  rw [frechetFilter, mem_dualOf]
  exact Iff.rfl

/-- The set of doubles is infinite, since doubling is injective on ℕ. -/
private lemma evenNumbers_infinite : evenNumbers.Infinite := by
  unfold evenNumbers
  exact Set.infinite_range_of_injective (fun a b (h : 2 * a = 2 * b) => by omega)

/-- The complement of the set of doubles contains all odd numbers, so it is infinite. -/
private lemma compl_evenNumbers_infinite : evenNumbersᶜ.Infinite :=
  Set.Infinite.mono (s := Set.range (fun n : ℕ => 2 * n + 1))
    (fun x hx => by
      obtain ⟨n, rfl⟩ := hx
      rintro ⟨m, hm⟩
      have hm' : 2 * m = 2 * n + 1 := hm
      omega)
    (Set.infinite_range_of_injective (fun a b (h : 2 * a + 1 = 2 * b + 1) => by omega))

/-- Halbeisen 6.S.frechet_filter_not_ultra. The Fréchet filter on the subsets of ω is a filter that is not
principal. -/
theorem frechetFilter_nonprincipal :
    IsBooleanFilter frechetFilter ∧ ¬ IsPrincipalBooleanFilter frechetFilter := by
  refine ⟨(isFilterOverOmega_iff_isBooleanFilter _).1 isFilterOverOmega_frechetFilter, ?_⟩
  rintro ⟨_, u, hu⟩
  have huF : u ∈ frechetFilter := by
    rw [hu]
    exact le_refl u
  rw [mem_frechetFilter_iff] at huF
  obtain ⟨n, hn⟩ : u.Nonempty := by
    by_contra h
    rw [Set.not_nonempty_iff_eq_empty] at h
    rw [h, Set.compl_empty] at huF
    exact Set.infinite_univ huF
  have hv : u \ {n} ∈ frechetFilter := by
    rw [mem_frechetFilter_iff]
    have hc : (u \ {n})ᶜ = uᶜ ∪ {n} := by
      ext x
      simp only [Set.mem_compl_iff, Set.mem_sdiff, Set.mem_union, Set.mem_singleton_iff]
      tauto
    rw [hc]
    exact huF.union (Set.finite_singleton n)
  rw [hu] at hv
  have hsub : u ≤ u \ {n} := hv
  have hnv : n ∈ u \ {n} := hsub hn
  exact hnv.2 (Set.mem_singleton n)

/-- Halbeisen 6.S.frechet_filter_not_ultra. The set of doubles does not belong to the Fréchet filter. -/
theorem evenNumbers_not_mem_frechetFilter : evenNumbers ∉ frechetFilter := by
  rw [mem_frechetFilter_iff]
  exact compl_evenNumbers_infinite

/-- Halbeisen 6.S.frechet_filter_not_ultra. The complement of the set of doubles does not belong to the
Fréchet filter. -/
theorem compl_evenNumbers_not_mem_frechetFilter : evenNumbersᶜ ∉ frechetFilter := by
  rw [mem_frechetFilter_iff, compl_compl]
  exact evenNumbers_infinite

/-- Halbeisen 6.S.frechet_filter_not_ultra. The Fréchet filter on the subsets of ω is not an ultrafilter. -/
theorem frechetFilter_not_ultrafilter : ¬ IsBooleanUltrafilter frechetFilter := by
  rintro ⟨_, hmax⟩
  rcases hmax evenNumbers with h | h
  · exact evenNumbers_not_mem_frechetFilter h
  · exact compl_evenNumbers_not_mem_frechetFilter h

/-- Halbeisen 6.S.frechet_filter_not_ultra. The Fréchet ideal on the subsets of ω is an ideal that is not
prime. -/
theorem frechetIdeal_not_prime : ¬ IsPrimeBooleanIdeal frechetIdeal := by
  rintro ⟨_, hp⟩
  rcases hp evenNumbers with h | h
  · have h' : evenNumbers.Finite := h
    exact evenNumbers_infinite h'
  · have h' : evenNumbersᶜ.Finite := h
    exact compl_evenNumbers_infinite h'

/-- Halbeisen 6.S.frechet_filter_not_ultra. The Fréchet ideal on the subsets of ω is an ideal that is not
principal. -/
theorem frechetIdeal_nonprincipal :
    IsBooleanIdeal frechetIdeal ∧ ¬ IsPrincipalBooleanIdeal frechetIdeal := by
  refine ⟨(isIdealOverOmega_iff_isBooleanIdeal _).1 isIdealOverOmega_frechetIdeal, ?_⟩
  rintro ⟨_, u, hu⟩
  have huI : u ∈ frechetIdeal := by
    rw [hu]
    exact le_refl u
  have huF : u.Finite := huI
  have hall : ∀ n : ℕ, n ∈ u := by
    intro n
    have h1 : ({n} : Set ℕ) ∈ frechetIdeal := Set.finite_singleton n
    rw [hu] at h1
    have h2 : ({n} : Set ℕ) ≤ u := h1
    exact h2 (Set.mem_singleton n)
  have huniv : u = Set.univ := Set.eq_univ_of_forall hall
  rw [huniv] at huF
  exact Set.infinite_univ huF

end Halbeisen
