/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.LiftSpread
import Mathlib.Tactic.TypeStar

/-!
# Countable extent through discrete and finite fibres

A continuous surjection with discrete fibres preserves countable
extent. A finite-to-one open continuous surjection also reflects
it when the domain is T₁ and all its closed sets are Gδ.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace FiniteOpen

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (ho : IsOpenMap f) (hf : ∀ y, (f ⁻¹' {y}).Finite)

open scoped Filter

theorem extent_image (hc : Continuous f) (hs : Surjective f)
    (hd : ∀ y, IsDiscrete (f ⁻¹' {y}))
    (h : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    ∀ s : Set Y, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  apply countableExtent_iff.mpr
  intro A ha he
  have hc' := countableExtent_iff.mp h (f ⁻¹' A) (ha.preimage hc)
  suffices IsDiscrete (f ⁻¹' A) from
    ((hc' this).image f).mono (image_preimage_eq A hs).symm.subset
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  intro x hx
  obtain ⟨U, hu, hu'⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp he _ hx
  obtain ⟨V, hv, hv'⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hd (f x)) x rfl
  refine ⟨f ⁻¹' U ∩ V, (hu.preimage hc).inter hv, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨⟨(hu'.symm.subset rfl).1, (hv'.symm.subset rfl).1⟩, hx⟩)⟩
  exact fun z hz ↦ hv'.subset ⟨hz.1.2, hu'.subset ⟨hz.1.1, hz.2⟩⟩

include ho hf

theorem extent [T1Space X] [GDeltaSpace X] (hc : Continuous f) (hs : Surjective f) :
    (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ↔
      ∀ s : Set Y, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  refine ⟨extent_image hc hs (fun y ↦ (hf y).isDiscrete), fun h ↦ ?_⟩
  have : T1Space Y := ⟨fun y ↦
    (ho.isQuotientMap hc hs).isClosed_preimage.mp (hf y).isClosed⟩
  have := gdelta_space ho hf hc hs
  have := GDeltaSpace.countableSpread h
  have := spread ho hf
  exact countableExtent_of_countableSpread

end FiniteOpen

end TopologyByExample.BoundaryGerms
