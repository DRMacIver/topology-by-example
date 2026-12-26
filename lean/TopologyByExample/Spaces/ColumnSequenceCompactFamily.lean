/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnSequenceTests
public import TopologyByExample.Theorems.SparseTwin002

/-!
# Separating a discrete family of compact sets

Use every compact column together with the individual tips. Pairwise
disjoint open expansions of this family exist exactly when a single
function eventually bounds all the heights.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences.Data

open Set Filter Topology TopologicalSpace Space

variable {I : Type} (A : Data I)

/-- One compact space per column, and one singleton per tip. -/
def family : ℕ ⊕ I → Set A.Space
  | .inl n => range (base n)
  | .inr i => {tip i}

/-- Every member of this family is compact. -/
theorem compact_family (j : ℕ ⊕ I) : IsCompact (A.family j) := by
  cases j with
  | inl n => exact isCompact_range (A.continuous_base n)
  | inr i => exact isCompact_singleton

private theorem meets_band {n : ℕ} {j : ℕ ⊕ I}
    (h : (A.band n univ 0 ∩ A.family j).Nonempty) : j = .inl n := by
  cases j with
  | inl m =>
    obtain ⟨_, hx, x, rfl⟩ := h
    exact congrArg Sum.inl (column_of_base_mem hx)
  | inr i =>
    obtain ⟨_, hx, rfl⟩ := h
    exact (tip_notMem_band hx).elim

private theorem meets_tail {i : I} {j : ℕ ⊕ I}
    (h : (A.tail i 0 ∩ A.family j).Nonempty) : j = .inr i := by
  cases j with
  | inl m =>
    obtain ⟨_, hx, x, rfl⟩ := h
    exact (base_notMem_tail hx).elim
  | inr j =>
    obtain ⟨_, hx, rfl⟩ := h
    exact congrArg Sum.inr (tip_mem_tail.mp hx)

/-- The family of compact columns and tips is discrete. -/
theorem discrete_family : IsDiscreteFamily A.family := by
  intro p
  cases p with
  | base n x =>
    exact ⟨_, A.isOpen_band isOpen_univ 0, base_mem_band.mpr (mem_univ x),
      fun _ _ h h' ↦ (A.meets_band h).trans (A.meets_band h').symm⟩
  | tip i =>
    exact ⟨_, A.isOpen_tail i 0, tip_mem_tail.mpr rfl,
      fun _ _ h h' ↦ (A.meets_tail h).trans (A.meets_tail h').symm⟩
  | term i n =>
    exact ⟨_, A.isOpen_tail i 0, term_mem_tail.mpr ⟨rfl, Nat.zero_le n⟩,
      fun _ _ h h' ↦ (A.meets_tail h).trans (A.meets_tail h').symm⟩

/-- A pairwise disjoint open expansion of the compact family. -/
def ExpandsFamily : Prop :=
  ∃ U : ℕ ⊕ I → Set A.Space, (∀ j, IsOpen (U j) ∧ A.family j ⊆ U j) ∧
    Pairwise (fun i j ↦ Disjoint (U i) (U j))

/-- Grouping the expansions on each side separates the bottom from the tips. -/
theorem bounded_of_expandsFamily (h : A.ExpandsFamily) : A.Bounded := by
  obtain ⟨U, hu, hd⟩ := h
  apply A.bottom_separated_iff.mp
  refine ⟨⋃ n, U (.inl n), ⋃ i, U (.inr i), isOpen_iUnion fun _ ↦ (hu _).1,
    isOpen_iUnion fun _ ↦ (hu _).1, ?_, ?_, ?_⟩
  · intro p hp
    obtain ⟨n, x, _, rfl⟩ := mem_iUnion.mp hp
    exact mem_iUnion.mpr ⟨n, (hu (.inl n)).2 (mem_range_self x)⟩
  · rintro _ ⟨i, rfl⟩
    exact mem_iUnion.mpr ⟨i, (hu (.inr i)).2 rfl⟩
  exact disjoint_iUnion_left.mpr fun n ↦ disjoint_iUnion_right.mpr fun i ↦ hd (by simp)

/-- Distinct tips have disjoint tails. -/
theorem disjoint_tail {i j : I} (h : i ≠ j) (k l : ℕ) :
    Disjoint (A.tail i k) (A.tail j l) := by
  apply disjoint_left.mpr
  rintro _ (rfl | ⟨m, _, rfl⟩) hp
  · exact h (tip_mem_tail.mp hp)
  exact h (term_mem_tail.mp hp).1

/-- The discrete compact family separates if and only if the heights are bounded. -/
theorem expandsFamily_iff : A.ExpandsFamily ↔ A.Bounded := by
  refine ⟨A.bounded_of_expandsFamily, fun h ↦ ?_⟩
  obtain ⟨U, V, hu, hv, hs, ht, hd⟩ := A.bottom_separated_iff.mpr h
  let W : ℕ ⊕ I → Set A.Space
    | .inl n => A.band n univ 0 ∩ U
    | .inr i => A.tail i 0 ∩ V
  refine ⟨W, ?_, ?_⟩
  · rintro (n | i)
    · refine ⟨(A.isOpen_band isOpen_univ 0).inter hu, ?_⟩
      rintro _ ⟨x, rfl⟩
      exact ⟨base_mem_band.mpr (mem_univ x), hs base_mem_bottom⟩
    exact ⟨(A.isOpen_tail i 0).inter hv,
      singleton_subset_iff.mpr ⟨tip_mem_tail.mpr rfl, ht tip_mem_tips⟩⟩
  rintro (n | i) (m | j) hn
  · exact (A.disjoint_band_of_ne (mt (congrArg Sum.inl) hn) univ univ 0 0).mono
      inter_subset_left inter_subset_left
  · exact hd.mono inter_subset_right inter_subset_right
  · exact hd.symm.mono inter_subset_right inter_subset_right
  exact (A.disjoint_tail (mt (congrArg Sum.inr) hn) 0 0).mono inter_subset_left inter_subset_left

end TopologyByExample.ColumnSequences.Data
