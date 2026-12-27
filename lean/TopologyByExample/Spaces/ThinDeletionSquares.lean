/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionModels
public import TopologyByExample.Spaces.ThinDeletionLocal
public import TopologyByExample.Spaces.ThinDeletionRectangle
public import TopologyByExample.Spaces.ThinDeletionNoLocal
public import TopologyByExample.Spaces.ThinDeletionLift

/-!
# Connected Polish squares

Use the lifted homeomorphism to carry the conclusions for
squares to any homeomorphic original.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

/-- Homeomorphic to the square of a nontrivial crowded,
connected, locally connected Polish space. -/
def IsSquare (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y), PolishSpace Y ∧ Nontrivial Y ∧
    PerfectSpace Y ∧ ConnectedSpace Y ∧ LocallyConnectedSpace Y ∧ Nonempty (X ≃ₜ Y × Y)

theorem plane_square : IsSquare (ℝ × ℝ) :=
  ⟨ℝ, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    ⟨.refl _⟩⟩

theorem torus_square : IsSquare (Circle × Circle) := by
  have := Circle.nontrivial
  have := Circle.locallyPathConnectedSpace
  let := metrizableSpaceMetric Circle
  exact ⟨Circle, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, ⟨.refl _⟩⟩

theorem square_partition (h : IsSquare X) : ¬BiconnectedSpace (Space X κ) := by
  obtain ⟨Y, _, _, _, _, _, _, ⟨e⟩⟩ := h
  exact fun h' ↦ no_biconnected ((Homeomorph.biconnectedSpace_iff (lift κ e)).mp h')

theorem square_no_dispersion (h : IsSquare X) : ¬HasCountableDispersionSet (Space X κ) := by
  obtain ⟨Y, _, _, _, _, _, _, ⟨e⟩⟩ := h
  exact fun h' ↦ no_dispersion
    ((Homeomorph.hasCountableDispersionSet_iff (lift κ e)).mp h')

theorem square_local (h : IsSquare X) (hk : κ < 𝔠) :
    LocallyConnectedSpace (Space X κ) := by
  obtain ⟨Y, _, _, _, _, _, _, ⟨e⟩⟩ := h
  have := local_small (X := Y) hk
  exact (lift κ e).isOpenEmbedding.locallyConnectedSpace

theorem plane_local_one :
    LocallyConnectedSpace (Space (ℝ × ℝ) ℵ₁) ↔ (𝔠 : Cardinal.{0}) ≠ ℵ₁ :=
  ⟨fun h e ↦ no_local e.le h, fun h ↦ square_local plane_square
    (lt_of_le_of_ne aleph_one_le_continuum (Ne.symm h))⟩

end TopologyByExample.ThinDeletion
