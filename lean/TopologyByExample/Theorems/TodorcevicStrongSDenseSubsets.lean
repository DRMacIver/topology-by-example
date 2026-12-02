/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases

/-!
# Countable dense subsets under continuous images

These elementary forms keep the dense countable set inside the specified
subset. This is the hereditary separability condition, rather than the weaker
ambient notion of a set lying in the closure of an arbitrary countable set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A countable subset dense in a specified subset gives separability of that subspace. -/
theorem separableSpace_of_countable_dense_subset {X : Type*} [TopologicalSpace X]
    {S D : Set X} (hD : D.Countable) (hDS : D ⊆ S) (hSD : S ⊆ closure D) :
    SeparableSpace S := by
  let E : Set S := Subtype.val ⁻¹' D
  have hE : E.Countable := hD.preimage Subtype.val_injective
  have him : Subtype.val '' E = D := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact hy
    · intro hx
      exact ⟨⟨x, hDS hx⟩, hx, rfl⟩
  refine ⟨E, hE, ?_⟩
  intro x
  apply closure_subtype.2
  rw [him]
  exact hSD x.property

/-- Hereditary separability gives an internal countable dense set in a continuous image subset. -/
theorem exists_countable_dense_subset_of_continuous_image
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : ∀ S : Set X, ∃ D ⊆ S, D.Countable ∧ S ⊆ closure D)
    {f : X → Y} (hf : Continuous f) (S : Set Y) (hS : S ⊆ range f) :
    ∃ D ⊆ S, D.Countable ∧ S ⊆ closure D := by
  obtain ⟨E, hES, hEc, hE⟩ := hX (f ⁻¹' S)
  refine ⟨f '' E, ?_, hEc.image f, ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    exact hES hx
  · intro y hy
    obtain ⟨x, rfl⟩ := hS hy
    exact closure_subset_preimage_closure_image hf (hE hy)

end TopologyByExample
