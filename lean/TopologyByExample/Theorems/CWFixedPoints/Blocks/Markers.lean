/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Blocks.Segments

/-!
# The finite set of possible contact points

The original vertices, all the cuts on edges, and the exceptional
constant wall values off the graph form a finite set. Every point of a
block base outside this set belongs to one open segment.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cells

variable {X : Type} [TopologicalSpace X] [T2Space X] (C : Cells X)

/-- All possible graph vertices after the subdivision. -/
def markers : Set X := C.low.points ∪ (⋃ e, C.low.edge e '' (C.grid e).cuts) ∪
  (C.exceptional \ C.low.space)

theorem finite_markers : C.markers.Finite :=
  (C.low.finite.union (finite_iUnion fun e ↦ (C.grid e).finite.image (C.low.edge e))).union
    (C.finite_exceptional.subset sdiff_subset)

theorem cut_marker (e : C.low.E) {t : ℝ} (h : t ∈ (C.grid e).cuts) :
    C.low.edge e t ∈ C.markers :=
  Or.inl (Or.inr (mem_iUnion.mpr ⟨e, mem_image_of_mem _ h⟩))

theorem segment_cover {x : X} (hx : x ∈ C.low.space ∪ C.exceptional) :
    x ∈ C.markers ∨ ∃ a : C.Segment, x ∈ a.zone := by
  by_cases h : x ∈ C.low.space
  · rcases C.low.cases h with h | ⟨e, t, ht, rfl⟩
    · exact Or.inl (Or.inl (Or.inl h))
    by_cases he : t ∈ (C.grid e).cuts
    · exact Or.inl (C.cut_marker e he)
    obtain ⟨J, hj⟩ := (C.grid e).cover ht he
    exact Or.inr ⟨⟨e, J⟩, by rw [Segment.zone_eq]; exact mem_image_of_mem _ hj⟩
  exact Or.inl (Or.inr ⟨hx.resolve_left h, h⟩)

namespace Segment

variable {C} (a : C.Segment)

theorem left : a.arc 0 ∈ C.markers := by
  change C.low.edge a.edge (a.gap.coord 0) ∈ C.markers
  rw [a.gap.zero]
  exact C.cut_marker _ a.gap.left

theorem right : a.arc 1 ∈ C.markers := by
  change C.low.edge a.edge (a.gap.coord 1) ∈ C.markers
  rw [a.gap.one]
  exact C.cut_marker _ a.gap.right

theorem away : Disjoint a.zone C.markers := by
  rw [a.zone_eq]
  apply disjoint_left.mpr
  rintro _ ⟨t, ht, rfl⟩ ((h | h) | h)
  · exact C.low.away _ _ (a.gap.subset ht) h
  · obtain ⟨e, s, hs, he⟩ := mem_iUnion.mp h
    obtain ⟨rfl, rfl⟩ := C.low.unique (a.gap.subset ht) (C.grid_subset e hs) he.symm
    exact disjoint_left.mp a.gap.free ht hs
  exact h.2 (C.low.on_edge _ (Ioo_subset_Icc_self (a.gap.subset ht)))

theorem cases {x : X} (hx : x ∈ a.closed) : x ∈ a.zone ∨ x ∈ C.markers := by
  obtain ⟨t, ht, rfl⟩ := hx
  rcases ht.1.eq_or_lt with h | h
  · exact Or.inr (h ▸ a.left)
  rcases ht.2.eq_or_lt with h' | h'
  · exact Or.inr (h'.symm ▸ a.right)
  exact Or.inl ⟨t, ⟨h, h'⟩, rfl⟩

end Segment

end TopologyByExample.FixedPointIndex.Cells
