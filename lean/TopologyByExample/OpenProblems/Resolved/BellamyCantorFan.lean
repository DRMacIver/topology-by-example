/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.Theorems.CantorFanImages

/-!
# Bellamy's two formulations of the question on g-contractibility

The continuous metric continuum images of the Cantor fan are precisely
the uniformly pathwise connected metric continua.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open TopologicalSpace
open TopologyByExample.UniformPaths

namespace TopologyByExample.OpenProblems.Resolved

/-- Bellamy's question about images of the Cantor fan (TBE-OP-4031) is
equivalent to his question about uniform pathwise connectedness (TBE-OP-2464). -/
theorem bellamyCantorFan_iff_uniformlyPathConnected :
    PearlTopologyProceedings2.Lewis132BellamyImageOfCantorFanIsGContractible ↔
      HoustonAndNadlerContinua.BellamyUniformlyPathConnectedIsGContractible := by
  constructor
  · intro h X _ hc hp
    let _ : Nontrivial X := hc.1.1
    let _ : CompactSpace X := hc.1.2.1
    obtain ⟨f, hf, hs⟩ := (uniformlyPathwiseConnected_iff_cantorFanImage X).mp hp
    obtain ⟨g, hg, hgs, a, H, hH, h₀, h₁⟩ := h X f hc hf hs
    exact ⟨g, a, H, hg, hgs, hH, h₀, h₁⟩
  · intro h X _ f hc hf hs
    let _ : Nontrivial X := hc.1.1
    let _ : CompactSpace X := hc.1.2.1
    let _ : MetrizableSpace X := hc.2
    let _ := metrizableSpaceMetric X
    have hp := (uniformlyPathwiseConnected_iff_cantorFanImage X).mpr ⟨f, hf, hs⟩
    obtain ⟨g, a, H, hg, hgs, hH, h₀, h₁⟩ := h X hc hp
    exact ⟨g, hg, hgs, a, H, hH, h₀, h₁⟩

end TopologyByExample.OpenProblems.Resolved
