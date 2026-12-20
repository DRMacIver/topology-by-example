/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerAlt
public import Mathlib.Data.Sigma.Basic

/-!
# Ordinal sums of families of sets

Over any linear order, allow all initial cuts, with at most one partial fibre.
For families containing both extreme sets this construction reflects inclusion
and commutes with nonempty unions of systems of families.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
Generalized by Codex (GPT-6, OpenAI's AI model) under the direction of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Miller

variable {ι : Type*} {X : ι → Type*}

/-- Take the slice of a subset of a dependent sum. -/
def slice (i : ι) (A : Set (Σ j, X j)) : Set (X i) := Sigma.mk i ⁻¹' A

variable [LinearOrder ι]

/-- Insert a slice, filling all earlier components. -/
def pad (i : ι) (D : Set (X i)) : Set (Σ j, X j) :=
  {p | p.1 < i} ∪ Sigma.mk i '' D

/-- Each component below a nonempty one must be full. -/
def Layered (A : Set (Σ j, X j)) : Prop :=
  ∀ ⦃i j : ι⦄, i < j → ∀ ⦃x : X j⦄, ⟨j, x⟩ ∈ A → ∀ y : X i, ⟨i, y⟩ ∈ A

/-- The ordinal sum, including cuts without boundary points in the index order. -/
def ordinalSum (R : ∀ i, Set (Set (X i))) : Set (Set (Σ j, X j)) :=
  {A | Layered A ∧ ∀ i, slice i A ∈ R i}

variable {R S : ∀ i, Set (Set (X i))} {A B : Set (Σ j, X j)}

/-- A slice recovers the inserted set. -/
theorem slice_pad (i : ι) (D : Set (X i)) : slice i (pad i D) = D := by
  ext x
  simp [slice, pad]

private theorem pad_le {i j : ι} {D : Set (X i)} {x : X j}
    (h : (⟨j, x⟩ : Σ j, X j) ∈ pad i D) : j ≤ i := by
  rcases h with h | ⟨y, -, he⟩
  · exact le_of_lt h
  · exact (congrArg Sigma.fst he).symm.le

/-- Padding a slice is allowed whenever the other components contain both extremes. -/
theorem pad_mem (h : ∀ i, ContainsEnds (R i)) (i : ι) {D : Set (X i)} (hd : D ∈ R i) :
    pad i D ∈ ordinalSum R := by
  refine ⟨fun _ _ hj _ hx _ ↦ Or.inl (hj.trans_le (pad_le hx)), ?_⟩
  intro j
  rcases lt_trichotomy j i with hj | rfl | hj
  · have he : slice j (pad i D) = univ := eq_univ_of_forall fun _ ↦ Or.inl hj
    rw [he]
    exact (h j).univ
  · rwa [slice_pad]
  · have he : slice j (pad i D) = ∅ :=
      eq_empty_of_forall_notMem fun _ ht ↦ hj.not_ge (pad_le ht)
    rw [he]
    exact (h j).empty

/-- A partial component determines the entire set. -/
theorem Layered.eq_pad (h : Layered A) (i : ι) {x y : X i}
    (hx : (⟨i, x⟩ : Σ j, X j) ∈ A) (hy : (⟨i, y⟩ : Σ j, X j) ∉ A) :
    A = pad i (slice i A) := by
  ext ⟨j, z⟩
  constructor
  · intro hz
    rcases lt_trichotomy j i with hj | rfl | hj
    · exact Or.inl hj
    · exact Or.inr ⟨z, hz, rfl⟩
    · exact (hy (h hj hz y)).elim
  · rintro (hj | ⟨w, hw, he⟩)
    · exact h hj hx z
    · rw [← he]
      exact hw

/-- For a sum it suffices to handle old cuts and padded slices. -/
theorem ordinalSum_subset_of_pad (h : ∀ i, ContainsEnds (R i))
    {T : Set (Set (Σ j, X j))} (hR : ordinalSum R ⊆ T)
    (hp : ∀ i, ∀ D ∈ S i, pad i D ∈ T) : ordinalSum S ⊆ T := by
  intro A ha
  by_cases part : ∃ (i : ι) (x y : X i), (⟨i, x⟩ : Σ j, X j) ∈ A ∧ (⟨i, y⟩ : Σ j, X j) ∉ A
  · obtain ⟨i, x, y, hx, hy⟩ := part
    exact (ha.1.eq_pad i hx hy).symm ▸ hp i _ (ha.2 i)
  apply hR
  refine ⟨ha.1, ?_⟩
  intro i
  rcases (slice i A).eq_empty_or_nonempty with he | ⟨x, hx⟩
  · rw [he]
    exact (h i).empty
  · have he : slice i A = univ :=
      eq_univ_of_forall fun y ↦ by_contra fun hy ↦ part ⟨i, x, y, hx, hy⟩
    rw [he]
    exact (h i).univ

/-- Inclusion can be read off componentwise. -/
theorem ordinalSum_subset_iff (h : ∀ i, ContainsEnds (R i)) :
    ordinalSum R ⊆ ordinalSum S ↔ ∀ i, R i ⊆ S i := by
  constructor
  · intro hs i D hd
    simpa only [slice_pad] using (hs (pad_mem h i hd)).2 i
  · exact fun hs _ ha ↦ ⟨ha.1, fun i ↦ hs i (ha.2 i)⟩

/-- The ordinal sum reflects equality of systems containing the extreme sets. -/
theorem ordinalSum_eq_iff (h : ∀ i, ContainsEnds (R i)) (g : ∀ i, ContainsEnds (S i)) :
    ordinalSum R = ordinalSum S ↔ ∀ i, R i = S i := by
  constructor
  · intro e i
    exact Subset.antisymm ((ordinalSum_subset_iff h).mp e.le i)
      ((ordinalSum_subset_iff g).mp e.ge i)
  · exact fun he ↦ congrArg ordinalSum (funext he)

/-- Even without directedness, taking a nonempty union of systems commutes with the sum. -/
theorem ordinalSum_iUnion {J : Type*} [Nonempty J] (F : J → ∀ i, Set (Set (X i)))
    (h : ∀ k i, ContainsEnds (F k i)) :
    ordinalSum (fun i ↦ ⋃ k, F k i) = ⋃ k, ordinalSum (F k) := by
  obtain ⟨j⟩ := ‹Nonempty J›
  apply Subset.antisymm
  · apply ordinalSum_subset_of_pad (h j) (subset_iUnion (fun k ↦ ordinalSum (F k)) j)
    intro i D hd
    obtain ⟨k, hk⟩ := mem_iUnion.mp hd
    exact mem_iUnion.mpr ⟨k, pad_mem (h k) i hk⟩
  · apply iUnion_subset
    intro k
    exact (ordinalSum_subset_iff (h k)).mpr fun i ↦ subset_iUnion (fun j ↦ F j i) k

/-- Binary unions in each component give binary unions in the sum. -/
theorem ordinalSum_union (h : ∀ i, ∀ D ∈ R i, ∀ E ∈ R i, D ∪ E ∈ R i)
    (ha : A ∈ ordinalSum R) (hb : B ∈ ordinalSum R) : A ∪ B ∈ ordinalSum R := by
  refine ⟨?_, fun i ↦ h i _ (ha.2 i) _ (hb.2 i)⟩
  intro i j hij x hx y
  exact hx.imp (fun hh ↦ ha.1 hij hh y) (fun hh ↦ hb.1 hij hh y)

/-- Binary intersections in each component give binary intersections in the sum. -/
theorem ordinalSum_inter (h : ∀ i, ∀ D ∈ R i, ∀ E ∈ R i, D ∩ E ∈ R i)
    (ha : A ∈ ordinalSum R) (hb : B ∈ ordinalSum R) : A ∩ B ∈ ordinalSum R := by
  refine ⟨?_, fun i ↦ h i _ (ha.2 i) _ (hb.2 i)⟩
  intro i j hij x hx y
  exact ⟨ha.1 hij hx.1 y, hb.1 hij hx.2 y⟩

/-- The empty and full cuts belong to the sum. -/
theorem ordinalSum_containsEnds (h : ∀ i, ContainsEnds (R i)) :
    ContainsEnds (ordinalSum R) :=
  ⟨⟨fun _ _ _ _ hx ↦ hx.elim, fun i ↦ (h i).empty⟩,
    ⟨fun _ _ _ _ _ _ ↦ trivial, fun i ↦ (h i).univ⟩⟩

end TopologyByExample.Miller
