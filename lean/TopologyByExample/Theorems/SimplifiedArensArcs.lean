/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcSubspaceTools
public import TopologyByExample.Spaces.SimplifiedArensSquare

/-!
# Arc-connected neighbourhoods in the simplified Arens square

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.SimplifiedArensSquare

/-- Basic neighbourhoods in the simplified Arens square are injectively path connected. -/
theorem injectivelyPathConnectedSpace_basic (z : SimplifiedArensSquare) {ε : ℝ} (hε : 0 < ε) :
    InjectivelyPathConnectedSpace (basic z ε) := by
  let S := toPlane '' basic z ε
  have hS : S ⊆ simplifiedArensSet := by rintro _ ⟨p, -, rfl⟩; exact p.property
  have hi : InjOn ofPlane S := fun a ha b hb he ↦ by
    simpa only [toPlane_ofPlane (hS ha), toPlane_ofPlane (hS hb)] using congrArg toPlane he
  have he : ofPlane '' S = basic z ε := by
    rw [image_image]
    simp only [ofPlane_toPlane, image_id']
  rw [← he]
  exact injectivelyPathConnectedSpace_image_of_continuousOn (continuousOn_ofPlane.mono hS) hi
    (injectivelyPathConnectedSpace_of_starConvex (starConvex_basic z hε))

/-- The simplified Arens square is locally injectively path connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    SimplifiedArensSquare := by
  refine ⟨fun z U hU hz ↦ ?_⟩
  obtain ⟨ε, hε, hsub⟩ := (hasBasis_nhds z).mem_iff.mp (hU.mem_nhds hz)
  exact ⟨_, isOpen_basic z hε, mem_basic_self z hε, hsub, injectivelyPathConnectedSpace_basic z hε⟩

end TopologyByExample.SimplifiedArensSquare
