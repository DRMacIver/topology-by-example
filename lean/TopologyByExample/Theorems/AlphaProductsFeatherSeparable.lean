/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsSelectionFirst
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.AlphaProductsSelectionFinite
import TopologyByExample.Theorems.LocalToGlobal
import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import Mathlib.Topology.Metrizable.Uniformity

/-!
# Separability and local metrizability on open orbits

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open scoped Uniformity

namespace TopologyByExample.Alpha.Feathered

open CdhLocallyCompact SemitopologicalGroups

variable {X : Type*} [TopologicalSpace X] [h : CechCompleteSpace X] [OpenOrbitsSpace X]
  [AbelianHomeomorphismGroup X]

/-- First countability metrizes every orbit by its right uniformity. -/
theorem locally_metrizable [FirstCountableTopology X] : LocallyMetrizableSpace X := by
  constructor
  intro x
  have := h.t35
  have := (group_orbit x).1
  obtain ⟨_, _⟩ := AdmitsTopologicalGroupStructure.out (X := orbit x)
  let _ : UniformSpace (orbit x) := IsTopologicalGroup.rightUniformSpace (orbit x)
  have : IsCountablyGenerated (𝓤 (orbit x)) :=
    comap.isCountablyGenerated (𝓝 (1 : orbit x)) (fun p : orbit x × orbit x ↦ p.2 * p.1⁻¹)
  exact ⟨orbit x, (clopen_orbit x).isOpen.mem_nhds (mem_orbit_self x),
    UniformSpace.metrizableSpace⟩

variable [WeaklyLindelofSpace X]

/-- Either small weight or the weakest α-property gives separable orbits. -/
theorem separable_of_alternatives (hX : WeightAtMostContinuum X ∨ Space .four X) :
    SeparableSpace X := by
  have : LocallySeparableSpace X := by
    constructor
    intro x
    obtain ⟨hg, ht⟩ := group_orbit x
    obtain ⟨_, hc, hs⟩ := onto_orbit x
    have : WeaklyLindelofSpace (orbit x) := WeaklyLindelofSpace.image hc hs
    have : WeightAtMostContinuum (orbit x) := by
      rcases hX with hw | ha
      · exact CompactHausdorff.weightAtMostContinuum_of_inducing IsEmbedding.subtypeVal.isInducing
      have : Space .four (orbit x) := of_embedding IsEmbedding.subtypeVal
      exact CompactGroup.weight_of_local ht
    exact ⟨orbit x, (clopen_orbit x).isOpen.mem_nhds (mem_orbit_self x),
      CompactGroup.separable_of_local ht⟩
  exact LocallySeparableSpace.separable

end TopologyByExample.Alpha.Feathered
