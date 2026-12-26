/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnSequenceSeparation
public import Mathlib.Topology.DiscreteSubset

/-!
# Compact columns, discrete parts and the tips

Closed discrete sets meet each compact column in a finite set.
Conversely, any selection of finitely many points from each compact
column forms a closed discrete set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences.Data

open Set Topology TopologicalSpace Space

variable {I : Type} (A : Data I)

/-- The inclusion of each compact column is continuous. -/
theorem continuous_base (n : ℕ) : Continuous (base n : Cube n → A.Space) := by
  rw [continuous_def]
  intro V hv
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, hx, _, hk⟩ := band_of_open hv hx
  exact Filter.mem_of_superset (hu.mem_nhds hx) fun _ hy ↦ hk (base_mem_band.mpr hy)

/-- The inclusion is a closed embedding by compactness. -/
theorem isClosedEmbedding_base (n : ℕ) : IsClosedEmbedding (base n : Cube n → A.Space) :=
  (A.continuous_base n).isClosedEmbedding (by intro x y h; cases h; rfl)

/-- Points chosen from the compact columns. -/
def portions (D : ∀ n, Set (Cube n)) : Set A.Space := ⋃ n, base n '' D n

/-- All points of the compact columns. -/
def bottom : Set A.Space := A.portions fun _ ↦ univ

/-- All tips. -/
def tips : Set A.Space := range tip

variable {A} {D : ∀ n, Set (Cube n)} {n : ℕ} {x : Cube n} {i : I}

@[simp] theorem base_mem_portions : base n x ∈ A.portions D ↔ x ∈ D n := by
  constructor
  · intro hx
    obtain ⟨m, y, hy, e⟩ := mem_iUnion.mp hx
    cases e
    exact hy
  exact fun h ↦ mem_iUnion.mpr ⟨n, x, h, rfl⟩

@[simp] theorem base_mem_bottom : base n x ∈ A.bottom := base_mem_portions.mpr (mem_univ _)

@[simp] theorem tip_notMem_portions : tip i ∉ A.portions D := by simp [portions]

@[simp] theorem term_notMem_portions : term i n ∉ A.portions D := by simp [portions]

@[simp] theorem tip_notMem_bottom : tip i ∉ A.bottom := tip_notMem_portions

@[simp] theorem term_notMem_bottom : term i n ∉ A.bottom := term_notMem_portions

@[simp] theorem tip_mem_tips : tip i ∈ A.tips := mem_range_self _

@[simp] theorem base_notMem_tips : base n x ∉ A.tips := by simp [tips]

@[simp] theorem term_notMem_tips : term i n ∉ A.tips := by simp [tips]

variable (A)

/-- Each compact column meets a closed discrete set only finitely. -/
theorem finite_section {E : Set A.Space} (hc : IsClosed E) (hd : IsDiscrete E) (n : ℕ) :
    (base n ⁻¹' E).Finite :=
  (hc.preimage (A.continuous_base n)).isCompact.finite
    (hd.preimage (A.continuous_base n).continuousOn (A.isClosedEmbedding_base n).injective)

/-- Closed portions of the compact columns have closed union. -/
theorem isClosed_portions (h : ∀ n, IsClosed (D n)) : IsClosed (A.portions D) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  constructor
  · intro m y hy
    refine ⟨(D m)ᶜ, (h m).isOpen_compl, mt base_mem_portions.mpr hy, 0, ?_⟩
    rintro _ (⟨x, hx, rfl⟩ | ⟨_, _, rfl⟩)
    · exact mt base_mem_portions.mp hx
    exact term_notMem_portions
  intro j _
  refine ⟨0, ?_⟩
  rintro _ (rfl | ⟨_, _, rfl⟩)
  · exact tip_notMem_portions
  exact term_notMem_portions

/-- The compact columns together form a countable closed set. -/
theorem bottom_profile : IsClosed A.bottom ∧ A.bottom.Countable :=
  ⟨A.isClosed_portions (fun _ ↦ isClosed_univ),
    countable_iUnion fun _ ↦ (to_countable _).image _⟩

/-- Finite portions, even of unbounded finite sizes, form a discrete space. -/
theorem isDiscrete_portions (h : ∀ n, (D n).Finite) : IsDiscrete (A.portions D) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro p hp
  obtain ⟨m, y, hy, rfl⟩ := mem_iUnion.mp hp
  let U := (D m \ {y})ᶜ
  refine ⟨A.band m U 0, A.isOpen_band (h m).sdiff.isClosed.isOpen_compl _, ?_⟩
  apply Subset.antisymm
  · rintro _ ⟨(⟨x, hx, rfl⟩ | ⟨_, _, rfl⟩), ht⟩
    · exact congrArg (base m) (by_contra fun he ↦ hx ⟨base_mem_portions.mp ht, he⟩)
    exact (term_notMem_portions ht).elim
  exact singleton_subset_iff.mpr ⟨base_mem_band.mpr fun hs ↦ hs.2 rfl, hp⟩

/-- The tips form a closed discrete set. -/
theorem tips_profile : IsClosed A.tips ∧ IsDiscrete A.tips := by
  refine ⟨closed_of_bounded_columns (fun _ _ ↦ base_notMem_tips)
    (fun _ ↦ ⟨0, fun _ h ↦ (term_notMem_tips h).elim⟩)
    (fun _ h ↦ (h tip_mem_tips).elim), ?_⟩
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨i, rfl⟩
  refine ⟨_, A.isOpen_tail i 0, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨tip_mem_tail.mpr rfl, tip_mem_tips⟩)⟩
  rintro _ ⟨h, j, rfl⟩
  exact congrArg tip (tip_mem_tail.mp h)

theorem disjoint_tips (D : ∀ n, Set (Cube n)) : Disjoint (A.portions D) A.tips := by
  apply disjoint_left.mpr
  rintro _ h ⟨_, rfl⟩
  exact tip_notMem_portions h

end TopologyByExample.ColumnSequences.Data
