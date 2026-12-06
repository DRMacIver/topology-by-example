/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.refinement_coarsening_criterion: closure under refinement and finite coarsening

The item is a remark that a family `𝒞 ⊆ (ω)^ω` of partitions of ω is closed under refinement and under finite
coarsening exactly when a single implication holds, quantified over finite partitions `S` and infinite
partitions `Y`.

The book's statement has the meet on the wrong side: as printed, the implication reads "`X ⊑ S ⊓ Y` and
`X ∈ 𝒞` imply `Y ∈ 𝒞`", and that condition is equivalent to closure under refinement alone (for example the
family consisting of the partition of ω into singletons satisfies it but is not closed under finite coarsening).
We assume the intended condition is "`S ⊓ X ⊑ Y` and `X ∈ 𝒞` imply `Y ∈ 𝒞`", the same shape as the definition
of a free family given just before; with it the equivalence holds (take `S = ∅` for refinement, where the meet
of `∅` and `X` is `X` itself; for finite coarsening the meet `S ⊓ X` is itself infinite, so it can serve as `Y`).

The meet `S ⊓ X` is quantified through the glossary predicate `IsPartitionMeet`, whose existence is not part of
this item, and the book's standing assumption `𝒞 ⊆ (ω)^ω` is the hypothesis `hC`. The relation `Z ⊑ Y` is
`IsCoarserThan Z Y`; both arguments are partitions of ω here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Trace criterion: `P ⊑ Q` as soon as every block of `P` meets the domain of `Q` in a union of blocks
of `Q`, provided the domain of `Q` lies inside the domain of `P`. -/
private lemma isCoarserThan_of_trace {P Q : Set (Set ℕ)} (hPQ : partitionDom Q ⊆ partitionDom P)
    (h : ∀ p ∈ P, ∃ R ⊆ Q, p ∩ partitionDom Q = ⋃₀ R) : IsCoarserThan P Q := by
  intro p hp
  obtain ⟨R, hRQ, hpR⟩ := h p hp
  exact ⟨R, hRQ, by rw [sUnion_inter_image_eq hPQ hRQ]; exact hpR⟩

/-- Every partition is coarser than itself. -/
private lemma isCoarserThan_self' (P : Set (Set ℕ)) : IsCoarserThan P P :=
  isCoarserThan_of_trace subset_rfl fun p hp =>
    ⟨{p}, Set.singleton_subset_iff.mpr hp, by
      rw [Set.sUnion_singleton]
      exact Set.inter_eq_left.mpr (Set.subset_sUnion_of_mem hp)⟩

/-- The empty family is a finite partition. -/
private lemma empty_mem_omegaFinPartitions : (∅ : Set (Set ℕ)) ∈ omegaFinPartitions := by
  show IsPartition (∅ : Set (Set ℕ)) ∧ ∃ n : ℕ, partitionDom (∅ : Set (Set ℕ)) = Iio n
  refine ⟨⟨by simp, by simp⟩, 0, ?_⟩
  ext x
  simp [partitionDom]

/-- The meet of `∅` and an infinite partition `X` is `X` itself. -/
private lemma isPartitionMeet_empty (X : Set (Set ℕ)) (hX : X ∈ omegaInfPartitions) :
    IsPartitionMeet ∅ X X := by
  have hX' : IsPartition X ∧ ⋃₀ X = univ := hX.1
  obtain ⟨hP, hU⟩ := hX'
  unfold IsPartitionMeet
  refine ⟨hP, ?_, ?_, isCoarserThan_self' X, fun _ _ _ _ h => h⟩
  · simp [partitionDom]
  · exact isCoarserThan_of_trace (by simp [partitionDom])
      (fun p _ => ⟨∅, Set.empty_subset _, by simp [partitionDom]⟩)

