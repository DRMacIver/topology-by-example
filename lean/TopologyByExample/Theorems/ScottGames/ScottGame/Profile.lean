/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Subbase

/-!
# A subbase for spaces described by heights and profiles

Every point misses only countably many rational height conditions and
countably many tests for absence of a token.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ScottGame

variable {X A : Type} [TopologicalSpace X]

/-- The subbase consists of all height cuts and all single-token tests. -/
theorem tests (h : X → ℚ) (E : X → Set A)
    (hh : ∀ t, IsOpen {x | t < h x}) (he : ∀ a, IsOpen {x | a ∉ E x})
    (hc : ∀ x, (E x).Countable)
    (hb : ∀ V, IsOpen V → ∀ x ∈ V, ∃ t, ∃ F : Finset A, t < h x ∧
      (∀ a ∈ F, a ∉ E x) ∧ ∀ y, t < h y → (∀ a ∈ F, a ∉ E y) → y ∈ V) :
    CountableMisses (Sum.elim (fun t ↦ {x | t < h x}) fun a ↦ {x | a ∉ E x}) := by
  classical
  let B := Sum.elim (fun t ↦ {x | t < h x}) fun a ↦ {x | a ∉ E x}
  constructor
  · exact Sum.rec hh he
  · intro x
    apply ((countable_range (Sum.inl : ℚ → ℚ ⊕ A)).union
      ((hc x).image (Sum.inr : A → ℚ ⊕ A))).mono
    rintro (t | a) hm
    · exact Or.inl (mem_range_self t)
    exact Or.inr ⟨_, not_not.mp hm, rfl⟩
  intro V ho x hx
  obtain ⟨t, F, ht, ha, hs⟩ := hb V ho x hx
  let D := insert (Sum.inl t) ((Sum.inr : A → ℚ ⊕ A) '' (F : Set A))
  refine ⟨D, (F.finite_toSet.image _).insert _, mem_iInter₂.mpr ?_, fun y hy ↦ ?_⟩
  · rintro i (rfl | ⟨a, hi, rfl⟩)
    · exact ht
    exact ha a hi
  have hm (i) (hi : i ∈ D) : y ∈ B i := mem_iInter₂.mp hy i hi
  exact hs y (hm _ (mem_insert _ _)) fun a h' ↦ hm (Sum.inr a)
    (mem_insert_of_mem _ (mem_image_of_mem _ h'))

end TopologyByExample.ScottGame
