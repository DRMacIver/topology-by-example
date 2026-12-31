/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalProperties
public import Mathlib.Topology.Spectral.Prespectral
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Discreteness from a compact open basis

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocallyHausdorffSpace

noncomputable section

variable {X : Type*} [TopologicalSpace X]

/-- Each Hausdorff open piece is totally separated, so a connected
neighbourhood inside it can only be a singleton. -/
theorem discrete [PrespectralSpace X] [h : LocallyHausdorffSpace X]
    [hc : LocallyConnectedSpace X] : DiscreteTopology X := by
  rw [discreteTopology_iff_singleton_mem_nhds]
  intro x
  obtain ⟨s, hs, ht⟩ := h.out x
  obtain ⟨V, hvs, hvo, hvx, hv⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp hc x s hs
  have : T2Space V := (IsEmbedding.inclusion hvs).t2Space
  have : PrespectralSpace V := hvo.isOpenEmbedding_subtypeVal.prespectralSpace
  have : PreconnectedSpace V := isPreconnected_iff_preconnectedSpace.mp hv.isPreconnected
  have : Subsingleton V := subsingleton_of_preconnected_totallyDisconnected
  refine mem_of_superset (hvo.mem_nhds hvx) fun y hy ↦ ?_
  exact congrArg Subtype.val (Subsingleton.elim (⟨y, hy⟩ : V) ⟨x, hvx⟩)

end

end TopologyByExample.LocallyHausdorffSpace
