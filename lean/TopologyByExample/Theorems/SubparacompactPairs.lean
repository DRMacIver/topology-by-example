/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements
import Mathlib.Tactic.TypeStar

/-!
# Separating a pair from the diagonal

Order-one refinements in a subparacompact T₁ space separate each
off-diagonal pair from the diagonal by a Gδ set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CompactRemainders

/-- In a subparacompact T₁ space each off-diagonal pair belongs to a
countable intersection of open sets missing the diagonal. -/
theorem pair_gdelta {X : Type*} [TopologicalSpace X] [T1Space X]
    [hsp : SubparacompactSpace X] {x y : X} (hne : x ≠ y) :
    ∃ G : ℕ → Set (X × X), (∀ n, IsOpen (G n)) ∧ (∀ n, (x, y) ∈ G n) ∧
      (∀ z : X, ¬ ∀ n, (z, z) ∈ G n) := by
  let U : Set (Set X) := {({x} : Set X)ᶜ, ({y} : Set X)ᶜ}
  have ho : ∀ u ∈ U, IsOpen u := by
    rintro _ (rfl | rfl) <;> exact isClosed_singleton.isOpen_compl
  have hc : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun t ↦ mem_sUnion.mpr ?_
    by_cases ht : t = x
    · exact ⟨_, Or.inr rfl, ht.symm ▸ hne⟩
    exact ⟨_, Or.inl rfl, ht⟩
  obtain ⟨V, hv, hs⟩ := hsp.refineCover U ho hc
  choose A ha hx using fun n ↦ Refinements.member (hv n).cover x
  choose B hb hy using fun n ↦ Refinements.member (hv n).cover y
  refine ⟨fun n ↦ A n ×ˢ B n,
    fun n ↦ ((hv n).isOpen _ (ha n)).prod ((hv n).isOpen _ (hb n)),
    fun n ↦ ⟨hx n, hy n⟩, fun z hz ↦ ?_⟩
  obtain ⟨n, hn⟩ := hs z
  have he : A n = B n := hn ⟨ha n, (hz n).1⟩ ⟨hb n, (hz n).2⟩
  obtain ⟨u, (rfl | rfl), hsub⟩ := (hv n).refines _ (ha n)
  · exact hsub (hx n) rfl
  · exact hsub (he.symm ▸ hy n) rfl

end TopologyByExample.CompactRemainders
