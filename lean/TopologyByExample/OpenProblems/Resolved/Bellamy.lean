/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BellamyCantorFan
import TopologyByExample.Spaces.SpokedCircleLiftArc

/-!
# A negative answer to both formulations of Bellamy's question

The spoked circle is a metric continuum and an image of the Cantor fan.
No surjection onto itself is null-homotopic, by the lifting obstruction
for its projection to the circle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

open SpokedCircle

/-- TBE-OP-4031 fails for the spoked circle. -/
theorem not_bellamyCantorFan :
    ¬ PearlTopologyProceedings2.Lewis132BellamyImageOfCantorFanIsGContractible := by
  intro h
  have hc : IsMetricContinuum Space := by
    let _ := pathConnected_space
    let _ := metrizable_space
    exact ⟨⟨nontrivial_space, compact_space, inferInstance, inferInstance⟩, metrizable_space⟩
  obtain ⟨f, hf, hs⟩ := cantorFanImage
  obtain ⟨g, hg, hgs, a, H, hH, h₀, h₁⟩ := h Space f hc hf hs
  apply not_nullhomotopic_of_surjective ⟨g, hg⟩ hgs
  exact ⟨a, ⟨{
    toFun := fun p ↦ H (p.2, p.1)
    continuous_toFun := hH.comp continuous_swap
    map_zero_left := h₀
    map_one_left := h₁ }⟩⟩

/-- TBE-OP-2464 fails for the same uniformly pathwise connected continuum. -/
theorem not_bellamyUniformlyPathConnected :
    ¬ HoustonAndNadlerContinua.BellamyUniformlyPathConnectedIsGContractible :=
  fun h ↦ not_bellamyCantorFan (bellamyCantorFan_iff_uniformlyPathConnected.mpr h)

end TopologyByExample.OpenProblems.Resolved
