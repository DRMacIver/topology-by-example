/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestSize
public import TopologyByExample.Spaces.FiniteTestSquare

/-!
# The cardinality and a large closed discrete family

When the test and label sets are nonempty the one-entry records
have size at least that of either set. There are always infinitely
many rows, since the height is arbitrary.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Cardinal

variable (D : Data)

open Space

/-- The larger of the number of tests and labels, rounded up to infinity. -/
def width := max ℵ₀ (max #D.I #D.K)

/-- Isolated rows with a single label at height zero. -/
def singles : Set D.Space :=
  range fun p : D.I × D.K ↦ D.one p.1 p.2

theorem singles_closed : IsClosed D.singles := by
  refine D.bounded_closed 1 ?_
  rintro x ⟨p, rfl⟩
  exact le_rfl

theorem singles_discrete : IsDiscrete D.singles := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  rintro _ ⟨p, rfl⟩
  exact ⟨_, D.row_open _, inter_eq_left.mpr (singleton_subset_iff.mpr (mem_range_self p))⟩

theorem singles_open (x : D.Space) (h : x ∈ D.singles) : IsOpen ({x} : Set D.Space) := by
  obtain ⟨p, rfl⟩ := h
  exact D.row_open _

theorem infinite_size : ℵ₀ ≤ #D.Space := by
  let f (n : ℕ) := row (D := D) ⟨∅, fun i a b h ↦ (Finset.notMem_empty _ h).elim, n⟩
  rw [← mk_nat]
  exact mk_le_of_injective (f := f) fun _ _ he ↦ congrArg Row.height (row.inj he)

variable [Nonempty D.I] [Nonempty D.K]

theorem singles_size : max #D.I #D.K ≤ #D.singles := by
  rw [singles, mk_range_eq _ D.one_injective]
  obtain ⟨i⟩ := ‹Nonempty D.I›
  obtain ⟨a⟩ := ‹Nonempty D.K›
  exact max_le (mk_le_of_injective (f := fun j : D.I ↦ (j, a))
    fun _ _ he ↦ (Prod.mk.inj he).1) (mk_le_of_injective (f := fun b : D.K ↦ (i, b))
      fun _ _ he ↦ (Prod.mk.inj he).2)

theorem cardinality : #D.Space = D.width := by
  refine le_antisymm (D.size_upper (le_max_left _ _) ?_ ?_)
    (max_le D.infinite_size (D.singles_size.trans (mk_set_le _)))
  · exact (le_max_left _ _).trans (le_max_right _ _)
  exact (le_max_right _ _).trans (le_max_right _ _)

end TopologyByExample.FiniteTests.Data
