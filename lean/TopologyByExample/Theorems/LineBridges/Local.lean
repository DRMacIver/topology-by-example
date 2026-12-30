/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Topology
public import Mathlib.Topology.Connected.LocallyPathConnected
import Mathlib.Analysis.LocallyConvex.WithSeminorms

/-!
# Local path connectedness passes to bridge extensions

Every point of the extension has the neighbourhood filter of
a continuous open chart from the old part or from the real line.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] (D : Rows Y I)

private theorem push_basis {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]
    [LocallyPathConnectedSpace X] {f : X → Z} {x : X} {y : Z}
    (hc : Continuous f) (he : map f (𝓝 x) = 𝓝 y) :
    (𝓝 y).HasBasis (fun s : Set Z ↦ s ∈ 𝓝 y ∧ IsPathConnected s) id := by
  rw [hasBasis_self, ← he]
  intro t ht
  obtain ⟨s, ⟨hs, hp⟩, hst⟩ := (path_connected_basis x).mem_iff.mp (mem_map.mp ht)
  exact ⟨f '' s, image_mem_map hs, hp.image hc, image_subset_iff.mpr hst⟩

theorem locally_path_connected [LocallyPathConnectedSpace Y] :
    LocallyPathConnectedSpace D.Space := by
  constructor
  rintro (y | b)
  · exact push_basis D.open_base.continuous (D.open_base.map_nhds_eq y)
  have he := D.map_cross b 0
  rw [D.cross_zero] at he
  exact push_basis (D.cross_continuous b) he

end Rows

end TopologyByExample.LineBridges
