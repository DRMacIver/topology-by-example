/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaStrips.Scale

/-!
# Almost disjoint families of strips and columns

Code the grid by the natural numbers. Each strip is finite in each
column and is eventually disjoint from any earlier strip. Thus any
subcollection of strips and any subcollection of columns together
give an almost disjoint family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Strips

open CardinalCharacteristics PsiPartitions

/-- An entire vertical line of the grid. -/
def column (n : ℕ) := range (Nat.pair n)

theorem mem_column {n p : ℕ} : p ∈ column n ↔ p.unpair.1 = n := by
  constructor
  · rintro ⟨k, rfl⟩
    rw [Nat.unpair_pair]
  intro h
  exact ⟨p.unpair.2, by rw [← h, Nat.pair_unpair]⟩

theorem infinite_column (n : ℕ) : (column n).Infinite :=
  infinite_range_of_injective fun _ _ h ↦ (Nat.pair_eq_pair.mp h).2

theorem disjoint_columns {m n : ℕ} (h : m ≠ n) : Disjoint (column m) (column n) :=
  Set.disjoint_left.mpr fun _ hm hn ↦ h ((mem_column.mp hm).symm.trans (mem_column.mp hn))

theorem injective_column : Injective column := by
  intro m n he
  have hm : Nat.pair m 0 ∈ column m := mem_range_self _
  rw [he, mem_column, Nat.unpair_pair] at hm
  exact hm

namespace System

variable (s : System)

/-- One strip, including both endpoints in every column. -/
def strip (i : BoundingIndex) : Set ℕ :=
  {p | s.lower i p.unpair.1 ≤ p.unpair.2 ∧ p.unpair.2 ≤ s.upper i p.unpair.1}

theorem pair_mem {n k : ℕ} {i : BoundingIndex} :
    Nat.pair n k ∈ s.strip i ↔ s.lower i n ≤ k ∧ k ≤ s.upper i n := by
  simp only [strip, mem_ofPred_eq, Nat.unpair_pair]

theorem infinite_strip (i : BoundingIndex) : (s.strip i).Infinite := by
  let f (n) := Nat.pair n (s.lower i n)
  have hi : Injective f := fun _ _ h ↦ (Nat.pair_eq_pair.mp h).1
  apply (infinite_range_of_injective hi).mono
  rintro _ ⟨n, rfl⟩
  exact s.pair_mem.mpr ⟨le_rfl, s.le i n⟩

theorem finite_column (i : BoundingIndex) (n : ℕ) :
    (s.strip i ∩ column n).Finite := by
  apply ((finite_Iic (s.upper i n)).image (Nat.pair n)).subset
  rintro _ ⟨hm, k, rfl⟩
  exact ⟨k, (s.pair_mem.mp hm).2, rfl⟩

/-- Within a strip, restricting the first coordinate to a finite
set leaves only finitely many points. -/
theorem finite_of_columns (i : BoundingIndex) {E : Set ℕ} (he : E.Finite) :
    {p ∈ s.strip i | p.unpair.1 ∈ E}.Finite := by
  apply (he.biUnion (fun n _ ↦ s.finite_column i n)).subset
  rintro p ⟨hp, hn⟩
  exact mem_biUnion hn ⟨hp, mem_column.mpr rfl⟩

theorem finite_earlier {i j : BoundingIndex} (h : i < j) :
    (s.strip i ∩ s.strip j).Finite := by
  obtain ⟨k, hk⟩ := eventually_atTop.1 (s.sep h)
  apply (s.finite_of_columns i (finite_Iio k)).subset
  rintro p ⟨hp, hq⟩
  exact ⟨hp, lt_of_not_ge fun he ↦ (hk _ he).not_ge (hq.1.trans hp.2)⟩

theorem finite_inter {i j : BoundingIndex} (h : i ≠ j) : (s.strip i ∩ s.strip j).Finite := by
  rcases h.lt_or_gt with h | h
  · exact s.finite_earlier h
  rw [inter_comm]
  exact s.finite_earlier h

/-- Only the chosen strips. -/
def strips (J : Set BoundingIndex) : Data J where
  trace i := s.strip i.val
  infinite _ := s.infinite_strip _
  finite _ _ h := s.finite_inter (mt Subtype.ext h)

/-- Any subfamily of the enlarged family, given by its two sets of labels. -/
def family (J : Set BoundingIndex) (C : Set ℕ) := s.strip '' J ∪ column '' C

theorem strip_ne_column (i : BoundingIndex) (n : ℕ) : s.strip i ≠ column n := by
  intro h
  have ht := s.finite_column i n
  rw [h, inter_self] at ht
  exact infinite_column _ ht

theorem almostDisjoint (J : Set BoundingIndex) (C : Set ℕ) :
    IsAlmostDisjointFamily (s.family J C) := by
  constructor
  · rintro _ (⟨i, -, rfl⟩ | ⟨n, -, rfl⟩)
    · exact s.infinite_strip i
    exact infinite_column n
  rintro _ (⟨i, -, rfl⟩ | ⟨n, -, rfl⟩) _ (⟨j, -, rfl⟩ | ⟨m, -, rfl⟩) h
  · exact s.finite_inter (mt (congrArg _) h)
  · exact s.finite_column i m
  · rw [inter_comm]
    exact s.finite_column j n
  rw [disjoint_iff_inter_eq_empty.mp (disjoint_columns (mt (congrArg _) h))]
  exact finite_empty

theorem pure (J : Set BoundingIndex) :
    s.family J ∅ = range (s.strips J).trace := by
  rw [family, image_empty, union_empty, image_eq_range]
  rfl

theorem monotone (J : Set BoundingIndex) : Monotone (s.family J) :=
  fun _ _ h ↦ union_subset_union Subset.rfl (image_mono h)

theorem difference (J : Set BoundingIndex) {C D : Set ℕ} :
    s.family J C \ s.family J D = column '' (C \ D) := by
  ext S
  constructor
  · rintro ⟨ha | ⟨n, hn, rfl⟩, hb⟩
    · exact (hb (.inl ha)).elim
    exact ⟨n, ⟨hn, fun hm ↦ hb (.inr (mem_image_of_mem column hm))⟩, rfl⟩
  rintro ⟨n, hn, rfl⟩
  refine ⟨.inr (mem_image_of_mem column hn.1), ?_⟩
  rintro (⟨i, -, he⟩ | ⟨m, hm, he⟩)
  · exact s.strip_ne_column i n he
  exact hn.2 (injective_column he ▸ hm)

end System

end TopologyByExample.Alpha.Strips
