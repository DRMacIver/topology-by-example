/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedPointShrinking
public import TopologyByExample.Theorems.LeafBundle008
public import TopologyByExample.Theorems.MetaLindelofPoints
import all TopologyByExample.ForbiddenTriples.Games

/-!
# Splicing injective paths by separating closed points

If every point specialises to a closed point, collectionwise Hausdorffness
ensures that every pair in the closure of the diagonal has a common
specialisation. This suffices for splicing at the first such pair of path values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CollectionwiseHausdorffSpace

variable {X : Type*} [TopologicalSpace X] [CollectionwiseHausdorffSpace X]
  [PreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X]

/-- Pairs in the closure of the diagonal have a common specialisation. -/
theorem paths_of_closedPoints
    (h : ∀ x : X, ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X)) :
    InjectivelyPathConnectedSpace X := by
  apply injectivelyPathConnectedSpace_of_closure_diagonal
  intro x y hxy
  by_contra hn
  have hd : Disjoint (closure ({x} : Set X)) (closure ({y} : Set X)) :=
    disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp hn)
  obtain ⟨U, V, hu, hv, hx, hy, hdis⟩ := separate_of_closedPoints h hd
  obtain ⟨⟨a, b⟩, ⟨ha, hb⟩, he⟩ :=
    mem_closure_iff.mp hxy (U ×ˢ V) (hu.prod hv) ⟨hx rfl, hy rfl⟩
  change a = b at he
  exact disjoint_left.mp hdis ha (he.symm ▸ hb)

/-- Submetacompactness gives compact point closures. -/
theorem paths_submetacompact [T0Space X] [SubmetacompactSpace X] :
    InjectivelyPathConnectedSpace X :=
  paths_of_closedPoints fun x ↦ closedPoint_of_compact_closure_singleton x
    (isCompact_closure_singleton_of_submetacompact x)

/-- The meta-Lindelöf property and countable metacompactness give compact point closures. -/
theorem paths_meta [T0Space X] [MetaLindelofSpace X] [CountablyMetacompactSpace X] :
    InjectivelyPathConnectedSpace X :=
  paths_of_closedPoints fun x ↦ closedPoint_of_compact_closure_singleton x
    (isCompact_closure_singleton_of_meta_countablyMetacompact x)

/-- A compact neighbourhood closure contains the point closure as a closed subset. -/
theorem paths_local [T0Space X] [LocallyRelativelyCompactSpace X] :
    InjectivelyPathConnectedSpace X :=
  paths_of_closedPoints fun x ↦ closedPoint_of_compact_closure_singleton x
    (isCompact_closure_singleton_of_locallyRelativelyCompact x)

/-- A D-space in the sense of van Douwen has closed specialisations. -/
theorem paths_dSpace (hd : VanDouwenDSpace X) : InjectivelyPathConnectedSpace X := by
  apply paths_of_closedPoints
  intro x
  obtain ⟨y, hy, hxy⟩ := ForbiddenTriples.closed_specialization X hd x
  exact ⟨y, hxy, hy⟩

end TopologyByExample.CollectionwiseHausdorffSpace
