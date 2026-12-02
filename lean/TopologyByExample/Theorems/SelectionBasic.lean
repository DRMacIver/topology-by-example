/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SelectionPrinciples
public import Mathlib.Data.Set.Countable

/-!
# Countable spaces and basic selection implications

Countable spaces are Rothberger. Hurewicz spaces are Menger, with the case
of an input cover admitting a finite subcover treated separately. The proof
uses actual finite subfamilies and the family of their members, not a list
in which repetition changes the meaning of a gamma cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.SelectionPrinciples

universe u
variable {X : Type u} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- A nonempty nontrivial cover can exist only on a nonempty type. -/
theorem IsCover.nonempty_type {𝒰 : Set (Set X)} (h𝒰 : IsCover 𝒰) : Nonempty X := by
  obtain ⟨U, hU⟩ := h𝒰.nonempty
  have hne : U ≠ univ := fun h ↦ h𝒰.not_univ (h ▸ hU)
  obtain ⟨x, _⟩ := nonempty_compl.mpr hne
  exact ⟨x⟩

/-- Every countable space has the Rothberger property. -/
theorem rothberger_of_countable [Countable X] : Rothberger X := by
  classical
  intro 𝒰 h𝒰
  let : Nonempty X := (h𝒰 0).toIsCover.nonempty_type
  obtain ⟨e, he⟩ := exists_surjective_nat X
  choose U hU hx using fun n ↦ (h𝒰 n).covers (e n)
  refine ⟨U, hU, ⟨⟨range_nonempty U, ?_, ?_⟩, ?_⟩⟩
  · intro x
    obtain ⟨n, rfl⟩ := he x
    exact ⟨U n, mem_range_self n, hx n⟩
  · rintro ⟨n, hn⟩
    exact (h𝒰 n).not_univ (hn ▸ hU n)
  · rintro V ⟨n, rfl⟩
    exact (h𝒰 n).isOpen _ (hU n)

/-- Finite selections form an open cover when their members cover every point. -/
theorem isOpenCover_iUnion_selections [Nonempty X]
    {𝒰 : ℕ → Set (Set X)} (h𝒰 : ∀ n, IsOpenCover (𝒰 n))
    (F : ℕ → Finset (Set X)) (hF : ∀ n, (↑(F n) : Set (Set X)) ⊆ 𝒰 n)
    (hc : ∀ x, ∃ n, ∃ U ∈ F n, x ∈ U) :
    IsOpenCover (⋃ n, (↑(F n) : Set (Set X))) := by
  classical
  refine ⟨⟨?_, ?_, ?_⟩, ?_⟩
  · obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨n, U, hU, _⟩ := hc x
    exact ⟨U, mem_iUnion.mpr ⟨n, hU⟩⟩
  · intro x
    obtain ⟨n, U, hU, hx⟩ := hc x
    exact ⟨U, mem_iUnion.mpr ⟨n, hU⟩, hx⟩
  · intro h
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    exact (h𝒰 n).not_univ (hF n hn)
  · intro U hU
    obtain ⟨n, hn⟩ := mem_iUnion.mp hU
    exact (h𝒰 n).isOpen U (hF n hn)

/-- Finite-union selection into open covers implies the Menger property. -/
theorem menger_of_uFinite_open_open
    (h : UFinite (openCovers X) (openCovers X)) : Menger X := by
  classical
  intro 𝒰 h𝒰
  let : Nonempty X := (h𝒰 0).toIsCover.nonempty_type
  by_cases hn : ∀ n, NoFiniteSubcover (𝒰 n)
  · obtain ⟨F, hF, hc⟩ := h 𝒰 h𝒰 hn
    refine ⟨F, hF, isOpenCover_iUnion_selections h𝒰 F hF ?_⟩
    intro x
    obtain ⟨V, ⟨n, rfl⟩, hx⟩ := hc.covers x
    obtain ⟨U, hU, hxU⟩ := hx
    exact ⟨n, U, hU, hxU⟩
  · simp only [NoFiniteSubcover, not_forall, not_ne_iff, exists_prop] at hn
    obtain ⟨n, F, hF, hc⟩ := hn
    let G : ℕ → Finset (Set X) := fun k ↦ if k = n then F else ∅
    have hG : ∀ k, (↑(G k) : Set (Set X)) ⊆ 𝒰 k := by
      intro k
      by_cases hk : k = n
      · simpa [G, hk] using hF
      · simp only [G, ite_eq_right hk, Finset.coe_empty, empty_subset]
    refine ⟨G, hG, isOpenCover_iUnion_selections h𝒰 G hG ?_⟩
    intro x
    have hx : x ∈ ⋃₀ (↑F : Set (Set X)) := hc.symm ▸ mem_univ x
    obtain ⟨U, hU, hxU⟩ := hx
    exact ⟨n, U, by simpa [G] using hU, hxU⟩

/-- Every Hurewicz space is Menger. -/
theorem Hurewicz.menger (h : Hurewicz X) : Menger X :=
  menger_of_uFinite_open_open (h.mono subset_rfl (fun _ h ↦ h.1))

/-- Every countable space is Menger. -/
theorem menger_of_countable [Countable X] : Menger X := rothberger_of_countable.menger

end TopologyByExample.SelectionPrinciples
