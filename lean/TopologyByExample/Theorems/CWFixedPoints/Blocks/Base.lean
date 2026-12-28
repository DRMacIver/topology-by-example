/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Blocks.Wall

/-!
# The base of a block

Removing its high open cells leaves a subset of the original graph
and at most finitely many additional points. Such extra points are
values of constant attaching maps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.FixedPointIndex.Cells

variable {X : Type} [TopologicalSpace X] (C : Cells X) {B D : Set C.H}

/-- Union of the high interiors of a family. -/
def interiors (B : Set C.H) := ⋃ i ∈ B, (C.disk i).cell

/-- Base on which the high cells of B will be attached. -/
def base (B : Set C.H) := C.body B \ C.interiors B

/-- Values of constant attaching maps. -/
def exceptional : Set X :=
  ⋃ i ∈ {i | (range (C.disk i).wall).Subsingleton}, range (C.disk i).wall

theorem finite_exceptional : C.exceptional.Finite :=
  (toFinite _).biUnion fun _ hi ↦ Set.Subsingleton.finite hi

theorem interiors_disjoint (hd : Disjoint B D) : Disjoint (C.interiors B) (C.interiors D) := by
  apply disjoint_left.mpr
  intro x hx hy
  obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp hx
  obtain ⟨j, hj, h'⟩ := mem_iUnion₂.mp hy
  exact disjoint_left.mp hd hi (C.eq_of_mem h h' ▸ hj)

theorem low_base {x : X} (hl : x ∈ C.low.space) (hx : x ∈ C.body B) : x ∈ C.base B := by
  refine ⟨hx, fun h ↦ ?_⟩
  obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp h
  exact disjoint_left.mp (C.away i) hi hl

theorem first_cell {x : X} (hx : x ∈ C.body B) :
    ∃ i ∈ B, x ∈ (C.disk i).whole ∧ x ∉ C.body (C.below B i) := by
  classical
  let D := Finset.univ.filter fun i ↦ i ∈ B ∧ x ∈ (C.disk i).whole
  obtain ⟨i, hi, he⟩ := C.mem_body.mp hx
  obtain ⟨j, hj, hmin⟩ := D.exists_min_image (fun j ↦ (C.disk j).dim)
    ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi, he⟩⟩
  refine ⟨j, (Finset.mem_filter.mp hj).2.1, (Finset.mem_filter.mp hj).2.2, fun h ↦ ?_⟩
  obtain ⟨k, hk, he⟩ := C.mem_body.mp h
  exact hk.2.not_ge (hmin _ (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hk.1, he⟩))

theorem base_wall {x : X} (hx : x ∈ C.base B) :
    ∃ i ∈ B, x ∈ range (C.disk i).wall ∧ x ∉ C.body (C.below B i) := by
  obtain ⟨i, hi, he, hn⟩ := C.first_cell hx.1
  rw [(C.disk i).whole_eq] at he
  exact ⟨i, hi, he.resolve_left (fun h ↦ hx.2 (mem_iUnion₂.mpr ⟨i, hi, h⟩)), hn⟩

theorem base_nonempty (hb : B ∈ C.blocks) : (C.base B).Nonempty := by
  classical
  obtain ⟨i, hi, hmin⟩ := (toFinite B).toFinset.exists_min_image (fun j ↦ (C.disk j).dim)
    (by obtain ⟨k, hk⟩ := C.block_nonempty hb; exact ⟨k, (toFinite B).mem_toFinset.mpr hk⟩)
  have hi' : i ∈ B := by simpa using hi
  have := (C.disk i).boundary_connected
  let s := Classical.arbitrary (C.disk i).boundary
  have hw := mem_range_self (f := (C.disk i).wall) s
  refine ⟨_, C.whole_subset hi' ((C.disk i).wall_subset hw), ?_⟩
  intro h
  obtain ⟨j, hj, he⟩ := mem_iUnion₂.mp h
  rcases C.lower _ _ hw with h | ⟨k, hk, h'⟩
  · exact disjoint_left.mp (C.away j) he h
  have hle := hmin j (by simpa using hj)
  exact hk.not_ge (C.eq_of_mem he h' ▸ hle)

variable [T2Space X]

theorem base_subset (hb : B ∈ C.blocks) :
    C.base B ⊆ C.low.space ∪ C.exceptional := by
  intro x hx
  obtain ⟨i, hi, he, hn⟩ := C.base_wall hx
  by_cases h : (range (C.disk i).wall).Nontrivial
  · exact Or.inl ((C.wall_subset hb hi h he).resolve_right hn)
  exact Or.inr (mem_iUnion₂.mpr ⟨i, not_nontrivial_iff.mp h, he⟩)

theorem off_graph (hb : B ∈ C.blocks) (hd : D ∈ C.blocks) (hne : B ≠ D) :
    C.body B ∩ C.body D ⊆ C.low.space ∪ C.exceptional := by
  rintro x ⟨hx, hy⟩
  by_cases h : x ∈ C.interiors B
  · have h' := disjoint_left.mp (C.interiors_disjoint (C.blocks_disjoint hb hd hne)) h
    exact C.base_subset hd ⟨hy, h'⟩
  exact C.base_subset hb ⟨hx, h⟩

end TopologyByExample.FixedPointIndex.Cells
