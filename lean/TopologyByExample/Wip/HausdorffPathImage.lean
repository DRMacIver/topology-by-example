/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Theorems.ArcJoining
public import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# Hausdorff path images

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
@[expose] public section
open Set Topology
namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X] [T2Space X] {x y : X}

/-- A path into a Hausdorff space is a quotient map onto its image. -/
theorem Path.isQuotientMap_rangeFactorization (p : Path x y) :
    IsQuotientMap (Set.rangeFactorization p) := by
  exact IsQuotientMap.of_surjective_continuous Set.rangeFactorization_surjective
    (p.continuous.subtype_mk (fun t ↦ mem_range_self t))

/-- The image of a path in a Hausdorff space is locally path connected. -/
theorem Path.locallyPathConnectedSpace_range (p : Path x y) :
    LocallyPathConnectedSpace (Set.range p) := by
  let : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  exact (Path.isQuotientMap_rangeFactorization p).locallyPathConnectedSpace

omit [T2Space X] in
/-- The image of a path is compact. -/
theorem Path.compactSpace_range (p : Path x y) : CompactSpace (Set.range p) :=
  isCompact_iff_compactSpace.mp (isCompact_range p.continuous)

omit [T2Space X] in
/-- If the image of a path is arc connected, its endpoints can be joined by an arc
in the ambient space. -/
theorem Path.arcJoined_of_arcConnectedSpace_range (p : Path x y)
    [ArcConnectedSpace (Set.range p)] : ArcJoined x y := by
  let a : Set.range p := ⟨x, ⟨0, p.source⟩⟩
  let b : Set.range p := ⟨y, ⟨1, p.target⟩⟩
  exact (show ArcJoined a b from ArcConnectedSpace.exists_injective_path a b).map
    continuous_subtypeVal Subtype.val_injective

end TopologyByExample
