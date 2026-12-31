/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Blocks.BlockGraph
public import TopologyByExample.Theorems.CWFixedPoints.Assembly.Builder
import Mathlib.Data.Fin.Tuple.Sort

/-!
# Ordering the cells of a block

Start with the block graph and add the high cells in order of dimension.
All stages are compact CW complexes. Each attachment has its boundary in
the preceding stage and its interior disjoint from that stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.FixedPointIndex.Cells

variable {X : Type} [TopologicalSpace X] (C : Cells X)

/-- A block enumerated in order of dimension. -/
structure Sequence (B : Set C.H) (n : ℕ) where
  /-- The family really is a block. -/
  block : B ∈ C.blocks
  /-- Labels in order of attachment. -/
  label : Fin n → C.H
  /-- No cell is used twice. -/
  inj : Function.Injective label
  /-- The enumeration covers exactly the block. -/
  onto : range label = B
  /-- Earlier cells have at most the dimensions of later ones. -/
  mono : Monotone (fun i ↦ (C.disk (label i)).dim)

variable {B : Set C.H} {n : ℕ}

theorem exists_sequence (hb : B ∈ C.blocks) : ∃ n, Nonempty (C.Sequence B n) := by
  classical
  let e := (Fintype.equivFin B).symm
  let p := fun i ↦ (C.disk (e i).val).dim
  let f := (Tuple.sort p).trans e
  refine ⟨_, ⟨⟨hb, Subtype.val ∘ f, Subtype.val_injective.comp f.injective, ?_,
    Tuple.monotone_sort p⟩⟩⟩
  ext i
  constructor
  · rintro ⟨k, rfl⟩
    exact (f k).property
  intro hi
  exact ⟨f.symm ⟨i, hi⟩, congrArg Subtype.val (f.apply_symm_apply _)⟩

namespace Sequence

variable {C} (S : C.Sequence B n)

/-- The high cell at position i. -/
abbrev disk (i : Fin n) := C.disk (S.label i)

theorem member (i : Fin n) : S.label i ∈ B :=
  S.onto.le (mem_range_self i)

theorem index {j : C.H} (hj : j ∈ B) : ∃ i, S.label i = j := by
  rw [← S.onto] at hj
  exact hj

theorem before {i j : Fin n} (h : (S.disk i).dim < (S.disk j).dim) : i < j :=
  lt_of_not_ge fun hji ↦ h.not_ge (S.mono hji)

theorem lower (i : Fin n) {x : X} (hx : x ∈ range (S.disk i).wall) :
    x ∈ C.base B ∨ ∃ j, (S.disk j).dim < (S.disk i).dim ∧ x ∈ (S.disk j).whole := by
  by_cases h : x ∈ C.interiors B
  · obtain ⟨a, ha, h⟩ := mem_iUnion₂.mp h
    obtain ⟨j, rfl⟩ := S.index ha
    rcases C.lower _ _ hx with h' | ⟨b, hb, h'⟩
    · exact (disjoint_left.mp (C.away _) h h').elim
    have he := C.eq_of_mem h h'
    subst b
    exact Or.inr ⟨j, hb, (S.disk j).cell_subset h⟩
  exact Or.inl ⟨C.whole_subset (S.member i) ((S.disk i).wall_subset hx), h⟩

variable [T2Space X]

/-- Underlying set of the stage with the first k cells attached. -/
def part : ℕ → Set X
  | 0 => (C.graph B).space
  | k + 1 => C.base B ∪ ⋃ i : Fin n, ⋃ _ : i.val < k + 1, (S.disk i).whole

theorem mem_part {k : ℕ} {x : X} : x ∈ S.part k ↔
    x ∈ C.base B ∨ ∃ i : Fin n, i.val < k ∧ x ∈ (S.disk i).whole := by
  cases k with
  | zero => simp [part, C.graph_space S.block]
  | succ k => simp only [part, mem_union, mem_iUnion, exists_prop]

theorem last : S.part n = C.body B := by
  ext x
  rw [S.mem_part]
  constructor
  · rintro (h | ⟨i, -, h⟩)
    · exact h.1
    exact C.whole_subset (S.member i) h
  intro h
  obtain ⟨j, hj, h⟩ := C.mem_body.mp h
  obtain ⟨i, rfl⟩ := S.index hj
  exact Or.inr ⟨i, i.isLt, h⟩

theorem compact (k : ℕ) : IsCompact (S.part k) := by
  cases k with
  | zero => exact (C.graph B).compact
  | succ k =>
    exact (C.compact_base S.block).union (isCompact_iUnion fun i ↦
      isCompact_iUnion fun _ ↦ (S.disk i).compact)

theorem nonempty (k : ℕ) : (S.part k).Nonempty :=
  (C.base_nonempty S.block).mono fun _ h ↦ S.mem_part.mpr (Or.inl h)

theorem wall (i : Fin n) : range (S.disk i).wall ⊆ S.part i.val := by
  intro x hx
  apply S.mem_part.mpr
  rcases S.lower i hx with h | ⟨j, hj, he⟩
  · exact Or.inl h
  exact Or.inr ⟨j, S.before hj, he⟩

theorem off (i : Fin n) : Disjoint (S.disk i).cell (S.part i.val) := by
  apply disjoint_left.mpr
  intro x hx he
  rcases S.mem_part.mp he with h | ⟨j, hj, h⟩
  · exact h.2 (mem_iUnion₂.mpr ⟨_, S.member i, hx⟩)
  rcases C.whole_dim hx h with h' | h'
  · exact (show j < i from hj).ne (S.inj h').symm
  exact (S.before h').not_ge (show j < i from hj).le

theorem next (i : Fin n) : S.part (i.val + 1) = S.part i.val ∪ (S.disk i).whole := by
  ext x
  rw [mem_union, S.mem_part, S.mem_part]
  constructor
  · rintro (h | ⟨j, hj, h⟩)
    · exact Or.inl (Or.inl h)
    rcases (Nat.le_of_lt_succ hj).eq_or_lt with h' | h'
    · exact Or.inr (Fin.ext h' ▸ h)
    exact Or.inl (Or.inr ⟨j, h', h⟩)
  rintro ((h | ⟨j, hj, h⟩) | h)
  · exact Or.inl h
  · exact Or.inr ⟨j, Nat.lt_succ_of_lt hj, h⟩
  exact Or.inr ⟨i, Nat.lt_succ_self _, h⟩

theorem cw (k : ℕ) : CWComplexSpace (S.part k) := by
  refine (C.graph B).cw_add (fun i : {i : Fin n // i.val < k} ↦ S.disk i.val)
    (S.nonempty k) ?_ ?_ ?_ ?_
  · intro x
    rw [S.mem_part, C.graph_space S.block]
    exact or_congr_right ⟨fun ⟨i, hi, h⟩ ↦ ⟨⟨i, hi⟩, h⟩,
      fun ⟨i, h⟩ ↦ ⟨i.val, i.property, h⟩⟩
  · intro i
    rw [C.graph_space S.block]
    exact disjoint_left.mpr fun _ hx hy ↦ hy.2 (mem_iUnion₂.mpr ⟨_, S.member _, hx⟩)
  · exact fun _ _ h ↦ C.separate (S.inj.ne (Subtype.val_injective.ne h))
  intro i x hx
  rw [C.graph_space S.block]
  rcases S.lower i.val hx with h | ⟨j, hj, h⟩
  · exact Or.inl h
  exact Or.inr ⟨⟨j, lt_trans (S.before hj) i.property⟩, hj, h⟩

end Sequence

end TopologyByExample.FixedPointIndex.Cells
