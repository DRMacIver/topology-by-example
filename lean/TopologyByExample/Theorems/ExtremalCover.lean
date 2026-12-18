/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Disconnectedness
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# Local paths in scattered extremally disconnected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [ExtremallyDisconnected X]

/-- Every connected open neighbourhood in a scattered extremally disconnected
space contains a point specialising to all its members. -/
theorem locallyPathConnected_of_extremallyDisconnected_scattered_locallyConnected
    [ScatteredSpace X] [LocallyConnectedSpace X] : LocallyPathConnectedSpace X := by
  refine locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr fun x U hu hx ↦ ?_
  obtain ⟨V, ⟨ho, hxv, hc⟩, hs⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp (hu.mem_nhds hx)
  obtain ⟨y, hy, W, hw, he⟩ := ScatteredSpace.exists_isolated hc.nonempty
  have hm : {y} ∈ 𝓝 y := mem_of_superset (inter_mem hw (ho.mem_nhds hy)) he
  have hi : IsOpen ({y} : Set X) := isOpen_iff_mem_nhds.mpr (by rintro _ rfl; exact hm)
  have hd : V ⊆ closure {y} := hc.isPreconnected.subset_isClopen
    ⟨isClosed_closure, ExtremallyDisconnected.open_closure _ hi⟩ ⟨y, hy, subset_closure rfl⟩
  have hj (z : X) (hz : z ∈ V) : JoinedIn U y z :=
    (specializes_iff_mem_closure.mpr (hd hz)).joinedIn (hs hy) (hs hz)
  exact mem_of_superset (ho.mem_nhds hxv) fun z hz ↦ (hj x hxv).symm.trans (hj z hz)

end TopologyByExample
