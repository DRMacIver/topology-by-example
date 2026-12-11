/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FullUpperBoundFinal

/-!
# Inference from the finite-space row bound

An actual finite-space row that agrees with a list of known values appears among the allowed
rows agreeing with that list. In particular, any coordinate shared by all of those allowed
rows has the same value on the actual row. This is the soundness of the reducer's
`upper-bound` step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.FullUpperBound

/-- Test whether a row agrees with every recorded coordinate. -/
def agreesWith (known : List (Slices.Sparse.Literal 32)) (r : Slices.Row 32) : Bool :=
  known.all fun l ↦ r l.1 == l.2

/-- Indices of the allowed rows consistent with the recorded coordinates. -/
def compatibleRows (known : List (Slices.Sparse.Literal 32)) : List (Fin 2260) :=
  (List.finRange 2260).filter (fun j ↦ agreesWith known (allowedRows j))

/-- Filtering by established values retains an index for the actual realised row. -/
theorem exists_mem_compatibleRows {known : List (Slices.Sparse.Literal 32)} {r : Slices.Row 32}
    (hr : r ∈ realisedRows) (hknown : agreesWith known r = true) :
    ∃ j ∈ compatibleRows known, r = allowedRows j := by
  obtain ⟨j, hj⟩ := exists_eq_allowedRows r (satisfies_fullClauses hr)
  subst r
  refine ⟨j, List.mem_filter.mpr ⟨?_, hknown⟩, rfl⟩
  simp

/-- The allowed-row table certifies a value common to all compatible rows. -/
theorem coordinate_eq_of_all_compatibleRows {known : List (Slices.Sparse.Literal 32)}
    {r : Slices.Row 32} (hr : r ∈ realisedRows) (hknown : agreesWith known r = true)
    (i : Fin 32) (value : Bool)
    (hall : (compatibleRows known).all (fun j ↦ allowedRows j i == value) = true) :
    r i = value := by
  obtain ⟨j, hj, rfl⟩ := exists_mem_compatibleRows hr hknown
  exact beq_iff_eq.mp (List.all_eq_true.mp hall j hj)

/-- A realised row always has a compatible allowed row when the supplied values are correct. -/
theorem compatibleRows_ne_nil {known : List (Slices.Sparse.Literal 32)} {r : Slices.Row 32}
    (hr : r ∈ realisedRows) (hknown : agreesWith known r = true) :
    compatibleRows known ≠ [] := by
  obtain ⟨j, hj, _⟩ := exists_mem_compatibleRows hr hknown
  exact fun he ↦ List.not_mem_nil (he ▸ hj)

assert_standard_axioms coordinate_eq_of_all_compatibleRows

end TopologyByExample.FinitePoset.FullUpperBound
