/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.VolterraSpaces
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Uncountable rows with cofinite tails

Every nonempty open set contains an entire tail. Every nonempty Gδ set
contains a tail up to countably many exceptions. Two such sets have
dense intersection although the sequence of open tails has empty intersection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.WideCofiniteLevels

/-- An array indexed by the natural numbers, each row of size continuum. -/
structure Space where
  /-- The row index. -/
  row : ℕ
  /-- A position within the row. -/
  col : Set ℕ

instance : Nonempty Space := ⟨⟨0, ∅⟩⟩

instance : Nontrivial Space := ⟨⟨0, ∅⟩, ⟨1, ∅⟩, by simp⟩

/-- The rows starting at index `n`. -/
def tail (n : ℕ) : Set Space := {x | n ≤ x.row}

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, (tail x.row \ U).Finite
  isOpen_univ := by simp
  isOpen_inter U V hu hv x hx := by
    rw [sdiff_inter]
    exact (hu x hx.1).union (hv x hx.2)
  isOpen_sUnion F hf x hx := by
    obtain ⟨U, hU, hu⟩ := mem_sUnion.mp hx
    exact (hf U hU x hu).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hU))

instance t1 : T1Space Space := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp fun y _ ↦ ?_⟩
  rw [sdiff_compl]
  exact (finite_singleton x).subset inter_subset_right

private theorem open_tail (n : ℕ) : IsOpen (tail n) := by
  intro x hx
  have h : tail x.row ⊆ tail n :=
    fun y hy ↦ le_trans (show n ≤ x.row from hx) (show x.row ≤ y.row from hy)
  rw [sdiff_eq_empty.mpr h]
  exact finite_empty

private theorem contains_tail {U : Set Space} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ n, tail n ⊆ U := by
  obtain ⟨x, hx⟩ := hu
  obtain ⟨m, hm⟩ := ((ho x hx).image Space.row).bddAbove
  refine ⟨max x.row (m + 1), fun y hy ↦ ?_⟩
  obtain ⟨hxy, hmy⟩ := max_le_iff.mp (show max x.row (m + 1) ≤ y.row from hy)
  exact by_contra fun h ↦ Nat.not_le_of_gt hmy (hm (mem_image_of_mem _ ⟨hxy, h⟩))

/-- The tails form a countable π-base. -/
theorem piWeight : CountablePiWeight Space := by
  refine ⟨range tail, ⟨?_, ?_⟩, countable_range tail⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨open_tail n, ⟨⟨n, ∅⟩, Nat.le_refl n⟩⟩
  · intro U ho hu
    obtain ⟨n, hn⟩ := contains_tail ho hu
    exact ⟨_, mem_range_self n, hn⟩

private theorem dense_tail (n : ℕ) : Dense (tail n) := by
  apply dense_iff_inter_open.mpr
  intro U ho hu
  obtain ⟨m, hm⟩ := contains_tail ho hu
  exact ⟨⟨max m n, ∅⟩, hm (le_max_left m n), le_max_right m n⟩

/-- The complements of the tails are nowhere dense and cover the space. -/
theorem meagre : ¬ ¬ IsMeagre (univ : Set Space) := by
  apply not_not.mpr
  refine isMeagre_iff_countable_union_isNowhereDense.mpr
    ⟨range fun n ↦ (tail n)ᶜ, ?_, countable_range _, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (isClosed_compl_and_isNowhereDense_compl.mpr ⟨open_tail n, dense_tail n⟩).2
  · intro x _
    exact mem_sUnion.mpr ⟨_, mem_range_self (x.row + 1), Nat.not_succ_le_self _⟩

private theorem countable_error {A : Set Space} (ha : IsGδ A) {x : Space} (hx : x ∈ A) :
    (tail x.row \ A).Countable := by
  obtain ⟨V, hV, rfl⟩ := ha.eq_iInter_nat
  have h : ∀ i, (tail x.row \ V i).Countable :=
    fun i ↦ (hV i x (mem_iInter.mp hx i)).countable
  apply (countable_iUnion h).mono
  rintro y ⟨hy, h'⟩
  by_contra hn
  exact h' (mem_iInter.mpr fun i ↦ by_contra fun hi ↦ hn (mem_iUnion.mpr ⟨i, hy, hi⟩))

private theorem avoid {E : Set Space} (h : E.Countable) (n : ℕ) :
    ∃ a, (⟨n, a⟩ : Space) ∉ E := by
  have : Uncountable (Set ℕ) := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_set]
    exact (Cardinal.aleph0_le_mk ℕ).trans_lt (Cardinal.cantor _)
  by_contra! hall
  have hu : (univ : Set (Set ℕ)) ⊆ Space.col '' E :=
    fun a _ ↦ ⟨⟨n, a⟩, hall a, rfl⟩
  exact not_countable (countable_univ_iff.mp ((h.image _).mono hu))

/-- Two dense Gδ sets each contain a tail up to countably many points, so they meet in
every row far enough along. -/
theorem volterra : VolterraSpace Space := by
  intro A B da ga db gb
  obtain ⟨a, ha⟩ := da.nonempty
  obtain ⟨b, hb⟩ := db.nonempty
  apply dense_iff_inter_open.mpr
  intro U ho hu
  obtain ⟨m, hm⟩ := contains_tail ho hu
  let n := max m (max a.row b.row)
  obtain ⟨z, hz⟩ := avoid ((countable_error ga ha).union (countable_error gb hb)) n
  have hn : m ≤ n := le_max_left _ _
  have hn' : max a.row b.row ≤ n := le_max_right _ _
  obtain ⟨ha', hb'⟩ := max_le_iff.mp hn'
  exact ⟨⟨n, z⟩, hm hn, by_contra fun h ↦ hz (.inl ⟨ha', h⟩),
    by_contra fun h ↦ hz (.inr ⟨hb', h⟩)⟩

end TopologyByExample.WideCofiniteLevels
