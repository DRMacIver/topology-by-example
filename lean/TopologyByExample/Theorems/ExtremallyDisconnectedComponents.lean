/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExtremallyDisconnectedCovers
public import TopologyByExample.Theorems.CWComplexProperties
import all TopologyByExample.Theorems.HighLeverageImplications
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Semilocal simplicity on path components

The semilocal loop condition restricts to each path component. For a
locally path connected extremally disconnected space this gives simple
connectivity on each open path component.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The semilocal loop condition passes to path components, whether or not
the components are open. -/
theorem LocalHomotopy.SemiSimple.pathComponent (h : LocalHomotopy.SemiSimple X) (x : X) :
    LocalHomotopy.SemiSimple (pathComponent x) := by
  intro y
  obtain ⟨U, hu, hU⟩ := h y.val
  refine ⟨_, continuous_subtypeVal.continuousAt.preimage_mem_nhds hu, ?_⟩
  intro p hp
  obtain ⟨H⟩ := hU (p.map continuous_subtypeVal) hp
  have hm (u : I × I) : H u ∈ _root_.pathComponent x := by
    let a := H.evalAt u.2
    have hj : Joined (a 0) (a u.1) := ⟨a.subpath 0 u.1⟩
    rw [a.source] at hj
    exact hj.mem_pathComponent (p u.2).property
  exact ⟨{
    toFun := fun u ↦ ⟨H u, hm u⟩
    continuous_toFun := H.continuous.subtype_mk _
    map_zero_left := fun t ↦ Subtype.ext (H.apply_zero t)
    map_one_left := fun t ↦ Subtype.ext (H.apply_one t)
    prop' := fun s t ht ↦ Subtype.ext (H.prop' s t ht)
  }⟩

namespace ExtremallyDisconnectedCovers

variable [ExtremallyDisconnected X] [LocallyPathConnectedSpace X]
  (h : LocalHomotopy.SemiSimple X)

include h

/-- Every path component of a locally path connected, extremally disconnected,
semilocally simply connected space is simply connected. -/
theorem simplyConnected_pathComponent (x : X) : SimplyConnectedSpace (pathComponent x) := by
  have ho := IsOpen.pathComponent x
  have : LocallyPathConnectedSpace (pathComponent x) := ho.locallyPathConnectedSpace
  have : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  have : ExtremallyDisconnected (pathComponent x) :=
    extremallyDisconnected ho.isOpenEmbedding_subtypeVal.isLocalHomeomorph
  exact simplyConnected (h.pathComponent x)

/-- In a nonempty connected space the semilocal loop condition already
implies simple connectivity under the two local hypotheses. -/
theorem simplyConnected_of_connected [Nonempty X] [PreconnectedSpace X] :
    SimplyConnectedSpace X := by
  have := pathPreconnectedSpace_of_locallyPathConnectedSpace (X := X)
  have := PathPreconnectedSpace.pathConnectedSpace (X := X)
  exact simplyConnected h

/-- Each point has a simply connected neighbourhood. -/
theorem weakLocalSimple : LocalHomotopy.WeakLocalSimple X :=
  fun x ↦ ⟨_, (IsOpen.pathComponent x).mem_nhds (mem_pathComponent_self x),
    simplyConnected_pathComponent h x⟩

/-- All fundamental groups are trivial. -/
theorem subsingleton_fundamentalGroup (x : X) : Subsingleton (FundamentalGroup X x) := by
  have := simplyConnected_pathComponent h x
  exact (HighLeverage.fundamentalGroupPathComponentEquiv x).symm.injective.subsingleton

/-- In particular, all fundamental groups are finite. -/
theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have := subsingleton_fundamentalGroup h x
  exact Finite.of_subsingleton

/-- In particular, all fundamental groups are torsion free. -/
theorem torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (subsingleton_fundamentalGroup h x).elim _ _⟩

end ExtremallyDisconnectedCovers
end TopologyByExample
