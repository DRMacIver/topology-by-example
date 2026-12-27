/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.IntegerArrays
import Mathlib.Tactic.Abel

/-!
# Integral chains on a full simplex

Use all ordered tuples as coordinates. The edge of a repeated
vertex is zero. Coning to a chosen vertex splits the boundary
map over its image.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.CellLike

namespace ChainData

open IntegerArray

variable {P : Type}

/-- Arrays on pairs. -/
abbrev Edges (P : Type) := P × P → ℤ

/-- Arrays on triples. -/
abbrev Triangles (P : Type) := P × P × P → ℤ

open Classical in
/-- An edge with the diagonal normalized to zero. -/
def edge (i j : P) : Edges P := if i = j then 0 else atom (i, j)

/-- The boundary of an ordered triangle. -/
def rim (i j k : P) : Edges P := edge j k - edge i k + edge i j

theorem edge_self (i : P) : edge i i = 0 := by simp [edge]

theorem rim_left (i j : P) : rim i i j = 0 := by simp [rim, edge_self]

theorem rim_right (i j : P) : rim i j j = 0 := by simp [rim, edge_self]

open Classical in
/-- Cone a single edge to a vertex. -/
def fan (o i j : P) : Triangles P := if i = j then 0 else atom (o, i, j)

variable [Fintype P]

/-- The boundary homomorphism in degree two. -/
def boundary : Triangles P →+ Edges P := extend fun t ↦ rim t.1 t.2.1 t.2.2

/-- Cone an edge chain to a vertex. -/
def cone (o : P) : Edges P →+ Triangles P := extend fun t ↦ fan o t.1 t.2

theorem boundary_atom (i j k : P) : boundary (atom (i, j, k)) = rim i j k :=
  extend_atom _ _

theorem cone_atom (o i j : P) : cone o (atom (i, j)) = fan o i j :=
  extend_atom _ _

theorem boundary_fan (o i j : P) : boundary (fan o i j) = rim o i j := by
  by_cases h : i = j
  · subst j
    simp [fan, rim_right]
  · simp [fan, h, boundary_atom]

theorem cone_edge (o i j : P) : cone o (edge i j) = fan o i j := by
  by_cases h : i = j
  · subst j
    simp [edge_self, fan]
  · simp [edge, h, cone_atom]

theorem boundary_cone_rim (o i j k : P) : boundary (cone o (rim i j k)) = rim i j k := by
  rw [rim, map_add, map_sub, cone_edge, cone_edge, cone_edge, map_add, map_sub,
    boundary_fan, boundary_fan, boundary_fan]
  unfold rim
  abel

theorem boundary_cone (o : P) (x : Triangles P) :
    boundary (cone o (boundary x)) = boundary x := by
  have h : boundary.comp ((cone o).comp boundary) = boundary := by
    apply IntegerArray.ext
    rintro ⟨i, j, k⟩
    rw [AddMonoidHom.comp_apply, AddMonoidHom.comp_apply, boundary_atom, boundary_cone_rim]
  exact DFunLike.congr_fun h x

end ChainData

end TopologyByExample.CellLike
