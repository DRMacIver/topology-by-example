/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnSequenceTopology

/-!
# Clopen neighbourhoods in the column sequence spaces

Finite height bounds keep isolated terms away from the compact portions.
Each band supported in one column misses almost every term of each sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences.Data

open Set Topology TopologicalSpace Space

variable {I : Type} {A : Data I} {n k : ℕ} {U V : Set (Cube n)}

/-- A set away from the compact columns is closed if its heights are
bounded in each column and the missing tips see only finitely many terms. -/
theorem closed_of_bounded_columns {F : Set A.Space}
    (hb : ∀ m x, base m x ∉ F)
    (hh : ∀ m, ∃ l, ∀ i, term i m ∈ F → A.height i m ≤ l)
    (ht : ∀ i, tip i ∉ F → ∃ l, ∀ m ≥ l, term i m ∉ F) : IsClosed F := by
  rw [← isOpen_compl_iff, isOpen_iff]
  constructor
  · intro m x _
    obtain ⟨l, hl⟩ := hh m
    refine ⟨univ, isOpen_univ, mem_univ x, l, ?_⟩
    rintro _ (⟨p, _, rfl⟩ | ⟨i, ⟨_, hi⟩, rfl⟩)
    · exact hb _ _
    exact fun h ↦ hi.not_ge (hl i h)
  intro i hi
  obtain ⟨l, hl⟩ := ht i hi
  refine ⟨l, ?_⟩
  rintro _ (rfl | ⟨m, hm, rfl⟩)
  · exact hi
  exact hl m hm

/-- Bands over disjoint sets are disjoint, independently of their heights. -/
theorem disjoint_band (A : Data I) (h : Disjoint U V) (k l : ℕ) :
    Disjoint (A.band n U k) (A.band n V l) := by
  apply disjoint_left.mpr
  rintro _ (⟨x, hx, rfl⟩ | ⟨i, ⟨hi, _⟩, rfl⟩) hp
  · exact disjoint_left.mp h hx (base_mem_band.mp hp)
  exact disjoint_left.mp h hi (term_mem_band.mp hp).1

/-- Distinct columns have disjoint bands. -/
theorem disjoint_band_of_ne (A : Data I) {m : ℕ} (h : m ≠ n)
    (U : Set (Cube m)) (V : Set (Cube n)) (k l : ℕ) :
    Disjoint (A.band m U k) (A.band n V l) := by
  apply disjoint_left.mpr
  rintro _ (⟨_, _, rfl⟩ | ⟨_, _, rfl⟩) hp
  · exact h (column_of_base_mem hp)
  exact h (column_of_term_mem hp)

variable (A)

/-- The band over a clopen subset of a compact column is clopen. -/
theorem isClopen_band (h : IsClopen U) (k : ℕ) : IsClopen (A.band n U k) := by
  refine ⟨?_, A.isOpen_band h.isOpen _⟩
  rw [← isOpen_compl_iff, isOpen_iff]
  constructor
  · intro m x hx
    by_cases e : m = n
    · subst m
      exact ⟨Uᶜ, h.compl.isOpen, mt base_mem_band.mpr hx, 0,
        disjoint_left.mp (A.disjoint_band disjoint_compl_left 0 k)⟩
    exact ⟨univ, isOpen_univ, mem_univ x, 0,
      disjoint_left.mp (A.disjoint_band_of_ne e univ U 0 k)⟩
  intro i _
  refine ⟨n + 1, ?_⟩
  rintro _ (rfl | ⟨m, hm, rfl⟩)
  · exact tip_notMem_band
  exact fun h ↦ (Nat.ne_of_gt hm) (column_of_term_mem h)

/-- Each tail of a private sequence is clopen. -/
theorem isClopen_tail (i : I) (k : ℕ) : IsClopen (A.tail i k) := by
  refine ⟨closed_of_bounded_columns (fun _ _ ↦ base_notMem_tail) ?_ ?_,
    A.isOpen_tail _ _⟩
  · intro m
    refine ⟨A.height i m, fun j h ↦ ?_⟩
    rw [(term_mem_tail.mp h).1]
  intro j h
  exact ⟨0, fun _ _ hm ↦ h (tip_mem_tail.mpr (term_mem_tail.mp hm).1)⟩

instance : T1Space A.Space where
  t1 p := by
    cases p with
    | base n x =>
      rw [← isOpen_compl_iff, isOpen_iff]
      refine ⟨?_, fun i _ ↦ ⟨0, fun p hp he ↦ ?_⟩⟩
      · intro m y hy
        by_cases e : m = n
        · subst m
          exact ⟨{x}ᶜ, isClosed_singleton.isOpen_compl, fun h ↦ hy
            (congrArg (base n) (mem_singleton_iff.mp h)), 0, fun p hp he ↦ by
              rw [mem_singleton_iff.mp he] at hp
              exact base_mem_band.mp hp rfl⟩
        exact ⟨univ, isOpen_univ, mem_univ y, 0, fun p hp he ↦ by
          rw [mem_singleton_iff.mp he] at hp
          exact e (column_of_base_mem hp).symm⟩
      · rw [mem_singleton_iff.mp he] at hp
        exact base_notMem_tail hp
    | tip i =>
      exact closed_of_bounded_columns (by simp) (fun _ ↦ ⟨0, by simp⟩)
        (fun _ _ ↦ ⟨0, by simp⟩)
    | term i n =>
      refine closed_of_bounded_columns (by simp) (fun m ↦ ⟨A.height i m, ?_⟩)
        (fun _ _ ↦ ⟨n + 1, ?_⟩)
      · rintro j h
        cases mem_singleton_iff.mp h
        exact le_rfl
      intro m hm h
      cases mem_singleton_iff.mp h
      exact (Nat.lt_irrefl _ hm).elim

instance : ZeroDimensionalSpace A.Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ↦ IsClopen.isOpen) ?_
  intro p V hp hv
  cases p with
  | base n x =>
    obtain ⟨U, hu, hx, k, hk⟩ := band_of_open hv hp
    have := clopen_cube n
    obtain ⟨W, ⟨hw, hw'⟩, hs⟩ := (nhds_basis_isClopen x).mem_iff.mp (hu.mem_nhds hx)
    exact ⟨A.band n W k, A.isClopen_band hw _, base_mem_band.mpr hw',
      (band_mono hs le_rfl).trans hk⟩
  | tip i =>
    obtain ⟨k, hk⟩ := tail_of_open hv hp
    exact ⟨_, A.isClopen_tail i k, tip_mem_tail.mpr rfl, hk⟩
  | term i n =>
    exact ⟨_, ⟨isClosed_singleton, A.isOpen_term i n⟩, rfl, singleton_subset_iff.mpr hp⟩

/-- All spaces of the construction are Hausdorff. -/
theorem t2 : T2Space A.Space := by infer_instance

end TopologyByExample.ColumnSequences.Data
