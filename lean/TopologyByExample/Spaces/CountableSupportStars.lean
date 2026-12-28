/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.StarCovering
public import TopologyByExample.Theorems.DenseSets
public import Mathlib.Analysis.Real.Cardinality

/-!
# Countable support stars

Each countable subset of the isolated points fits in a compact least neighbourhood
of a support point. A further point has the cocountable filter on the isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableSupportStars

/-- The countable real sets indexing the support points. -/
abbrev Label := {s : Set ℝ // s.Countable}

/-- Isolated real points, support points and one point with cocountable trace. -/
inductive Space
  | dot : ℝ → Space
  | tip : Label → Space
  | apex : Space

open Space

instance : Nontrivial Space := ⟨apex, dot 0, by simp⟩

instance : TopologicalSpace Space where
  IsOpen U :=
    (∀ i, tip i ∈ U → dot 0 ∈ U ∧ ∀ t ∈ i.val, dot t ∈ U) ∧
    (apex ∈ U → {t | dot t ∉ U}.Countable)
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨fun i hi ↦ ⟨⟨(hu.1 i hi.1).1, (hv.1 i hi.2).1⟩, fun t ht ↦
      ⟨(hu.1 i hi.1).2 t ht, (hv.1 i hi.2).2 t ht⟩⟩, fun hq ↦ ?_⟩
    refine ((hu.2 hq.1).union (hv.2 hq.2)).mono fun t ht ↦ ?_
    by_cases h : dot t ∈ U
    · exact Or.inr fun hv' ↦ ht ⟨h, hv'⟩
    exact Or.inl h
  isOpen_sUnion 𝒰 h := by
    constructor
    · intro i hi
      obtain ⟨U, hu, hi⟩ := mem_sUnion.mp hi
      obtain ⟨hz, hd⟩ := (h U hu).1 i hi
      exact ⟨mem_sUnion.mpr ⟨U, hu, hz⟩, fun t ht ↦ mem_sUnion.mpr ⟨U, hu, hd t ht⟩⟩
    · intro hq
      obtain ⟨U, hu, hq⟩ := mem_sUnion.mp hq
      apply ((h U hu).2 hq).mono
      intro _ ht hd
      exact ht (mem_sUnion.mpr ⟨U, hu, hd⟩)

/-- The real points are isolated. -/
theorem open_dot (t : ℝ) : IsOpen ({dot t} : Set Space) :=
  ⟨by simp, by simp⟩

private theorem exists_dot {U : Set Space} (hu : IsOpen U) (hn : U.Nonempty) :
    ∃ t, dot t ∈ U := by
  obtain ⟨x, hx⟩ := hn
  cases x with
  | dot t => exact ⟨t, hx⟩
  | tip i => exact ⟨0, (hu.1 i hx).1⟩
  | apex =>
    by_contra! h
    exact not_countable_univ (α := ℝ) ((hu.2 hx).mono fun t _ ↦ h t)

/-- No neighbourhood of a support point omits the point at zero. -/
theorem not_t1 : ¬ T1Space Space := by
  intro h
  let i : Label := ⟨∅, countable_empty⟩
  have ho : IsOpen ({dot 0}ᶜ : Set Space) := isClosed_singleton.isOpen_compl
  exact (ho.1 i (by simp)).1 (mem_singleton _)

/-- Every dense set contains the isolated real points and is open. -/
theorem submaximal : SubmaximalSpace Space := by
  intro A ha
  have hd (t : ℝ) := ha.mem_of_isOpen_singleton (open_dot t)
  refine ⟨fun i _ ↦ ⟨hd 0, fun t _ ↦ hd t⟩, fun _ ↦ ?_⟩
  simp [hd]

private theorem compact_support (i : Label) :
    IsCompact (insert (tip i) (insert (dot 0) (dot '' i.val))) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U ho hu ↦ ?_
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hu (mem_insert _ _))
  obtain ⟨hz, hd⟩ := (ho n).1 _ hn
  refine ⟨{n}, fun x hx ↦ mem_iUnion₂.mpr ⟨n, Finset.mem_singleton_self _, ?_⟩⟩
  rcases hx with rfl | rfl | ⟨t, ht, rfl⟩
  · exact hn
  · exact hz
  · exact hd t ht

/-- A single compact support meets every member of a sequence of nonempty opens. -/
theorem compactBounded : CompactBoundedSpace Space := by
  intro U ho hn
  choose t ht using fun n ↦ exists_dot (ho n) (hn n)
  let i : Label := ⟨range t, countable_range t⟩
  exact ⟨_, compact_support i, fun n ↦ ⟨dot (t n), ht n,
    Or.inr (Or.inr ⟨t n, mem_range_self n, rfl⟩)⟩⟩

/-- The apex and the real point at zero have full star in every open cover. -/
theorem stronglyStarCompact : StarCover.StronglyStarCompact Space := by
  intro 𝒰 ho hu
  obtain ⟨V, hv, hq⟩ := StarCover.covered hu apex
  let i : Label := ⟨{t | dot t ∉ V}, (ho V hv).2 hq⟩
  refine ⟨{apex, dot 0}, (finite_singleton _).insert _, eq_univ_of_forall ?_⟩
  have star (j : Label) : ∃ W ∈ 𝒰, tip j ∈ W ∧ dot 0 ∈ W := by
    obtain ⟨W, hw, hj⟩ := StarCover.covered hu (tip j)
    exact ⟨W, hw, hj, ((ho W hw).1 j hj).1⟩
  rintro (t | j | _)
  · by_cases ht : dot t ∈ V
    · exact StarCover.mem_star.mpr ⟨V, hv, ht, apex, by simp, hq⟩
    obtain ⟨W, hw, hi, hz⟩ := star i
    exact StarCover.mem_star.mpr ⟨W, hw, ((ho W hw).1 i hi).2 t ht, dot 0, by simp, hz⟩
  · obtain ⟨W, hw, hj, hz⟩ := star j
    exact StarCover.mem_star.mpr ⟨W, hw, hj, dot 0, by simp, hz⟩
  · exact StarCover.mem_star.mpr ⟨V, hv, hq, apex, by simp, hq⟩

end TopologyByExample.CountableSupportStars
