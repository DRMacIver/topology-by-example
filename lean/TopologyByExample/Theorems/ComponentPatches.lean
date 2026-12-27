/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TotallyDisconnectedPatches
public import Mathlib.Topology.Connected.Clopen

/-!
# Open patches of the connected component space

The projection to components is an open embedding on the open
part where components are singletons. In particular it preserves
locally compact, locally totally disconnected pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {U : Set X}

/-- An open union of singleton components maps homeomorphically onto
an open subset of the component space. -/
theorem isOpenEmbedding_connectedComponents_of_subsingleton (ho : IsOpen U)
    (ht : ∀ x ∈ U, (connectedComponent x).Subsingleton) :
    IsOpenEmbedding (fun x : U ↦ ConnectedComponents.mk x.val) := by
  refine isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr
    ⟨ConnectedComponents.continuous_coe.comp continuous_subtypeVal, ?_, ?_⟩
  · intro x y h
    exact Subtype.ext (ht y.val y.property (ConnectedComponents.coe_eq_coe'.mp h)
      mem_connectedComponent)
  intro W hw
  rw [← ConnectedComponents.isQuotientMap_coe.isOpen_preimage]
  have he : ConnectedComponents.mk ⁻¹'
      ((fun x : U ↦ ConnectedComponents.mk x.val) '' W) = Subtype.val '' W := by
    ext y
    refine ⟨?_, ?_⟩
    · rintro ⟨x, hx, he⟩
      exact ⟨x, hx, ht x.val x.property mem_connectedComponent
        (ConnectedComponents.coe_eq_coe'.mp he.symm)⟩
    rintro ⟨x, hx, rfl⟩
    exact ⟨x, hx, rfl⟩
  rw [he]
  exact ho.isOpenMap_subtypeVal W hw

/-- In a locally compact Hausdorff space the component projection
preserves every open totally disconnected patch. -/
theorem isOpenEmbedding_connectedComponents_of_totallyDisconnected
    [LocallyCompactSpace X] [T2Space X] (ho : IsOpen U) (ht : IsTotallyDisconnected U) :
    IsOpenEmbedding (fun x : U ↦ ConnectedComponents.mk x.val) :=
  isOpenEmbedding_connectedComponents_of_subsingleton ho fun x hx ↦
    subsingleton_of_meets_open_totallyDisconnected isPreconnected_connectedComponent
      ho ht ⟨x, mem_connectedComponent, hx⟩

end TopologyByExample
