/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionFan
public import TopologyByExample.Spaces.OrbitRepetitionProjections
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Theorems.CpTargetProducts

/-!
# Countable tightness separates the small and large cones

The cone contains the entire Cantor cube on a positive slice. The
coordinate line embeds it in the repetition space as well.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

variable {X : Type} [TopologicalSpace X]

/-- The embedded coordinate line transfers failures of countable tightness. -/
theorem not_countablyTight [Nonempty (Space X)] (h : ¬CountablyTightSpace X) :
    ¬ CountablyTightSpace (Space X) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty (Space X)›
  exact h (CompactHausdorff.countablyTight_of_isEmbedding (embedding_line x 0))

/-- A positive slice of the cone witnesses failure of countable tightness. -/
theorem fan_not_countablyTight (J : Type) [Uncountable J] : ¬CountablyTightSpace (Fan J) := by
  intro _
  exact PointwiseFunctionSpace.not_countablyTight_power
    (CompactHausdorff.countablyTight_of_isEmbedding
      (CantorFan.embeds_slice J false (CantorFan.middle_ne false)).isEmbedding)

/-- The countable Cantor cube cone is second countable. -/
theorem fan_secondCountable (J : Type) [Countable J] : SecondCountableTopology (Fan J) :=
  inferInstance

/-- The countable Cantor cube cone is metrizable. -/
theorem fan_metrizable (J : Type) [Countable J] : MetrizableSpace (Fan J) := by
  have : MetrizableSpace (J → ℝ) := inferInstance
  infer_instance

end TopologyByExample.OrbitRepetition
