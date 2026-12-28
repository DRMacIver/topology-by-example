/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteSymmetry
public import TopologyByExample.Spaces.WideDiscreteBaire
public import TopologyByExample.Theorems.LeafBundle017
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.OrderExtra

/-!
# Three familiar noncompact factors

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

variable {I X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Discrete natural numbers, rational numbers, or real numbers. -/
def Standard (X : Type) [TopologicalSpace X] : Prop :=
  Nonempty (X ≃ₜ ℕ) ∨ Nonempty (X ≃ₜ ℚ) ∨ Nonempty (X ≃ₜ ℝ)

theorem group (h : Standard X) : AdmitsTopologicalGroupStructure (I → X) := by
  apply admitsTopologicalGroupStructure_power
  rcases h with e | e | e
  · exact (Homeomorph.admitsTopologicalGroupStructure_iff e.some).mpr
      PolishSpaces.nat_admitsTopologicalGroupStructure
  · exact (Homeomorph.admitsTopologicalGroupStructure_iff e.some).mpr
      HomeoGroups.rat_admitsGroup
  · exact (Homeomorph.admitsTopologicalGroupStructure_iff e.some).mpr
      PolishSpaces.realLine_admitsTopologicalGroupStructure

/-- Coordinatewise change of the factor. -/
def change (I : Type) (e : X ≃ₜ Y) : (I → X) ≃ₜ (I → Y) :=
  Homeomorph.piCongrRight fun _ ↦ e

theorem inversion [Infinite I] (h : Standard X) : ¬CompactOpenHomeoGroup (I → X) := by
  rcases h with e | e | e <;>
    rw [Homeomorph.compactOpenHomeoGroup_iff (change I e.some)]
  · exact HomeoGroups.infinitePower_nat_not_compactOpenHomeoGroup
  · exact HomeoGroups.power_rat_not_compactOpenHomeoGroup
  · exact HomeoGroups.infinitePower_real_not_compactOpenHomeoGroup

theorem vectors (h : Nonempty (X ≃ₜ ℝ)) : RealVectorTopologySpace (I → X) :=
  (Homeomorph.vectorTopology_iff (change I h.some)).mpr vectorTopology

theorem locally_path (h : Nonempty (X ≃ₜ ℝ)) : LocallyPathConnectedSpace (I → X) :=
  (Homeomorph.locallyPathConnectedSpace_iff (change I h.some)).mpr inferInstance

theorem not_baire_rat [Nonempty I] (h : Nonempty (X ≃ₜ ℚ)) : ¬BaireSpace (I → X) :=
  fun hb ↦ rat ((Homeomorph.baireSpace_iff (change I h.some)).mp hb)

end TopologyByExample.WideDiscrete
