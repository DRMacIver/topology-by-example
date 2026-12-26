/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle021
public import TopologyByExample.Theorems.LeafBundle022
import TopologyByExample.Theorems.PathRefinement
import all TopologyByExample.Theorems.LeafBundle022
import all TopologyByExample.Theorems.LocalOrderCover
import all TopologyByExample.Theorems.LocalOrderHomology

/-!
# Homotopy and homology of subspaces of locally orderable spaces

An ordered chart restricts to a generalized ordered chart on a subspace.
This suffices to contract small loops and to apply the compact test for
torsion in homology. In the refinement of each path component one recovers
orderable charts, giving control of all homotopy groups.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Subspaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [LocallyOrderableSpace X]
  {f : Y → X}

/-- The inverse images of the interiors of ordered neighbourhoods form an open
cover by generalized ordered subspaces. -/
theorem goCharts (hf : IsEmbedding f) (y : Y) :
    ∃ U : Set Y, IsOpen U ∧ y ∈ U ∧ GeneralizedOrderedSpace U := by
  obtain ⟨V, hv, ho⟩ := LocallyOrderableSpace.out (f y)
  have := generalizedOrdered_of_orderable ho
  refine ⟨_, isOpen_interior.preimage hf.continuous, mem_interior_iff_mem_nhds.mpr hv, ?_⟩
  exact generalizedOrdered_of_embedding (hf.restrict
    (show MapsTo f (f ⁻¹' interior V) V from fun _ h ↦ interior_subset h))

/-- Local orderability passes to locally connected subspaces. -/
theorem locallyOrderable_of_locallyConnected [LocallyConnectedSpace Y] (hf : IsEmbedding f) :
    LocallyOrderableSpace Y := by
  constructor
  intro y
  obtain ⟨U, hu, hy, ho⟩ := goCharts hf y
  obtain ⟨V, ⟨hv, hy', hc⟩, hsub⟩ :=
    (LocallyConnectedSpace.open_connected_basis y).mem_iff.mp (hu.mem_nhds hy)
  have : GeneralizedOrderedSpace V :=
    generalizedOrdered_of_embedding (IsEmbedding.inclusion hsub)
  have := Subtype.preconnectedSpace hc.isPreconnected
  exact ⟨V, hv.mem_nhds hy', GeneralizedOrderedSpace.orderable_of_connected⟩

/-- Every subspace of a locally orderable space is semilocally simply connected. -/
theorem semiSimple_of_locallyOrderable (hf : IsEmbedding f) : LocalHomotopy.SemiSimple Y := by
  intro y
  obtain ⟨U, hu, hy, ho⟩ := goCharts hf y
  exact ⟨U, hu.mem_nhds hy, fun p hp ↦ LocallyOrderableSpace.loop p hp⟩

/-- Each compact subset lies in a finite union of open generalized ordered charts,
so the subspace has torsion-free integral homology. -/
theorem torsionFreeHomology_of_locallyOrderable (hf : IsEmbedding f) :
    TorsionFreeHomologySpace Y := by
  apply LocalOrderHomology.compact_test
  intro K hk
  choose U hu hy ho using goCharts hf
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover U hu fun y _ ↦ mem_iUnion.mpr ⟨y, hy y⟩
  exact ⟨_, hs, LocalOrderHomology.finite_charts U hu ho s⟩

open LocalOrderCover

private theorem layer_orderable (hf : IsEmbedding f) (y : Y) : LocallyOrderableSpace (Layer y) := by
  constructor
  intro a
  obtain ⟨U, hu, ha, ho⟩ := goCharts hf a.val
  let D := pathComponentIn U a.val
  have : GeneralizedOrderedSpace D :=
    generalizedOrdered_of_embedding (IsEmbedding.inclusion pathComponentIn_subset)
  have : PathConnectedSpace D :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponentIn ha)
  have hD := GeneralizedOrderedSpace.orderable_of_connected (X := D)
  have := locallyPathConnectedSpace_of_exists_linearOrder hD
  let V := (down y) ⁻¹' D
  have hv : IsOpen V := LocalOrderCover.open_piece hu a
  let e : D ≃ₜ V := {
    toFun t := ⟨⟨t.val, a.joined.trans (show JoinedIn U a.val t.val from t.property).joined⟩,
      t.property⟩
    invFun b := ⟨b.val.val, b.property⟩
    left_inv := fun _ ↦ rfl
    right_inv := fun _ ↦ rfl
    continuous_toFun :=
      Continuous.subtype_mk (LocalOrderCover.continuous_iff.mpr continuous_subtypeVal) _
    continuous_invFun :=
      Continuous.subtype_mk ((down y).continuous.comp continuous_subtypeVal) _ }
  exact ⟨V, hv.mem_nhds (mem_pathComponentIn_self ha),
    (Homeomorph.linearlyOrderable_iff e).mp hD⟩

/-- Every subspace of a locally orderable space is aspherical. -/
theorem aspherical_of_locallyOrderable (hf : IsEmbedding f) : AsphericalSpace Y := by
  apply OrderedContraction.of_layers
  intro y
  have := layer_orderable hf y
  exact OrderedContraction.aspherical

/-- In every subspace of a locally orderable space, the fundamental group at
each basepoint is torsion free. -/
theorem torsionFreeFundamentalGroup_of_locallyOrderable (hf : IsEmbedding f) :
    TorsionFreeFundamentalGroupSpace Y := by
  apply torsionFree_of_layers
  intro y
  have := layer_orderable hf y
  exact LocalOrderCover.torsionFree

end TopologyByExample.Subspaces
