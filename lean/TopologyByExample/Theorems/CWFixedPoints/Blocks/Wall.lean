/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Blocks.Blocks

/-!
# A nonconstant attaching map cannot leave its block off the graph

If a wall has a point outside the graph and the lower cells already in
its block, choose such a point in a cell of greatest possible dimension.
Near that point all the remaining image lies in the chosen open cell.
A varying path there gives a direct link, contradicting the choice.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cells

variable {X : Type} [TopologicalSpace X] [T2Space X] (C : Cells X)

/-- Find a relatively open part of a set in a single high cell. -/
theorem highest {A W : Set X} (ha : IsClosed A) (hl : C.low.space ⊆ A)
    (h : ¬ W ⊆ A) :
    ∃ i, ∃ x ∈ W, x ∉ A ∧ x ∈ (C.disk i).cell ∧
      ∃ U ∈ 𝓝 x, W ∩ U ⊆ (C.disk i).cell := by
  classical
  let P (i : C.H) := ∃ x ∈ W, x ∉ A ∧ x ∈ (C.disk i).cell
  let D := Finset.univ.filter P
  have hd : D.Nonempty := by
    obtain ⟨x, hx, hn⟩ := not_subset.mp h
    obtain ⟨i, hi⟩ := (C.cover x).resolve_left (fun he ↦ hn (hl he))
    exact ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ _, x, hx, hn, hi⟩⟩
  obtain ⟨i, hi, hmax⟩ := D.exists_max_image (fun j ↦ (C.disk j).dim) hd
  obtain ⟨x, hx, hn, hcell⟩ := (Finset.mem_filter.mp hi).2
  let B := (D : Set C.H) \ {i}
  have hb : x ∉ C.body B := by
    intro hx'
    obtain ⟨j, hj, h⟩ := C.mem_body.mp hx'
    rcases C.whole_dim hcell h with he | he
    · exact hj.2 he.symm
    exact he.not_ge (hmax j hj.1)
  have ho := (ha.union (C.compact_body B).isClosed).isOpen_compl
  refine ⟨i, x, hx, hn, hcell, _, ho.mem_nhds (show x ∉ A ∪ C.body B from
    not_or.mpr ⟨hn, hb⟩), ?_⟩
  rintro y ⟨hy, hy'⟩
  have hn' : y ∉ A := fun h ↦ hy' (Or.inl h)
  obtain ⟨j, hj⟩ := (C.cover y).resolve_left (fun he ↦ hn' (hl he))
  by_cases he : j = i
  · exact he ▸ hj
  have hB : j ∈ B := ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, y, hy, hn', hj⟩, he⟩
  exact (hy' (Or.inr (C.whole_subset hB ((C.disk j).cell_subset hj)))).elim

/-- The wall of a cell, unless constant, stays in the low graph and the
closed lower cells of its own block. -/
theorem wall_subset {B : Set C.H} (hb : B ∈ C.blocks) {i : C.H} (hi : i ∈ B)
    (hn : (range (C.disk i).wall).Nontrivial) :
    range (C.disk i).wall ⊆ C.low.space ∪ C.body (C.below B i) := by
  by_contra h
  have hc := C.low.compact.isClosed.union (C.compact_body (C.below B i)).isClosed
  obtain ⟨j, x, hx, ha, hj, U, hu, hU⟩ := C.highest hc subset_union_left h
  have hd : (C.disk j).dim < (C.disk i).dim := by
    rcases C.lower i x hx with hl | ⟨k, hk, he⟩
    · exact (ha (Or.inl hl)).elim
    rw [C.eq_of_mem hj he]
    exact hk
  have := (C.disk i).boundary_connected
  have := (C.disk i).boundary_local
  obtain ⟨s, hs, hs'⟩ := varying_path hn hx hu
  have hr : range ((C.disk i).wall.comp s) ⊆ range (C.disk j).chart := by
    rw [(C.disk j).range_chart]
    exact range_subset_iff.mpr fun t ↦ hU ⟨mem_range_self _, hs' t⟩
  obtain ⟨b, he⟩ := lift_embedded (C.disk j).chart_embedding hr
  have hne : b 0 ≠ b 1 := fun h ↦ hs ((he 0).symm.trans
    ((congrArg (C.disk j).chart h).trans (he 1)))
  have he' : C.direct j i := ⟨hd, b, s, hne, fun t ↦ (he t).symm⟩
  have hm : j ∈ B := C.block_closed hb hi
    (Relation.EqvGen.symm j i (Relation.EqvGen.rel _ _ (Or.inl he')))
  exact ha (Or.inr (C.whole_subset (show j ∈ C.below B i from ⟨hm, hd⟩)
    ((C.disk j).cell_subset hj)))

end TopologyByExample.FixedPointIndex.Cells
