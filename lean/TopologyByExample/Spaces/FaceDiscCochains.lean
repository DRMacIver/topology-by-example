/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FaceDisc
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
public import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# Cochains for the attached disc

Use a spanning tree on the vertices and a dual tree on the triangles to
split the chain groups explicitly. The remaining edge detects the period
on the first of the two circuits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FaceDisc

/-- Edges in a chosen orientation, starting with the two boundary circuits. -/
abbrev E := Fin 42

/-- Indices of oriented triangles. -/
abbrev T := Fin 27

/-- The edges in order. After the boundary edges come two blocks of spokes
between the two rings, the inner ring, and the edges from the centre. -/
def edge (e : E) : V × V :=
  let i : Fin 9 := ⟨(e.val - 6) % 9, Nat.mod_lt _ (by decide)⟩
  match e.val with
  | 0 => (0, 1)
  | 1 => (1, 2)
  | 2 => (2, 0)
  | 3 => (0, 3)
  | 4 => (3, 4)
  | 5 => (4, 0)
  | _ => if e.val < 15 then (x i, w i)
    else if e.val < 24 then (x (i + 1), w i)
    else if e.val < 33 then (w i, w (i + 1))
    else (14, w i)

/-- The boundary walk uses the first circuit twice. -/
def outer (i : Fin 9) : E :=
  ⟨if i.val < 3 then i.val else i.val - 3, by split <;> omega⟩

/-- The two spokes, rim and central edge over sector i. -/
def radial (k : Fin 4) (i : Fin 9) : E := ⟨6 + 9 * k.val + i.val, by omega⟩

/-- The boundary of a triangle as a functional on edge values. -/
def boundary (t : T) (f : E → ℤ) : ℤ :=
  let i : Fin 9 := ⟨t.val % 9, Nat.mod_lt _ (by decide)⟩
  if t.val < 9 then f (outer i) + f (radial 1 i) - f (radial 0 i)
  else if t.val < 18 then f (radial 0 (i + 1)) - f (radial 2 i) - f (radial 1 i)
  else f (radial 3 i) + f (radial 2 i) - f (radial 3 (i + 1))

/-- Signed edge coordinate of the triangle boundary. -/
def coeff (e : E) (t : T) : ℤ := boundary t (fun j ↦ if e = j then 1 else 0)

/-- The adjustment of the spanning-tree paths to have zero period. -/
def potential (a : V) : ℤ :=
  if a = 4 then -2 else if a = 14 ∨ a = 11 ∨ a = 12 then 2
  else if 8 ≤ a.val ∧ a.val ≤ 10 then 1 else 0

/-- Coordinates of the path from vertex zero to the given vertex, adjusted
by whole turns of the first circuit to have period zero. -/
def p (e : E) (a : V) : ℤ :=
  match e.val with
  | 0 => potential a + if a = 1 ∨ a = 2 ∨ a = 6 ∨ a = 7 ∨ a = 9 ∨ a = 10 then 1 else 0
  | 1 => potential a + if a = 2 ∨ a = 7 ∨ a = 10 then 1 else 0
  | 2 => potential a
  | 3 => if a = 3 ∨ a = 12 ∨ a = 14 then 1 else 0
  | 5 => if a = 4 ∨ a = 13 then -1 else 0
  | 40 => if a = 14 then -1 else 0
  | _ => if 6 ≤ e.val ∧ e.val < 15 ∧ (e.val = a.val + 1 ∨ e = 13 ∧ a = 14) then 1 else 0

/-- The oriented edge cochain dual to one edge. -/
def coord (u v a b : V) : ℤ :=
  (if u = a ∧ v = b then 1 else 0) - (if u = b ∧ v = a then 1 else 0)

/-- Contribution of central edges along the path in the dual tree from
sector 7 to sector i. -/
def central (i : Fin 9) (a : V) : ℤ :=
  if 5 ≤ a.val ∧ a.val ≤ 13 ∧ a.val ≠ 12 ∧ (a.val + 6) % 9 ≤ (i.val + 2) % 9
    then 1 else 0

/-- Edge integrals along paths in the dual tree entering across the edge
from 3 to 4. Their coboundaries are the triangle coordinates. -/
def q (t : T) (a b : V) : ℤ :=
  let i : Fin 9 := ⟨t.val % 9, Nat.mod_lt _ (by decide)⟩
  coord 3 4 a b - coord 4 12 a b + coord 12 13 a b +
    ((if a = 14 then central i b else 0) - (if b = 14 then central i a else 0)) -
    (if t.val < 18 then coord (w i) (w (i + 1)) a b else 0) +
    (if t.val < 9 then coord (x (i + 1)) (w i) a b else 0)

/-- Coefficient at a vertex of the boundary of an edge. -/
def endpoint (a : V) (e : E) : ℤ :=
  (if a = (edge e).2 then 1 else 0) - (if a = (edge e).1 then 1 else 0)

/-- Circulation around the first boundary circuit. -/
def period (e : E) : ℤ := if e.val < 3 then 1 else 0

set_option maxHeartbeats 1200000 in
-- The kernel evaluates a finite array of integer cochain identities.
/-- The paths have boundary the vertex minus the root. -/
theorem paths : ∀ a b : V, (∑ e, endpoint a e * p e b) =
    (if a = b then 1 else 0) - (if a = 0 then 1 else 0) := by decide +kernel

private def dualRow (e : E) (g : T → ℤ) : ℤ :=
  let i : Fin 9 := ⟨(e.val - 6) % 9, Nat.mod_lt _ (by decide)⟩
  let j := i - 1
  if h : e.val < 3 then g ⟨e.val, by omega⟩ + g ⟨e.val + 3, by omega⟩
  else if h : e.val < 6 then g ⟨e.val + 3, by omega⟩
  else if e.val < 15 then g ⟨9 + j.val, by omega⟩ - g ⟨i.val, by omega⟩
  else if e.val < 24 then g ⟨i.val, by omega⟩ - g ⟨9 + i.val, by omega⟩
  else if e.val < 33 then g ⟨18 + i.val, by omega⟩ - g ⟨9 + i.val, by omega⟩
  else g ⟨18 + i.val, by omega⟩ - g ⟨18 + j.val, by omega⟩

private theorem sum_coeff (e : E) (g : T → ℤ) : ∑ t, coeff e t * g t = dualRow e g := by
  have h : ∀ e t, coeff e t = dualRow e (fun j ↦ if t = j then 1 else 0) := by decide +kernel
  simp only [h, dualRow]
  split_ifs <;> simp [sub_mul, add_mul, Finset.sum_add_distrib, Finset.sum_sub_distrib]

set_option maxHeartbeats 1200000 in
-- The kernel evaluates a finite array of integer cochain identities.
/-- Splitting an edge into two vertex paths, its period and triangle boundaries. -/
theorem expansion : ∀ e k : E,
    p e (edge k).2 - p e (edge k).1 + period e * φ (edge k).1 (edge k).2 +
        (∑ t, coeff e t * q t (edge k).1 (edge k).2) = if e = k then 1 else 0 := by
  simp only [sum_coeff]
  decide +kernel

set_option maxHeartbeats 1200000 in
-- The kernel evaluates a finite array of integer cochain identities.
/-- The triangle functionals give the coordinates of a triangle. -/
theorem triangles : ∀ t s : T,
    q t (tri s).1 (tri s).2.1 + q t (tri s).2.1 (tri s).2.2 + q t (tri s).2.2 (tri s).1 =
      if t = s then 1 else 0 := by decide +kernel

end TopologyByExample.FaceDisc
