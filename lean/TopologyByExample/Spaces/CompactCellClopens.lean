/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactCellGames
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Clopen cells and real-valued functions

The tip is a component but has no connected neighbourhood. The even and
odd levels both approach it. When the cells are hyperconnected, every
continuous real function has compact range. Indeed it takes just one
value on each cell, and all sufficiently high cells meet every open
neighbourhood of the tip.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CompactCellColumns

open Space

variable {Z : Type} [TopologicalSpace Z] {e : Label → Z}

theorem isClopen_cell (s : Slot) : IsClopen (range (pt (e := e) s)) :=
  ⟨(isClosedEmbedding_pt s).isClosed_range, (isOpenEmbedding_pt s).isOpen_range⟩

theorem not_preconnectedSpace : ¬ PreconnectedSpace (Space e) := by
  intro h
  let g : Label := fun _ ↦ 0
  have he := (isClopen_cell (e := e) ⟨0, 0⟩).eq_univ ⟨_, mem_range_self (e g)⟩
  obtain ⟨x, hx⟩ := he.symm ▸ mem_univ tip
  cases hx

theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace (Space e) := by
  intro h
  let g : Label := fun _ ↦ 0
  obtain ⟨n, hn⟩ := ((isOpen_connectedComponent (x := tip (e := e))).2
    mem_connectedComponent g).exists
  have ht := isPreconnected_connectedComponent.subset_isClopen
    (isClopen_cell ⟨n, g n⟩) ⟨_, hn, mem_range_self (e g)⟩ mem_connectedComponent
  obtain ⟨x, hx⟩ := ht
  cases hx

theorem not_extremallyDisconnected : ¬ ExtremallyDisconnected (Space e) := by
  intro h
  let g : Label := fun _ ↦ 0
  let U : Set (Space e) := ⋃ n, range (pt ⟨2 * n, 0⟩)
  have hu : IsOpen U := isOpen_iUnion fun n ↦ (isOpenEmbedding_pt _).isOpen_range
  have hp : tip ∈ closure U := by
    refine mem_closure_iff.mpr fun V hv ht ↦ ?_
    obtain ⟨m, hm⟩ := eventually_atTop.mp (hv.2 ht g)
    exact ⟨_, hm (2 * m) (by omega), mem_iUnion.mpr ⟨m, mem_range_self (e g)⟩⟩
  obtain ⟨m, hm⟩ := eventually_atTop.mp ((h.open_closure U hu).2 hp g)
  have hx := hm (2 * m + 1) (by omega)
  obtain ⟨_, ⟨x, rfl⟩, hy⟩ := mem_closure_iff.mp hx _ (isOpenEmbedding_pt _).isOpen_range
    (mem_range_self (e g))
  obtain ⟨n, y, he⟩ := mem_iUnion.mp hy
  have : 2 * n = 2 * m + 1 := congrArg Sigma.fst (pt.inj he).1
  omega

theorem compact_range [CompactSpace Z] [PreirreducibleSpace Z] (f : C(Space e, ℝ)) :
    IsCompact (range f) := by
  refine isCompact_iff_finite_subcover.mpr fun U ho hU ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hU (mem_range_self tip))
  obtain ⟨m, hm⟩ := eventually_atTop.mp (eventually_meets ((ho i).preimage f.continuous)
    (show tip ∈ f ⁻¹' U i from hi))
  obtain ⟨t, ht⟩ := ((isCompact_first (e := e) m).image f.continuous).elim_finite_subcover
    U ho ((image_subset_range _ _).trans hU)
  classical
  refine ⟨insert i t, ?_⟩
  rintro _ ⟨(_ | ⟨⟨n, j⟩, z⟩), rfl⟩
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hi⟩
  by_cases hn : n < m
  · have hz : pt ⟨n, j⟩ z ∈ first e m := mem_first.mpr hn
    obtain ⟨k, hk, hu⟩ := mem_iUnion₂.mp (ht (mem_image_of_mem f hz))
    exact mem_iUnion₂.mpr ⟨k, Finset.mem_insert_of_mem hk, hu⟩
  obtain ⟨w, hw⟩ := hm n (le_of_not_gt hn) j
  have hc := (PreirreducibleSpace.isPreirreducible_univ (X := Z)).image _
    (f.continuous.comp (continuous_pt ⟨n, j⟩)).continuousOn
  have he : f (pt ⟨n, j⟩ z) = f (pt ⟨n, j⟩ w) :=
    hc.subsingleton (mem_image_of_mem _ (mem_univ z)) (mem_image_of_mem _ (mem_univ w))
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, he.symm ▸
    (show f (pt ⟨n, j⟩ w) ∈ U i from hw)⟩

instance [CompactSpace Z] [PreirreducibleSpace Z] : PseudocompactSpace (Space e) where
  bddAbove_and_bddBelow_range f := ⟨(compact_range f).bddAbove, (compact_range f).bddBelow⟩

end TopologyByExample.CompactCellColumns
