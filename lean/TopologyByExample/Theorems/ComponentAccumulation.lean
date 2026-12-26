/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.DerivedSet
import Mathlib.Topology.DiscreteSubset
import Mathlib.Data.Set.Finite.Lattice

/-!
# Accumulation across components

Suppose a set meets each component of an open set in only finitely many
points. In a locally connected space it can only accumulate outside
that open set. At an accumulation point infinitely many components
must contribute, and every function on the set with finite sublevel
sets takes arbitrarily large values nearby.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T1Space X] {S K U V : Set X} {x : X}

/-- Every neighbourhood of an accumulation point meets the set infinitely often. -/
theorem infinite_inter_of_mem_derivedSet (hx : x ∈ derivedSet S) (hv : V ∈ 𝓝 x) :
    (S ∩ V).Infinite := by
  apply Set.Infinite.of_accPt (x := x)
  rw [mem_derivedSet, accPt_iff_nhds] at hx
  refine accPt_iff_nhds.mpr fun W hw ↦ ?_
  obtain ⟨y, ⟨⟨hy, hyv⟩, hys⟩, hn⟩ := hx (W ∩ V) (inter_mem hw hv)
  exact ⟨y, ⟨hy, hys, hyv⟩, hn⟩

/-- Finite sublevel sets force a height function to be unbounded in
every neighbourhood of an accumulation point. -/
theorem exists_lt_of_mem_derivedSet {α : Type*} [LinearOrder α] {f : X → α}
    (hf : ∀ a, {y ∈ S | f y ≤ a}.Finite) (hx : x ∈ derivedSet S) (hv : V ∈ 𝓝 x) (a : α) :
    ∃ y ∈ S ∩ V, a < f y := by
  by_contra! h
  exact infinite_inter_of_mem_derivedSet hx hv
    ((hf a).subset fun _ hy ↦ ⟨hy.1, h _ hy⟩)

/-- Infinitely many components of `U` meet each neighbourhood of an
accumulation point of a subset finite on each component. -/
theorem infinite_components_of_mem_derivedSet (hs : S ⊆ U)
    (hf : ∀ y ∈ U, (S ∩ connectedComponentIn U y).Finite)
    (hx : x ∈ derivedSet S) (hv : V ∈ 𝓝 x) :
    (connectedComponentIn U '' (S ∩ V)).Infinite := by
  intro h
  have hfin : (⋃ A ∈ connectedComponentIn U '' (S ∩ V), S ∩ A).Finite := by
    refine h.biUnion ?_
    rintro _ ⟨y, hy, rfl⟩
    exact hf y (hs hy.1)
  refine infinite_inter_of_mem_derivedSet hx hv (hfin.subset fun y hy ↦ ?_)
  exact mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ hy, hy.1, mem_connectedComponentIn (hs hy.1)⟩

/-- If each component of the interior meets a subset in only finitely many
points, all accumulation points of the subset lie on the frontier. -/
theorem derivedSet_subset_frontier_of_finite_inter [LocallyConnectedSpace X]
    (hs : S ⊆ K) (hf : ∀ y ∈ interior K, (S ∩ connectedComponentIn (interior K) y).Finite) :
    derivedSet S ⊆ frontier K := by
  intro y hy
  refine ⟨closure_mono hs (derivedSet_subset_closure S hy), fun hi ↦ ?_⟩
  exact infinite_inter_of_mem_derivedSet hy
    (isOpen_interior.connectedComponentIn.mem_nhds (mem_connectedComponentIn hi)) (hf y hi)

/-- If the frontier can also be approached from this subset of the interior,
it is exactly the derived set. -/
theorem derivedSet_eq_frontier_of_finite_inter [LocallyConnectedSpace X]
    (hs : S ⊆ interior K) (hf : ∀ y ∈ interior K, (S ∩ connectedComponentIn (interior K) y).Finite)
    (hd : frontier K ⊆ closure S) :
    derivedSet S = frontier K := by
  refine Subset.antisymm (derivedSet_subset_frontier_of_finite_inter (hs.trans interior_subset) hf)
    fun y hy ↦ ?_
  rw [closure_eq_self_union_derivedSet] at hd
  exact (hd hy).resolve_left fun h ↦ hy.2 (hs h)

end TopologyByExample
