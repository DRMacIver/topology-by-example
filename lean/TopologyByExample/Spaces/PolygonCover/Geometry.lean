/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Encoding
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Insert

/-!
# The coloured join of two polygons

The first five vertices run round the pentagon and the last seven
round the heptagon. Four distinguished vertices form a maximal clique
whose labels give the coordinate frame.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

/-- Vertex set of the two polygons. -/
abbrev V := Fin 12

/-- The sixteen corner labels after quotienting by the sign group. -/
abbrev Corner := Fin 4 → F

/-- The graph is specified by its nineteen unordered nonedges. -/
def missing : List (V × V) :=
  [(0, 2), (0, 3), (1, 3), (1, 4), (2, 4),
   (5, 7), (5, 8), (5, 9), (5, 10), (6, 8), (6, 9), (6, 10), (6, 11),
   (7, 9), (7, 10), (7, 11), (8, 10), (8, 11), (9, 11)]

/-- The join of the cycles of lengths five and seven. -/
def graph (i j : V) : Prop := i ≠ j ∧ (i, j) ∉ missing ∧ (j, i) ∉ missing

instance : DecidableRel graph := fun i j ↦
  inferInstanceAs (Decidable (i ≠ j ∧ (i, j) ∉ missing ∧ (j, i) ∉ missing))

theorem graph_symm {i j : V} (h : graph i j) : graph j i := ⟨h.1.symm, h.2.2, h.2.1⟩

/-- Four pivot vertices, spanning a simplex in the join. -/
def pivots : Finset V := {0, 1, 5, 6}

/-- Indexing of the remaining vertices. -/
def direction : Fin 8 → V := ![2, 3, 4, 7, 8, 9, 10, 11]

/-- The first coordinate of the pentagon part of a label. -/
def a : Corner := ![1, 0, 0, 0]

/-- The second coordinate of the pentagon part. -/
def b : Corner := ![0, 1, 0, 0]

/-- The first coordinate of the heptagon part. -/
def c : Corner := ![0, 0, 1, 0]

/-- The second coordinate of the heptagon part. -/
def d : Corner := ![0, 0, 0, 1]

/-- The twelve vertex colours. -/
def label : V → Corner :=
  ![a, b, a + b, a + c, b + d, c, d, c, a + d, a + b + c, a + d, a + c + d]

theorem pair_same (x : Corner) : x + x = 0 := funext fun _ ↦ add_same _

theorem pair_cancel (x y : Corner) : x + y + y = x := by rw [add_assoc, pair_same, add_zero]

end TopologyByExample.PolygonCover
