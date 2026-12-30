/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorCopiesProducts
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.LocalProperties
import Mathlib.Topology.Algebra.Module.LocallyConvex
import Mathlib.Topology.LocallyConstant.Basic

/-!
# Paths in Hausdorff subspaces without Cantor copies

For a k₁-Hausdorff space the whole image of a path is Hausdorff. In a
locally Hausdorff space small pieces of a path suffice to show that the
path is locally constant in the absence of Cantor copies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.ContainsCantorSet

variable {X : Type*} [TopologicalSpace X]

private theorem eq_of_joinedIn (hn : ¬ContainsCantorSet X) {S : Set X} [T2Space S]
    {x y : X} (h : JoinedIn S x y) : x = y := by
  have : TotallyPathDisconnectedSpace S :=
    totallyPathDisconnected fun hc ↦ hn (hc.embedding IsEmbedding.subtypeVal)
  exact congrArg Subtype.val (TotallyPathDisconnectedSpace.eq_of_joined _ _ h.joined_subtype)

/-- The image of a path is compact, hence Hausdorff. -/
theorem totallyPathDisconnected_of_kOneHausdorff [ht : CompactTests.KOneHausdorff X]
    (hn : ¬ContainsCantorSet X) : TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  have := ht.out _ (isCompact_range p.continuous)
  exact eq_of_joinedIn hn (S := range p) ⟨p, fun t ↦ mem_range_self t⟩

/-- A path is locally constant because any sufficiently small path segment
lies in a Hausdorff subspace. -/
theorem totallyPathDisconnected_of_locallyHausdorff [ht : LocallyHausdorffSpace X]
    (hn : ¬ContainsCantorSet X) : TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  let : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have hc : IsLocallyConstant p := by
    refine (IsLocallyConstant.iff_eventually_eq p).mpr fun t ↦ ?_
    obtain ⟨W, hw, hW⟩ := ht.out (p t)
    obtain ⟨V, ⟨hv, hp⟩, hs⟩ := (path_connected_basis t).mem_iff.mp
      (p.continuous.continuousAt.preimage_mem_nhds hw)
    refine mem_of_superset hv fun s hvs ↦ eq_of_joinedIn hn (S := W) ?_
    exact ((hp.joinedIn s hvs t (mem_of_mem_nhds hv)).map p.continuous.continuousOn).mono
      (image_subset_iff.mpr hs)
  exact p.source.symm.trans ((hc.apply_eq_of_preconnectedSpace 0 1).trans p.target)

end TopologyByExample.ContainsCantorSet
