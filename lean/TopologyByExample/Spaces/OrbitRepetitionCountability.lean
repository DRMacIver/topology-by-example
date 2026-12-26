/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionProjections
public import Mathlib.Topology.Metrizable.Basic

/-!
# Countability and metrization of orbit repetition spaces

The subspace and a coordinate line give the two directions in each criterion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

variable {X : Type*} [TopologicalSpace X] [Nonempty (Space X)]

/-- First countability is preserved and reflected. -/
theorem firstCountable_iff : FirstCountableTopology (Space X) ↔ FirstCountableTopology X := by
  obtain ⟨x⟩ := ‹Nonempty (Space X)›
  exact ⟨fun _ ↦ (embedding_line x 0).firstCountableTopology,
    fun _ ↦ IsEmbedding.subtypeVal.firstCountableTopology⟩

/-- Second countability is preserved and reflected. -/
theorem secondCountable_iff : SecondCountableTopology (Space X) ↔ SecondCountableTopology X := by
  obtain ⟨x⟩ := ‹Nonempty (Space X)›
  exact ⟨fun _ ↦ (embedding_line x 0).secondCountableTopology,
    fun _ ↦ IsEmbedding.subtypeVal.secondCountableTopology⟩

/-- Metrizability is preserved and reflected. -/
theorem metrizable_iff : MetrizableSpace (Space X) ↔ MetrizableSpace X := by
  obtain ⟨x⟩ := ‹Nonempty (Space X)›
  refine ⟨fun _ ↦ (embedding_line x 0).metrizableSpace, fun _ ↦ ?_⟩
  let := pseudoMetrizableSpaceUniformity X
  have := pseudoMetrizableSpaceUniformity_countably_generated X
  exact IsEmbedding.subtypeVal.metrizableSpace

/-- The Hausdorff property is preserved and reflected. -/
theorem hausdorff_iff : T2Space (Space X) ↔ T2Space X := by
  obtain ⟨x⟩ := ‹Nonempty (Space X)›
  exact ⟨fun _ ↦ (embedding_line x 0).t2Space, fun _ ↦ inferInstance⟩

end TopologyByExample.OrbitRepetition