/-- Let `S` be a partition of `Iio n` and `X` an infinite partition of ω. Then there is an infinite partition
`Z'` of ω that is coarser than both: it keeps the blocks of `X` that miss `Iio n` and merges all blocks of `X`
that meet `Iio n` into one block. Only finitely many blocks of `X` meet `Iio n`, so `Z'` is infinite. -/
private lemma exists_infinite_common_coarsening {S X : Set (Set ℕ)} {n : ℕ}
    (hSdom : partitionDom S = Iio n) (hX : X ∈ omegaInfPartitions) :
    ∃ Z' : Set (Set ℕ), IsPartition Z' ∧ partitionDom Z' = univ ∧ Z'.Infinite ∧
      IsCoarserThan Z' S ∧ IsCoarserThan Z' X := by
  have hX' : IsPartition X ∧ ⋃₀ X = univ := hX.1
  obtain ⟨hXP, hXU⟩ := hX'
  have hXinf : X.Infinite := hX.2
  have hXdom : partitionDom X = univ := hXU
  obtain ⟨T, hT⟩ : ∃ T : Set (Set ℕ), T = {x | x ∈ X ∧ (x ∩ Iio n).Nonempty} := ⟨_, rfl⟩
  have memT : ∀ x, x ∈ T ↔ x ∈ X ∧ (x ∩ Iio n).Nonempty := by
    intro x
    rw [hT]
    rfl
  obtain ⟨M, hM⟩ : ∃ M : Set ℕ, M = ⋃₀ T := ⟨_, rfl⟩
  obtain ⟨Z', hZ'⟩ : ∃ Z' : Set (Set ℕ), Z' = {p | (p ∈ X ∧ p ∉ T ∨ p = M) ∧ p ≠ ∅} := ⟨_, rfl⟩
  have memZ' : ∀ p, p ∈ Z' ↔ (p ∈ X ∧ p ∉ T ∨ p = M) ∧ p ≠ ∅ := by
    intro p
    rw [hZ']
    rfl
  -- a block of X outside T is disjoint from M
  have hdisjXM : ∀ x ∈ X, x ∉ T → Disjoint x M := by
    intro x hx hxT
    rw [hM, Set.disjoint_sUnion_right]
    intro t ht
    exact hXP.2 x hx t ((memT t).1 ht).1 (by rintro rfl; exact hxT ht)
  have hT_fin : T.Finite := by
    have hTex : ∀ x ∈ T, ∃ k, k ∈ x ∩ Iio n := fun x hx => ((memT x).1 hx).2
    choose! f hf using hTex
    apply Set.Finite.of_finite_image (f := f)
    · exact (Set.finite_Iio n).subset (by
        rintro _ ⟨x, hx, rfl⟩
        exact (hf x hx).2)
    · intro x hx y hy hxy
      by_contra hne
      have hd := hXP.2 x ((memT x).1 hx).1 y ((memT y).1 hy).1 hne
      exact Set.disjoint_left.mp hd (hf x hx).1 (by rw [hxy]; exact (hf y hy).1)
  have hIioM : ∀ k ∈ Iio n, k ∈ M := by
    intro k hk
    have hk' : k ∈ ⋃₀ X := by
      rw [hXU]
      exact Set.mem_univ k
    obtain ⟨x, hxX, hkx⟩ := Set.mem_sUnion.mp hk'
    have hxT : x ∈ T := (memT x).2 ⟨hxX, ⟨k, hkx, hk⟩⟩
    rw [hM]
    exact Set.mem_sUnion_of_mem hkx hxT
  have hZ'P : IsPartition Z' := by
    refine ⟨?_, ?_⟩
    · intro h
      exact ((memZ' ∅).1 h).2 rfl
    · intro p hp q hq hpq
      obtain ⟨hp1, -⟩ := (memZ' p).1 hp
      obtain ⟨hq1, -⟩ := (memZ' q).1 hq
      rcases hp1 with ⟨hpX, hpT⟩ | hpM <;> rcases hq1 with ⟨hqX, hqT⟩ | hqM
      · exact hXP.2 p hpX q hqX hpq
      · rw [hqM]
        exact hdisjXM p hpX hpT
      · rw [hpM]
        exact (hdisjXM q hqX hqT).symm
      · exact absurd (hpM.trans hqM.symm) hpq
  have hZ'dom : partitionDom Z' = univ := by
    apply Set.eq_univ_of_forall
    intro k
    show k ∈ ⋃₀ Z'
    have hk : k ∈ ⋃₀ X := by
      rw [hXU]
      exact Set.mem_univ k
    obtain ⟨x, hxX, hkx⟩ := Set.mem_sUnion.mp hk
    by_cases hxT : x ∈ T
    · have hkM : k ∈ M := by
        rw [hM]
        exact Set.mem_sUnion_of_mem hkx hxT
      have hM0 : M ≠ ∅ := fun h => by simp [h] at hkM
      exact Set.mem_sUnion_of_mem hkM ((memZ' M).2 ⟨Or.inr rfl, hM0⟩)
    · have hx0 : x ≠ ∅ := by
        rintro rfl
        exact absurd hkx (Set.notMem_empty k)
      exact Set.mem_sUnion_of_mem hkx ((memZ' x).2 ⟨Or.inl ⟨hxX, hxT⟩, hx0⟩)
  have hZ'inf : Z'.Infinite := by
    have hsub : X \ T ⊆ Z' := by
      intro x hx
      refine (memZ' x).2 ⟨Or.inl ⟨hx.1, hx.2⟩, ?_⟩
      rintro rfl
      exact hXP.1 hx.1
    exact Set.Infinite.mono hsub (hXinf.sdiff hT_fin)
  refine ⟨Z', hZ'P, hZ'dom, hZ'inf, ?_, ?_⟩
  · refine isCoarserThan_of_trace (by rw [hZ'dom]; exact Set.subset_univ _) ?_
    intro p hp
    obtain ⟨hp1, -⟩ := (memZ' p).1 hp
    rcases hp1 with ⟨hpX, hpT⟩ | hpM
    · refine ⟨∅, Set.empty_subset _, ?_⟩
      have hempty : p ∩ Iio n = ∅ :=
        Set.not_nonempty_iff_eq_empty.mp (fun h => hpT ((memT p).2 ⟨hpX, h⟩))
      rw [hSdom, hempty, Set.sUnion_empty]
    · refine ⟨S, subset_rfl, ?_⟩
      have hSU : ⋃₀ S = Iio n := hSdom
      rw [hpM, hSdom, hSU]
      exact Set.inter_eq_right.mpr (fun k hk => hIioM k hk)
  · refine isCoarserThan_of_trace (by rw [hZ'dom]; exact Set.subset_univ _) ?_
    intro p hp
    obtain ⟨hp1, -⟩ := (memZ' p).1 hp
    rcases hp1 with ⟨hpX, hpT⟩ | hpM
    · refine ⟨{p}, Set.singleton_subset_iff.mpr hpX, ?_⟩
      rw [Set.sUnion_singleton]
      exact Set.inter_eq_left.mpr (Set.subset_sUnion_of_mem hpX)
    · refine ⟨T, fun t ht => ((memT t).1 ht).1, ?_⟩
      rw [hpM, hM, hXdom, Set.inter_univ]

/-- The meet of a finite partition `S` and an infinite partition `X` is an infinite partition of ω. -/
private lemma isPartitionMeet_mem_omegaInf {S X Z : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions)
    (hX : X ∈ omegaInfPartitions) (hmeet : IsPartitionMeet S X Z) : Z ∈ omegaInfPartitions := by
  have hS' : IsPartition S ∧ ∃ n : ℕ, partitionDom S = Iio n := hS
  obtain ⟨hSP, n, hSdom⟩ := hS'
  have hXdom : partitionDom X = univ := hX.1.2
  unfold IsPartitionMeet at hmeet
  obtain ⟨hZP, hZdom, hZS, hZX, hmax⟩ := hmeet
  have hZU : partitionDom Z = univ := by
    rw [hZdom, hSdom, hXdom, Set.union_univ]
  have hZinf : Z.Infinite := by
    by_contra hZfin
    rw [Set.not_infinite] at hZfin
    obtain ⟨Z', hZ'P, hZ'U, hZ'inf, hZ'S, hZ'X⟩ := exists_infinite_common_coarsening hSdom hX
    have hcoarse : IsCoarserThan Z' Z :=
      hmax Z' hZ'P (by rw [hZ'U, hSdom, hXdom, Set.union_univ]) hZ'S hZ'X
    unfold IsCoarserThan at hcoarse
    choose! R hRZ hR using hcoarse
    have hQD : partitionDom Z ⊆ partitionDom Z' := by simp [hZU, hZ'U]
    have hpart : ∀ p ∈ Z', p = ⋃₀ R p := by
      intro p hp
      have h1 := hR p hp
      rw [sUnion_inter_image_eq hQD (hRZ p hp), hZU, Set.inter_univ] at h1
      exact h1
    have hinj : Set.InjOn R Z' := fun p hp q hq hpq => by
      calc p = ⋃₀ R p := hpart p hp
        _ = ⋃₀ R q := by rw [hpq]
        _ = q := (hpart q hq).symm
    have himg : (R '' Z').Finite :=
      (hZfin.powerset).subset (by
        rintro _ ⟨p, hp, rfl⟩
        exact hRZ p hp)
    exact hZ'inf (Set.Finite.of_finite_image himg hinj)
  exact ⟨⟨hZP, hZU⟩, hZinf⟩

/-- Halbeisen 12.S.refinement_coarsening_criterion (corrected; see the module docstring). A family
`𝒞 ⊆ (ω)^ω` has both closure properties exactly when, for every finite partition `S`, every infinite
partition `Y` and every `X ∈ 𝒞`, a meet `S ⊓ X` that is coarser than `Y` forces `Y ∈ 𝒞`. -/
theorem closed_under_refinement_and_finite_coarsening_iff (C : Set (Set (Set ℕ)))
    (hC : C ⊆ omegaInfPartitions) :
    (IsClosedUnderRefinement C ∧ IsClosedUnderFiniteCoarsening C) ↔
      ∀ S ∈ omegaFinPartitions, ∀ Y ∈ omegaInfPartitions, ∀ X ∈ C, ∀ Z,
        IsPartitionMeet S X Z → IsCoarserThan Z Y → Y ∈ C := by
  unfold IsClosedUnderRefinement IsClosedUnderFiniteCoarsening
  constructor
  · rintro ⟨⟨-, hRef⟩, ⟨-, hCoarse⟩⟩ S hS Y hY X hX Z hmeet hZY
    exact hRef Z (hCoarse S hS X hX Z hmeet) Y hY hZY
  · intro H
    refine ⟨⟨hC, fun X hX Y hY hXY => ?_⟩, ⟨hC, fun S hS X hX Z hmeet => ?_⟩⟩
    · exact H ∅ empty_mem_omegaFinPartitions Y hY X hX X
        (isPartitionMeet_empty X (hC hX)) hXY
    · exact H S hS Z (isPartitionMeet_mem_omegaInf hS (hC hX) hmeet) X hX Z hmeet
        (isCoarserThan_self' Z)

end Halbeisen
