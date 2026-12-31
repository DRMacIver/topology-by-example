/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Blocks.HighCell
public import TopologyByExample.Theorems.CWFixedPoints.Blocks.Trap

/-!
# Grouping the higher cells of a finite complex

Connect two cells when the attaching map of one has a varying path
in the interior of the other, or when both have access to a common
interval in the graph. A block is one equivalence class of this relation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

/-- A finite graph and finitely many cells of higher dimensions. -/
structure Cells (X : Type) [TopologicalSpace X] where
  /-- The graph. -/
  low : Skeleton X
  /-- High cell labels. -/
  H : Type
  /-- Finitely many high cells. -/
  [finite : Fintype H]
  /-- The high cells. -/
  disk : H → HighCell X
  /-- High interiors miss the graph. -/
  away : ∀ i, Disjoint (disk i).cell low.space
  /-- Distinct high interiors are disjoint. -/
  separate : Pairwise fun i j ↦ Disjoint (disk i).cell (disk j).cell
  /-- The attaching map takes values in lower cells. -/
  lower : ∀ i x, x ∈ range (disk i).wall →
    x ∈ low.space ∨ ∃ j, (disk j).dim < (disk i).dim ∧ x ∈ (disk j).cell
  /-- Every point lies in the graph or a high cell. -/
  cover : ∀ x, x ∈ low.space ∨ ∃ i, x ∈ (disk i).cell

attribute [instance] Cells.finite

namespace Cells

variable {X : Type} [TopologicalSpace X] (C : Cells X)

/-- Link through the interior of the earlier cell. -/
def direct (i j : C.H) : Prop :=
  (C.disk i).dim < (C.disk j).dim ∧
    ∃ (b : C(I, (C.disk i).V)) (s : C(I, (C.disk j).boundary)),
      b 0 ≠ b 1 ∧ ∀ t, (C.disk j).wall (s t) = (C.disk i).chart (b t)

/-- Link through an interval in an edge. -/
def overlap (i j : C.H) : Prop :=
  ∃ e, (reach (C.low.edge e) (C.disk i).wall ∩ reach (C.low.edge e) (C.disk j).wall).Nonempty

/-- Belonging to the same block. -/
def together := Relation.EqvGen (fun i j ↦ C.direct i j ∨ C.overlap i j)

/-- The block containing a high cell. -/
def block (i : C.H) : Set C.H := {j | C.together i j}

/-- Collection of blocks, without repetitions. -/
def blocks := range C.block

/-- Union of the closed high cells in a family. -/
def body (B : Set C.H) : Set X := ⋃ i ∈ B, (C.disk i).whole

/-- All cells of B of dimension strictly less than that of i. -/
def below (B : Set C.H) (i : C.H) := {j ∈ B | (C.disk j).dim < (C.disk i).dim}

theorem mem_body {B : Set C.H} {x : X} : x ∈ C.body B ↔ ∃ i ∈ B, x ∈ (C.disk i).whole := by
  simp only [body, mem_iUnion, exists_prop]

theorem whole_subset {B : Set C.H} {i : C.H} (hi : i ∈ B) :
    (C.disk i).whole ⊆ C.body B :=
  fun _ hx ↦ C.mem_body.mpr ⟨i, hi, hx⟩

theorem body_mono {A B : Set C.H} (h : A ⊆ B) : C.body A ⊆ C.body B := by
  intro x hx
  obtain ⟨i, hi, he⟩ := C.mem_body.mp hx
  exact C.whole_subset (h hi) he

theorem compact_body (B : Set C.H) : IsCompact (C.body B) :=
  (toFinite B).isCompact_biUnion fun i _ ↦ (C.disk i).compact

theorem body_empty : C.body ∅ = ∅ := by simp [body]

theorem body_insert (i : C.H) (B : Set C.H) :
    C.body (insert i B) = (C.disk i).whole ∪ C.body B := by
  simp [body]

theorem eq_of_mem {i j : C.H} {x : X}
    (hi : x ∈ (C.disk i).cell) (hj : x ∈ (C.disk j).cell) : i = j := by
  by_contra h
  exact disjoint_left.mp (C.separate h) hi hj

theorem whole_dim {i j : C.H} {x : X}
    (hi : x ∈ (C.disk i).cell) (hj : x ∈ (C.disk j).whole) :
    i = j ∨ (C.disk i).dim < (C.disk j).dim := by
  rw [(C.disk j).whole_eq] at hj
  rcases hj with h | h
  · exact Or.inl (C.eq_of_mem hi h)
  rcases C.lower j x h with h | ⟨k, hk, hx⟩
  · exact (disjoint_left.mp (C.away i) hi h).elim
  exact Or.inr (C.eq_of_mem hi hx ▸ hk)

theorem body_low (B : Set C.H) (e : C.low.E) :
    C.low.edge e ⁻¹' C.body B ∩ Ioo 0 1 =
      C.low.edge e ⁻¹' (⋃ i ∈ B, range (C.disk i).wall) ∩ Ioo 0 1 := by
  ext t
  constructor
  · rintro ⟨hx, ht⟩
    obtain ⟨i, hi, h⟩ := C.mem_body.mp hx
    rw [(C.disk i).whole_eq] at h
    exact ⟨mem_iUnion₂.mpr ⟨i, hi, h.resolve_left fun he ↦ disjoint_left.mp
      (C.away i) he (C.low.on_edge e (Ioo_subset_Icc_self ht))⟩, ht⟩
  rintro ⟨hx, ht⟩
  obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp hx
  exact ⟨C.whole_subset hi ((C.disk i).wall_subset h), ht⟩

end Cells

end TopologyByExample.FixedPointIndex
