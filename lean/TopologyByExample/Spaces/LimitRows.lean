/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Analysis.Real.Cardinality

/-!
# A point with two kinds of accumulating sets

Take countably many rows and a last row, all discrete of size two to
the continuum. Neighbourhoods of the extra point contain a tail of
the rows up to a set of size at most continuum. Thus the last row
meets every Gδ through this point, while the other rows have a cozero
union accumulating there.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.LimitRows

/-- One special point and the rows of type ω + 1. -/
inductive Space
  /-- The extra point. -/
  | apex
  /-- A point in a row with finite index. -/
  | row (i : ℕ) (a : Set ℝ)
  /-- A point in the final row. -/
  | last (a : Set ℝ)

open Space

instance : Nontrivial Space := ⟨apex, last ∅, by simp⟩

/-- The last row together with all sufficiently late finite rows. -/
def tail (n : ℕ) : Set Space := range last ∪ ⋃ i ≥ n, range (row i)

theorem tail_antitone : Antitone tail :=
  fun _ _ h ↦ union_subset_union_right _ (iUnion₂_mono' fun i hi ↦ ⟨i, h.trans hi, subset_rfl⟩)

instance : TopologicalSpace Space where
  IsOpen U := apex ∈ U → ∃ n, ∃ A : Set Space, #A ≤ 𝔠 ∧ tail n ⊆ U ∪ A
  isOpen_univ _ := ⟨0, ∅, by simp, fun _ _ ↦ .inl (mem_univ _)⟩
  isOpen_inter := by
    rintro U V hu hv ⟨hx, hy⟩
    obtain ⟨n, A, ha, hs⟩ := hu hx
    obtain ⟨m, B, hb, ht⟩ := hv hy
    refine ⟨max n m, A ∪ B, (mk_union_le _ _).trans
      (add_le_of_le aleph0_le_continuum ha hb), fun x hm ↦ ?_⟩
    rcases hs (tail_antitone (le_max_left _ _) hm) with h | h
    · exact (ht (tail_antitone (le_max_right _ _) hm)).imp (fun k ↦ ⟨h, k⟩) Or.inr
    exact .inr (.inl h)
  isOpen_sUnion S h hx := by
    obtain ⟨U, hu, hh⟩ := mem_sUnion.mp hx
    obtain ⟨n, A, ha, hs⟩ := h _ hu hh
    exact ⟨n, A, ha, hs.trans (union_subset_union_left _ (subset_sUnion_of_mem hu))⟩

/-- A set of at most continuum many isolated points is clopen. -/
theorem clopen_small {A : Set Space} (h : apex ∉ A) (ha : #A ≤ 𝔠) : IsClopen A := by
  refine ⟨isOpen_compl_iff.mp ?_, fun hp ↦ (h hp).elim⟩
  exact fun _ ↦ ⟨0, A, ha, by simp⟩

theorem clopen_row (n : ℕ) : IsClopen (range (row n)) := by
  refine ⟨isOpen_compl_iff.mp ?_, fun h ↦ by simp at h⟩
  intro _
  refine ⟨n + 1, ∅, by simp, fun x hx ↦ .inl ?_⟩
  rintro ⟨a, rfl⟩
  rcases hx with ⟨b, h⟩ | h
  · cases h
  obtain ⟨i, hi, b, he⟩ := mem_iUnion₂.mp h
  exact (Nat.ne_of_gt hi) (row.inj he).1

private theorem clopen_singleton {x : Space} (h : x ≠ apex) : IsClopen ({x} : Set Space) :=
  clopen_small (Ne.symm h) (by rw [mk_singleton]; exact one_le_aleph0.trans aleph0_le_continuum)

instance : T2Space Space where
  t2 x y h := by
    by_cases hx : x = apex
    · have hu := clopen_singleton (show y ≠ apex from h.symm.trans_eq hx)
      exact ⟨_, _, hu.isClosed.isOpen_compl, hu.isOpen, h, rfl, disjoint_compl_left⟩
    have hu := clopen_singleton hx
    exact ⟨_, _, hu.isOpen, hu.isClosed.isOpen_compl, rfl, h.symm, disjoint_compl_right⟩

private theorem escape {A : Set Space} (ha : #A ≤ 𝔠) {f : Set ℝ → Space}
    (hf : Injective f) : ∃ x, f x ∉ A := by
  by_contra! h
  have hle := (mk_le_of_injective (hf.codRestrict (s := A) h)).trans ha
  rw [mk_set, mk_real] at hle
  exact (cantor 𝔠).not_ge hle

theorem hit_row {U : Set Space} (hu : IsOpen U) (hp : apex ∈ U) :
    ∃ i, ∃ x, row i x ∈ U := by
  obtain ⟨i, A, ha, hs⟩ := hu hp
  obtain ⟨a, hx⟩ := escape ha (f := row i) (fun _ _ he ↦ (row.inj he).2)
  exact ⟨i, a, (hs (.inr (mem_iUnion₂.mpr ⟨i, le_rfl, mem_range_self _⟩))).resolve_right hx⟩

theorem hit_last {U : Set Space} (hu : IsGδ U) (hp : apex ∈ U) :
    ∃ x, last x ∈ U := by
  obtain ⟨V, ho, rfl⟩ := hu.eq_iInter_nat
  choose n A ha hs using fun i ↦ ho i (mem_iInter.mp hp i)
  have hA : #(⋃ i, A i) ≤ 𝔠 := (mk_iUnion_le _).trans (mul_le_of_le aleph0_le_continuum
    (mk_nat.trans_le aleph0_le_continuum) (ciSup_le' ha))
  obtain ⟨x, hx⟩ := escape hA (f := last) (fun _ _ he ↦ last.inj he)
  exact ⟨x, mem_iInter.mpr fun i ↦ (hs i (.inl (mem_range_self _))).resolve_right
    fun hi ↦ hx (mem_iUnion.mpr ⟨i, hi⟩)⟩

theorem almostDiscrete : AlmostDiscreteSpace Space := by
  refine ⟨apex, fun h ↦ ?_, fun _ hx ↦ (clopen_singleton hx).isOpen⟩
  obtain ⟨n, x, hx⟩ := hit_row h rfl
  simp at hx

theorem not_gdelta : ¬ ∀ x : Space, IsGδ ({x} : Set Space) := by
  intro h
  obtain ⟨x, hx⟩ := hit_last (h apex) rfl
  simp at hx

theorem not_countablyTight : ¬ CountablyTightSpace Space := by
  intro h
  have hc : apex ∈ closure (range last) := by
    refine mem_closure_iff.mpr fun U hu hp ↦ ?_
    obtain ⟨x, hx⟩ := hit_last hu.isGδ hp
    exact ⟨last x, hx, mem_range_self x⟩
  obtain ⟨A, hs, ha, hp⟩ := h.out _ _ hc
  have hn : apex ∉ A := fun he ↦ by have := hs he; simp at this
  exact hn ((clopen_small hn (ha.le_aleph0.trans aleph0_le_continuum)).isClosed.closure_eq ▸ hp)

end TopologyByExample.LimitRows
