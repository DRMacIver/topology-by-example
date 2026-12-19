/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# The rigid continuum cube is connected

Every power of a contractible space is contractible (the coordinatewise contraction), so the
continuum cube `I^I` and its product with `I` are contractible. The rigid dendrite attachment
over a contractible base is connected, hence so is the rigid continuum cube.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample

/-- Every power of a contractible space is contractible. -/
theorem pi_contractibleSpace {ι X : Type*} [TopologicalSpace X] [ContractibleSpace X] :
    ContractibleSpace (ι → X) := by
  rw [contractible_iff_id_nullhomotopic] at *
  obtain ⟨x₀, ⟨H⟩⟩ := ‹∃ x₀ : X, _›
  exact ⟨fun _ ↦ x₀, ⟨{
    toFun := fun p i ↦ H (p.1, p.2 i)
    continuous_toFun := continuous_pi fun i ↦
      H.continuous.comp (continuous_fst.prodMk ((continuous_apply i).comp continuous_snd))
    map_zero_left := fun f ↦ funext fun i ↦ H.map_zero_left (f i)
    map_one_left := fun f ↦ funext fun i ↦ H.map_one_left (f i) }⟩⟩

/-- The rigid continuum cube is connected. -/
theorem Spaces.RigidContinuumCube.preconnectedSpace :
    PreconnectedSpace Spaces.RigidContinuumCube.Space := by
  have : ContractibleSpace unitInterval := PolishSpaces.unitInterval_contractible
  have : ContractibleSpace ContinuumCube := pi_contractibleSpace
  exact RigidAttachment.preconnectedSpace

end TopologyByExample
