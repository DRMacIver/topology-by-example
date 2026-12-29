/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Blocks.SegmentCover

/-!
# The initial graph of a block

Use all covered segments as edges, with cut points and the exceptional
constant values as vertices. The resulting graph is exactly the base of
the block. Every edge has accessible intervals near its right endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cells

variable {X : Type} [TopologicalSpace X] [T2Space X] (C : Cells X)

/-- The graph of covered segments and markers in the base. -/
def graph (B : Set C.H) : Skeleton X where
  points := C.markers ∩ C.base B
  finite := C.finite_markers.inter_of_left _
  E := {a : C.Segment // a.covered B}
  edges := Fintype.ofFinite _
  edge a := a.val.arc
  left a := ⟨a.val.left, a.val.closed_subset a.property
    (mem_image_of_mem _ unitInterval.zero_mem)⟩
  right a := ⟨a.val.right, a.val.closed_subset a.property
    (mem_image_of_mem _ unitInterval.one_mem)⟩
  away a _ ht h := disjoint_left.mp a.val.away (mem_image_of_mem _ ht) h.1
  inj a := a.val.inj
  separate := fun _ _ h ↦ Segment.separate (Subtype.val_injective.ne h)

variable {B : Set C.H}

theorem graph_space (hb : B ∈ C.blocks) : (C.graph B).space = C.base B := by
  ext x
  constructor
  · rintro (h | h)
    · exact h.2
    obtain ⟨a, ha⟩ := mem_iUnion.mp h
    exact a.val.closed_subset a.property ha
  intro hx
  rcases C.segment_cover (C.base_subset hb hx) with h | ⟨a, ha⟩
  · exact Or.inl ⟨h, hx⟩
  have he : a.covered B := a.covered_of_mem hb ha hx.1
  exact Or.inr (mem_iUnion.mpr ⟨⟨a, he⟩, a.zone_subset ha⟩)

theorem compact_base (hb : B ∈ C.blocks) : IsCompact (C.base B) := by
  rw [← C.graph_space hb]
  exact (C.graph B).compact

theorem graph_access (hb : B ∈ C.blocks) (e : (C.graph B).E) {r : ℝ} (hr : r < 1) :
    ∃ i ∈ B, ∃ x ∈ reach ((C.graph B).edge e) (C.disk i).wall, r < x := by
  let a : C.Segment := e.val
  let U := Ioo (max r 0) 1
  have hn : U.Nonempty := nonempty_Ioo.mpr (max_lt hr zero_lt_one)
  have hU : U ⊆ Ioo (0 : ℝ) 1 := Ioo_subset_Ioo (le_max_right _ _) le_rfl
  have hs : a.gap.coord '' U ⊆ a.gap.region := by rw [← a.gap.image]; exact image_mono hU
  obtain ⟨i, hi, _, ⟨x, hx, rfl⟩, he⟩ := C.density a.edge hb
    (a.gap.coord.isOpenMap _ isOpen_Ioo) (hn.image a.gap.coord)
    (hs.trans a.gap.subset) (hs.trans (a.covered_iff.mp e.property))
  exact ⟨i, hi, x, reach_reparam a.gap.coord (fun _ _ ↦ rfl) (hU hx) he,
    (le_max_left _ _).trans_lt hx.1⟩

theorem graph_overlap (hb : B ∈ C.blocks) {i j : C.H} (hi : i ∈ B) (h : C.overlap i j) :
    ∃ e, (reach ((C.graph B).edge e) (C.disk i).wall ∩
      reach ((C.graph B).edge e) (C.disk j).wall).Nonempty := by
  obtain ⟨e, x, hx, hx'⟩ := h
  have hn := infinite_of_mem_nhds x (((open_reach (C.low.edge e) (C.disk i).wall).inter
    (open_reach (C.low.edge e) (C.disk j).wall)).mem_nhds ⟨hx, hx'⟩)
  obtain ⟨t, ⟨ht, ht'⟩, he⟩ := hn.exists_notMem_finite (C.grid e).finite
  obtain ⟨J, hj⟩ := (C.grid e).cover ht.1 he
  let a : C.Segment := ⟨e, J⟩
  have hm : C.low.edge e t ∈ a.zone := by rw [a.zone_eq]; exact mem_image_of_mem _ hj
  have ha : a.covered B := a.covered_of_mem hb hm (C.whole_subset hi
    ((C.disk i).wall_subset (mem_range_of_reach ht)))
  obtain ⟨u, hu, htu⟩ := (show t ∈ J.coord '' Ioo 0 1 by rw [J.image]; exact hj)
  refine ⟨⟨a, ha⟩, u, reach_reparam J.coord (fun _ _ ↦ rfl) hu ?_,
    reach_reparam J.coord (fun _ _ ↦ rfl) hu ?_⟩
  · rwa [htu]
  rwa [htu]

end TopologyByExample.FixedPointIndex.Cells
