/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Theorems.CpTransfers
import TopologyByExample.Theorems.CpExtraCompression
import TopologyByExample.Theorems.GDeltaProperties

/-!
# The continuum power as a space of continuous functions

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal TopologicalSpace

namespace TopologyByExample.RealsContinuumPower

/-- Reindex the coordinates of the real power by the discrete real line. -/
theorem cpDiscreteReals :
    Nonempty (PointwiseFunctionSpace (WithDiscreteTopology ℝ) ℝ ≃ₜ RealsContinuumPower) := by
  have he : #(WithDiscreteTopology ℝ) = #unitInterval := by
    rw [mk_congr (WithTopology.equiv ℝ ⊥), mk_real, mk_unitInterval]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  exact ⟨PointwiseFunctionSpace.discreteHomeomorph.trans
    (Homeomorph.piCongrLeft (Y := fun _ ↦ ℝ) e)⟩

/-- The zero function test on the discrete real line obstructs countable pseudocharacter. -/
theorem not_gdeltaPoints : ¬ ∀ f : RealsContinuumPower, IsGδ ({f} : Set RealsContinuumPower) := by
  intro h
  obtain ⟨e⟩ := cpDiscreteReals
  apply DiscreteReals.not_countable
  apply separableSpace_iff_countable.mp
  exact ((PointwiseFunctionSpace.separability_tfae (WithDiscreteTopology ℝ)).out 5 1).mp
    ((TopologyByExample.Homeomorph.gdeltaPoints_iff e).mpr h)

end TopologyByExample.RealsContinuumPower
