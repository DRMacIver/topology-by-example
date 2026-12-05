/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11
import Halbeisen.Ch11.S_free_family_no_finite

/-!
# Halbeisen 11.S.free_family_intersections: free families closed under finite intersections

The item says that a free family is closed under finite intersections exactly when it is an ultrafilter on
`[ω]^ω`. The free family is the glossary predicate `IsFreeFamily`, and "ultrafilter on `[ω]^ω`" is the glossary
predicate `IsUltrafilterOnInfSubsets`, which asks that the family be the family of members of a free ultrafilter.
"Closed under finite intersections" is read literally: the intersection of the members of every finite subfamily
of `E` lies in `E`. The empty subfamily gives `ω`, so the condition includes `ω ∈ E`. The item is a single
equivalence, stated for a free family `E`; no deferred parts are formalized, and no hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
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
