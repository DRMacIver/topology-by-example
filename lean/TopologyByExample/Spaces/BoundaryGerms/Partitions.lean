/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Common
public import TopologyByExample.Spaces.BoundaryGerms.LayerProfile
public import TopologyByExample.Theorems.UltrafilterRows.Separation
import TopologyByExample.Theorems.LocallyCountableClopens

/-!
# Ultranormality and countable paracompactness of the Cantor refinement

Simultaneous accumulation gives the common closure condition
for the forgetful map to ordinary Cantor space. Thus a clopen
partition refines every countable open cover.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Assignment

variable (D : Assignment)

theorem common : UltrafilterRows.CommonClosure D.forget := by
  intro A _ hn
  obtain ⟨g, -, hg⟩ := D.simultaneous A hn
  refine ⟨g default, fun i ↦ mem_closure_iff_nhds.mpr fun V hv ↦ ?_⟩
  obtain ⟨y, hy, _⟩ := accPt_iff_nhds.mp (hg default i) V hv
  exact ⟨y, hy⟩

theorem zero_dimensional : ZeroDimensionalSpace D.Layer := by
  have := D.locally_compact
  have := D.locally_countable
  exact zeroDimensional_of_regular_locallyCountable

theorem ultranormal : UltranormalSpace D.Layer := by
  have := D.zero_dimensional
  exact D.common.ultranormal D.forget_bijective.1 D.continuous_forget

theorem countably_paracompact : CountablyParacompactSpace D.Layer := by
  have := D.zero_dimensional
  exact D.common.countably_paracompact D.forget_bijective.1 D.continuous_forget

end Assignment

end TopologyByExample.BoundaryGerms
