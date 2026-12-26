/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianHomotopy
public import TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Tactic.TypeStar

/-!
# Dense intersections from generic points of open components

Every dense open set contains the generic point of each open component.
In an extremally disconnected quasi-sober space with open components, the
generic points together form a dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [QuasiSober X] [ExtremallyDisconnected X]

/-- In an extremally disconnected quasi-sober space with open components,
even an arbitrary intersection of dense open sets is dense. -/
theorem dense_iInter_of_quasiSober_extremallyDisconnected {ι : Sort*}
    (hc : LocalHomotopy.OpenComponents X) {U : ι → Set X}
    (ho : ∀ i, IsOpen (U i)) (hd : ∀ i, Dense (U i)) : Dense (⋂ i, U i) := by
  apply dense_iff_inter_open.mpr
  rintro V hv ⟨x, hx⟩
  obtain ⟨e, he⟩ := genericPoint_connectedComponent_of_quasiSober hc x
  refine ⟨e, (he.specializes mem_connectedComponent).mem_open hv hx, mem_iInter.mpr fun i ↦ ?_⟩
  obtain ⟨y, hy, hy'⟩ := dense_iff_inter_open.mp (hd i) (connectedComponent x)
    (LocalHomotopy.components_iff.mp hc x) ⟨x, mem_connectedComponent⟩
  exact (he.specializes hy).mem_open (ho i) hy'

/-- An extremally disconnected quasi-sober space with open components is Baire. -/
theorem baireSpace_of_quasiSober_extremallyDisconnected (hc : LocalHomotopy.OpenComponents X) :
    BaireSpace X where
  baire_property _ := dense_iInter_of_quasiSober_extremallyDisconnected hc

end TopologyByExample
