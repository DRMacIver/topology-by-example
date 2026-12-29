/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Blocks.Density
public import TopologyByExample.Theorems.CWFixedPoints.Blocks.Reparam

/-!
# Subdivision at the frontiers of block traces

Collect all interior frontier points on each edge. They and the original
endpoints form a finite grid. The associated open segments inject and
are pairwise disjoint, including when an original edge is a loop.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cells

variable {X : Type} [TopologicalSpace X] [T2Space X] (C : Cells X)

omit [T2Space X] in
theorem finite_blocks : C.blocks.Finite := finite_range _

/-- Grid of an original edge. -/
def grid (e : C.low.E) : Grid where
  cuts := insert 0 (insert 1 (⋃ B ∈ C.blocks, Ioo 0 1 ∩ frontier (C.low.edge e ⁻¹' C.body B)))
  finite := ((C.finite_blocks.biUnion fun _ hb ↦ C.finite_frontier e hb).insert 1).insert 0
  zero := mem_insert _ _
  one := mem_insert_of_mem _ (mem_insert _ _)

theorem grid_subset (e : C.low.E) : (C.grid e).cuts ⊆ I := by
  rintro t ((rfl : t = 0) | (rfl : t = 1) | h)
  · exact unitInterval.zero_mem
  · exact unitInterval.one_mem
  obtain ⟨_, -, ht, -⟩ := mem_iUnion₂.mp h
  exact Ioo_subset_Icc_self ht

theorem cut {B : Set C.H} (hb : B ∈ C.blocks) (e : C.low.E) :
    Ioo 0 1 ∩ frontier (C.low.edge e ⁻¹' C.body B) ⊆ (C.grid e).cuts :=
  fun _ h ↦ Or.inr (Or.inr (mem_iUnion₂.mpr ⟨B, hb, h⟩))

/-- A segment of one original edge. -/
structure Segment where
  /-- Original edge. -/
  edge : C.low.E
  /-- Parameter gap. -/
  gap : (C.grid edge).Gap

namespace Segment

variable {C}

instance : Finite C.Segment := by
  let f : C.Segment → Σ e, (C.grid e).Gap := fun a ↦ ⟨a.edge, a.gap⟩
  apply Finite.of_injective f
  rintro ⟨e, J⟩ ⟨f, K⟩ h
  cases h
  rfl

variable (a : C.Segment)

/-- Edge path on the smaller segment. -/
def arc : C(ℝ, X) := ⟨fun t ↦ C.low.edge a.edge (a.gap.coord t), by fun_prop⟩

/-- Open segment. -/
def zone := a.arc '' Ioo 0 1

/-- The same segment with endpoints. -/
def closed := a.arc '' I

theorem zone_eq : a.zone = C.low.edge a.edge '' a.gap.region := by
  rw [← a.gap.image, image_image]
  rfl

theorem compact : IsCompact a.closed := isCompact_Icc.image a.arc.continuous

theorem pathConnected : IsPathConnected a.closed :=
  ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, unitInterval.zero_mem⟩).image a.arc.continuous

theorem in_graph : a.closed ⊆ C.low.space := by
  rintro _ ⟨t, ht, rfl⟩
  exact C.low.on_edge _ (a.gap.mem_I ht)

theorem zone_subset : a.zone ⊆ a.closed := image_mono Ioo_subset_Icc_self

theorem inj : InjOn a.arc (Ioo 0 1) := by
  intro t ht s hs h
  exact a.gap.coord.injective (C.low.inj _ (a.gap.subset (a.gap.mem_region.mpr ht))
    (a.gap.subset (a.gap.mem_region.mpr hs)) h)

theorem separate : Pairwise fun a b : C.Segment ↦ Disjoint a.zone b.zone := by
  rintro ⟨e, J⟩ ⟨f, K⟩ hn
  rw [zone_eq, zone_eq]
  apply disjoint_left.mpr
  rintro _ ⟨t, ht, rfl⟩ ⟨s, hs, he⟩
  obtain ⟨h, rfl⟩ := C.low.unique (K.subset hs) (Ioo_subset_Icc_self (J.subset ht)) he
  change f = e at h
  subst f
  exact hn (congrArg (Segment.mk e) (Grid.Gap.unique ht hs))

end Segment

end TopologyByExample.FixedPointIndex.Cells
