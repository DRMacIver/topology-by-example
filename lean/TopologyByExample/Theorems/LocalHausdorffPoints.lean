/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosurePointBounds
public import TopologyByExample.Theorems.LocalProperties

/-!
# Local Hausdorff neighbourhoods and countable pseudocharacter

Almost hereditary Lindelöfness passes to open subspaces, so Hausdorff separation
on a neighbourhood suffices to isolate a point by countably many open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.AlmostHereditarilyLindelof

variable {X : Type*} [TopologicalSpace X]

/-- Every locally Hausdorff almost hereditarily Lindelöf space has Gδ points. -/
theorem gdeltaPoints_of_locallyHausdorff [LocallyHausdorffSpace X]
    (h : AlmostHereditarilyLindelof X) (x : X) : IsGδ ({x} : Set X) := by
  obtain ⟨s, hs, ht⟩ := LocallyHausdorffSpace.out x
  obtain ⟨U, hU, ho, hx⟩ := mem_nhds_iff.mp hs
  have : T2Space U := (IsEmbedding.inclusion hU).t2Space
  have he := ho.isOpenEmbedding_subtypeVal
  have hu := of_openEmbedding he h
  obtain ⟨V, hV, hv⟩ := (hu.gdeltaPoints ⟨x, hx⟩).eq_iInter_nat
  have hi := he.injective.injOn.image_iInter_eq (s := V)
  rw [← hv, image_singleton] at hi
  exact hi.symm ▸ IsGδ.iInter_of_isOpen fun n ↦ he.isOpenMap _ (hV n)

end TopologyByExample.AlmostHereditarilyLindelof
