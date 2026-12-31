/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Geometry
public import TopologyByExample.Spaces.SmallCover.CubeIso

/-!
# Dismantling the character supports

After omitting coordinates outside a support, successively delete a
vertex dominated by the indicated neighbour. Only one support has more
than one vertex left.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

open CubeManifold (reduce)

/-- The exceptional support of the common character. -/
def support : Finset V := {0, 2, 5, 7, 8, 10}

/-- The exceptional support after deleting vertex eight. -/
def reduced : Finset V := {0, 2, 5, 7, 10}

/-- The remaining character supports and dominated deletions. -/
def table : List (Finset V × List (V × V)) :=
  [(∅, []),
   ({0, 2, 3, 8, 9, 10, 11}, [(2, 3), (8, 9), (0, 10), (3, 10), (9, 10), (10, 11)]),
   ({1, 2, 4, 9}, [(1, 2), (2, 9), (4, 9)]),
   ({0, 1, 3, 4, 8, 10, 11}, [(1, 0), (0, 4), (3, 4), (8, 4), (4, 10), (10, 11)]),
   ({3, 5, 7, 9, 11}, [(5, 3), (7, 3), (9, 3), (3, 11)]),
   ({1, 2, 3, 4, 5, 7, 11}, [(1, 2), (2, 3), (3, 4), (5, 4), (7, 4), (4, 11)]),
   ({0, 1, 4, 5, 7, 8, 9, 10}, [(1, 0), (0, 4), (5, 4), (7, 4), (4, 9), (8, 9), (9, 10)]),
   ({4, 6, 8, 10, 11}, [(6, 4), (8, 4), (4, 10), (10, 11)]),
   ({0, 2, 3, 4, 6, 9}, [(0, 4), (2, 3), (3, 4), (6, 4), (4, 9)]),
   ({1, 2, 6, 8, 9, 10, 11}, [(1, 2), (6, 2), (8, 2), (2, 10), (9, 10), (10, 11)]),
   ({0, 1, 3, 6}, [(0, 1), (1, 6), (3, 6)]),
   ({3, 4, 5, 6, 7, 8, 9, 10}, [(3, 4), (5, 4), (6, 4), (7, 4), (4, 9), (8, 9), (9, 10)]),
   ({0, 2, 4, 5, 6, 7, 11}, [(0, 4), (7, 6), (2, 5), (4, 5), (6, 5), (5, 11)]),
   ({1, 2, 3, 5, 6, 7, 8, 10}, [(1, 2), (2, 3), (5, 3), (6, 3), (7, 3), (8, 3), (3, 10)]),
   ({0, 1, 5, 6, 7, 9, 11}, [(0, 1), (5, 1), (6, 1), (7, 1), (9, 1), (1, 11)])]

/-- All the deletions in order. -/
def order (s : Finset V) (l : List (V × V)) : List (V × Option V) :=
  ((List.finRange 12).filter (fun i ↦ i ∉ s)).map (fun i ↦ (i, none)) ++
    l.map (fun (i, j) ↦ (i, some j))

/-- Remaining vertices. -/
def rest (s : Finset V) (l : List (V × V)) : Finset V := s \ (l.map Prod.fst).toFinset

theorem support_reduce : reduce graph support reduced (order support [(8, 7)]) Finset.univ = true :=
  by decide +kernel

theorem table_reduce : ∀ p ∈ table, (rest p.1 p.2).card ≤ 1 ∧
    reduce graph p.1 (rest p.1 p.2) (order p.1 p.2) Finset.univ = true := by
  decide +kernel

end TopologyByExample.PolygonCover
