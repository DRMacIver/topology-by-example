/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionBasic

/-!
# Dense sets in the refinement

Each nonempty refined open set contains a nonempty original
open set. This suffices for preserving all dense sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

/-- Every nonempty refined open contains a nonempty original open. -/
theorem inside {W : Set (Space X κ)} (hw : IsOpen W) (hne : W.Nonempty) :
    ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ toBase ⁻¹' V ⊆ W := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨U, hu, hx, E, he, hs⟩ := isOpen_iff.mp hw x hx
  exact ⟨U \ closure E, hu.sdiff isClosed_closure, open_piece hu ⟨_, hx⟩
    (mem_ideal.mp he).1, fun y hy ↦ hs (a := toBase y)
      ⟨hy.1, fun h ↦ hy.2 (subset_closure h)⟩⟩

theorem dense_iff {D : Set (Space X κ)} : Dense D ↔ Dense (toBase '' D) := by
  constructor
  · intro hd
    exact (toBase.surjective.denseRange).dense_image continuous_toBase hd
  intro hd
  rw [dense_iff_inter_open]
  intro W hw hne
  obtain ⟨V, hv, hnv, hs⟩ := inside hw hne
  obtain ⟨_, hx, x, hxd, rfl⟩ := hd.inter_open_nonempty V hv hnv
  exact ⟨x, hs hx, hxd⟩

/-- The dense sets agree, and nonempty refined open sets contain nonempty original ones. -/
theorem dense_and_inside :
    (∀ D : Set (Space X κ), Dense D ↔ Dense (toBase '' D)) ∧
      ∀ W : Set (Space X κ), IsOpen W → W.Nonempty →
        ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ toBase ⁻¹' V ⊆ W :=
  ⟨fun _ ↦ dense_iff, fun _ ↦ inside⟩

theorem dense_preimage {D : Set X} :
    Dense (toBase (J := ideal X κ) ⁻¹' D) ↔ Dense D := by
  rw [dense_iff, image_preimage_eq _ toBase.surjective]

theorem separable [SeparableSpace X] : SeparableSpace (Space X κ) := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  exact ⟨_, hc.preimage toBase.injective, dense_preimage.mpr hd⟩

theorem separable_iff : SeparableSpace (Space X κ) ↔ SeparableSpace X := by
  refine ⟨fun h ↦ ?_, fun _ ↦ separable⟩
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (Space X κ)
  exact ⟨_, hc.image toBase, dense_iff.mp hd⟩

end TopologyByExample.ThinDeletion
