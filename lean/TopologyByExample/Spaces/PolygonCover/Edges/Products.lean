/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Arithmetic.Eliminate
public import TopologyByExample.Spaces.PolygonCover.Edges.Tables

/-!
# Products of characters from a twisted integral lift

The corner table turns each reversal into a diagonal equation and
each square into one off-diagonal equation. The resulting constraints
hold after composition with any group endomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover.Edges

variable {H : Type*} [Group H] (E : Edges H) {s : H → F} (t : Crossed s)
  (hs : Character s)

private theorem at_pivot {i j : V} (hi : graph i j) (hj : j ∈ pivots) :
    E.diff t i (label j) = 0 := by
  have h := E.period_diff t hi hj 0
  rw [zero_add, E.diff_zero] at h
  exact h

include hs

theorem linear : LinearDifferences (E.row t.parity) (E.row (s + t.parity))
    (E.left t) (E.right t) := by
  let x := E.row t.parity
  let y := E.row (s + t.parity)
  let F (i j : Fin 8) := formula i (E.left t i) (E.right t i) (direction j)
  have diag (i : Fin 8) : square x y i = F i i := by
    have h := E.diff_reverse t hs (direction i) 0
    rw [E.diff_zero, zero_add, zero_add, E.table t hs] at h
    exact h.symm
  have prod (i j : Fin 8) (hij : graph (direction i) (direction j)) :
      cross x y i j = F i j + F j i := by
    have h := E.diff_swap t hs hij 0
    simp only [E.diff_zero, zero_add, E.table t hs] at h
    exact h.symm
  refine ⟨E.at_pivot t (i := 2) (j := 1) (by decide) (by decide),
    E.at_pivot t (i := 4) (j := 0) (by decide) (by decide),
    E.at_pivot t (i := 7) (j := 6) (by decide) (by decide),
    E.at_pivot t (i := 11) (j := 5) (by decide) (by decide),
    diag 0, diag 1, diag 2, diag 3, diag 4, diag 5, diag 6, diag 7,
    prod 0 1 (by decide), prod 1 2 (by decide), prod 3 4 (by decide), prod 4 5 (by decide),
    prod 5 6 (by decide), prod 6 7 (by decide),
    prod 0 3 (by decide), (prod 0 4 (by decide)).trans (add_zero _),
    (prod 0 5 (by decide)).trans (add_zero _), (prod 0 6 (by decide)).trans (add_zero _),
    (prod 0 7 (by decide)).trans (add_zero _), (prod 1 3 (by decide)).trans (zero_add _),
    prod 1 4 (by decide), prod 1 5 (by decide), prod 1 6 (by decide), prod 1 7 (by decide),
    (prod 2 3 (by decide)).trans (zero_add _), prod 2 4 (by decide), prod 2 5 (by decide),
    prod 2 6 (by decide), prod 2 7 (by decide)⟩

theorem relations : Relations (E.row t.parity) (E.row (s + t.parity)) :=
  (E.linear t hs).eliminate.1

end TopologyByExample.PolygonCover.Edges
