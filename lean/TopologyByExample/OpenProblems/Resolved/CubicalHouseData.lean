/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Int.Notation
public import Mathlib.Data.List.Range
public import Mathlib.Algebra.Group.Int.Defs
public import Mathlib.Algebra.Group.Prod

/-!
# A collapsed box without free edges: the finite data

The box `[0, 4] × [0, 3] × [0, 2]` is cut into 24 unit cubes. The list `steps` removes them one
after the other, each together with one of its open faces, and leaves a two-dimensional complex in
which no edge lies on exactly one square. A point of the box is described by a *code*, a triple of
integers which records the relative position of its coordinates to the integers: twice the
coordinate if this is an integer, and otherwise the odd number between the doubles of the two
neighbouring integers. The complex is a union of code classes (`mem`). For each class in the complex
`cfg` gives a closed walk of six directions into the complex and a linear functional on each of the
eight octants with values in the plane; `check_all` says that these are compatible.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.CubicalHouse

/-- Triples of integers. -/
abbrev Z3 := ℤ × ℤ × ℤ

/-- The collapses: the lower corner of a cube, the direction of the normal to the removed face, and
whether this face is the upper one. -/
def steps : List (Z3 × ℕ × Bool) :=
  [
   ((1, 1, 1), 2, true), ((1, 1, 0), 2, true), ((2, 1, 0), 2, false), ((1, 2, 0), 1, false),
   ((2, 2, 0), 0, false), ((0, 1, 0), 0, true), ((2, 1, 1), 2, false), ((0, 0, 0), 1, true),
   ((3, 2, 0), 0, false), ((2, 2, 1), 1, false), ((3, 1, 0), 1, true), ((3, 2, 1), 2, false),
   ((3, 0, 0), 1, true), ((0, 0, 1), 2, false), ((2, 0, 0), 0, true), ((1, 0, 1), 0, false),
   ((2, 0, 1), 0, false), ((3, 0, 1), 0, false), ((1, 0, 0), 0, true), ((1, 2, 1), 0, true),
   ((3, 1, 1), 1, false), ((0, 2, 1), 0, true), ((0, 2, 0), 2, true), ((0, 1, 1), 1, true)]

/-- The doubled lower corner of the open box removed in a step. -/
def low (s : Z3 × ℕ × Bool) : Z3 :=
  let d (i : ℕ) : ℤ := if s.2.1 = i then (if s.2.2 then 0 else 2) else 0
  (2 * s.1.1 - d 0, 2 * s.1.2.1 - d 1, 2 * s.1.2.2 - d 2)

/-- The doubled upper corner of the open box removed in a step. -/
def upp (s : Z3 × ℕ × Bool) : Z3 :=
  let d (i : ℕ) : ℤ := if s.2.1 = i then (if s.2.2 then 4 else 2) else 2
  (2 * s.1.1 + d 0, 2 * s.1.2.1 + d 1, 2 * s.1.2.2 + d 2)

/-- The code lies strictly between two corners. -/
def between (l u h : Z3) : Bool :=
  decide (l.1 < h.1) && decide (h.1 < u.1) && (decide (l.2.1 < h.2.1) && decide (h.2.1 < u.2.1) &&
    (decide (l.2.2 < h.2.2) && decide (h.2.2 < u.2.2)))

/-- The code belongs to the box. -/
def inBox (h : Z3) : Bool :=
  decide (0 ≤ h.1) && decide (h.1 ≤ 8) && (decide (0 ≤ h.2.1) && decide (h.2.1 ≤ 6) &&
    (decide (0 ≤ h.2.2) && decide (h.2.2 ≤ 4)))

/-- The code belongs to what is left of the box after a list of steps. -/
def memAfter (l : List (Z3 × ℕ × Bool)) (h : Z3) : Bool :=
  inBox h && l.all fun s ↦ !between (low s) (upp s) h

/-- The code belongs to the complex. -/
def mem (h : Z3) : Bool := memAfter steps h

/-- The table of the codes which belong to the complex, as the binary digits of a number. -/
def table : ℕ :=
  0x3fe7fcff9f73fe7fcff8000007 * 2 ^ 480 +
    0xfca09dd2aa5fc809ff000000ff97d3fe75cff9fd * 2 ^ 320 +
    0x3fe000001ff20a5dca897d20a7fc000003fe7fcf * 2 ^ 160 +
    0xf9df3fe7fcff8000000000000000000000000000

/-- The code belongs to the complex, looked up in the table. -/
def memT (h : Z3) : Bool :=
  table.testBit ((h.1 + 1).toNat + 11 * ((h.2.1 + 1).toNat + 9 * (h.2.2 + 1).toNat))

/-- The table is correct. -/
def checkTable : Bool :=
  (List.range 11).all fun x ↦ (List.range 9).all fun y ↦ (List.range 7).all fun z ↦
    memT ((x : ℤ) - 1, (y : ℤ) - 1, (z : ℤ) - 1) == mem ((x : ℤ) - 1, (y : ℤ) - 1, (z : ℤ) - 1)

/-- Local data at a point: six directions, and the values of a piecewise linear map to the plane on
the positive and on the negative unit vectors. -/
structure Cfg where
  /-- The six directions. -/
  dir : List Z3
  /-- The values on the positive unit vectors. -/
  pos : List (ℤ × ℤ)
  /-- The values on the negative unit vectors. -/
  neg : List (ℤ × ℤ)

/-- The local data which occur. -/
def cfgs : List Cfg :=
  [
   ⟨[(1, 0, 0), (1, 1, 0), (0, 1, 0), (0, 1, 1), (0, 0, 1), (1, 0, 1)], [(1, 0), (0, 1), (-1,
   -1)], [(1, 0), (1, 0), (1, 0)]⟩, ⟨[(1, 0, 0), (1, 0, -1), (0, 0, -1), (0, 1, 0), (0, 1, 1),
   (0, 0, 1)], [(1, 0), (-1, 0), (0, -1)], [(1, 0), (1, 0), (0, 1)]⟩, ⟨[(1, 0, 0), (1, 1, 0),
   (0, 1, 0), (0, 1, -1), (0, 0, -1), (1, 0, -1)], [(1, 0), (0, 1), (1, 0)], [(1, 0), (1, 0),
   (-1, -1)]⟩, ⟨[(1, 0, 0), (1, -1, 0), (0, -1, 0), (0, 0, 1), (0, 1, 1), (0, 1, 0)], [(1, 0),
   (0, -1), (-1, 0)], [(1, 0), (0, 1), (1, 0)]⟩, ⟨[(0, -1, 0), (0, -1, -1), (0, 0, -1), (0, 1,
   0), (0, 1, 1), (0, 0, 1)], [(1, 0), (-1, 0), (0, -1)], [(1, 0), (1, 0), (0, 1)]⟩, ⟨[(1, 0,
   0), (1, -1, 0), (0, -1, 0), (0, 0, -1), (0, 1, -1), (0, 1, 0)], [(1, 0), (0, -1), (1, 0)],
   [(1, 0), (0, 1), (-1, 0)]⟩, ⟨[(1, 0, 0), (1, 0, -1), (0, 0, -1), (0, -1, 0), (0, -1, 1), (0,
   0, 1)], [(1, 0), (1, 0), (0, -1)], [(1, 0), (-1, 0), (0, 1)]⟩, ⟨[(1, 0, 0), (1, -1, 0), (0,
   -1, 0), (0, -1, -1), (0, 0, -1), (1, 0, -1)], [(1, 0), (1, 0), (1, 0)], [(1, 0), (0, 1),
   (-1, -1)]⟩, ⟨[(1, 0, 0), (1, -1, 0), (0, -1, 0), (0, -1, 1), (0, 0, 1), (1, 0, 1)], [(1, 0),
   (1, 0), (-1, -1)], [(1, 0), (0, 1), (1, 0)]⟩, ⟨[(-1, 0, 0), (-1, 1, 0), (0, 1, 0), (1, 0,
   0), (1, 0, 1), (0, 0, 1)], [(-1, 0), (0, 1), (0, -1)], [(1, 0), (1, 0), (1, 0)]⟩, ⟨[(-1, 0,
   0), (-1, 0, -1), (0, 0, -1), (1, 0, 0), (1, 0, 1), (0, 0, 1)], [(-1, 0), (1, 0), (0, -1)],
   [(1, 0), (1, 0), (0, 1)]⟩, ⟨[(-1, 0, 0), (-1, 1, 0), (0, 1, 0), (1, 0, 0), (1, 0, -1), (0,
   0, -1)], [(-1, 0), (0, 1), (1, 0)], [(1, 0), (1, 0), (0, -1)]⟩, ⟨[(-1, 0, 0), (-1, -1, 0),
   (0, -1, 0), (1, 0, 0), (1, 1, 0), (0, 1, 0)], [(-1, 0), (0, -1), (1, 0)], [(1, 0), (0, 1),
   (1, 0)]⟩, ⟨[(-1, 0, 0), (-1, -1, 0), (0, -1, 0), (1, 0, 0), (1, 1, 0), (0, 1, 0)], [(-1, 0),
   (0, -1), (1, 0)], [(1, 0), (0, 1), (0, 1)]⟩, ⟨[(-1, 0, 0), (-1, -1, 0), (0, -1, 0), (1, 0,
   0), (1, 1, 0), (0, 1, 0)], [(-1, 0), (0, -1), (0, 1)], [(1, 0), (0, 1), (1, 0)]⟩, ⟨[(-1, 0,
   0), (-1, -1, 0), (0, -1, 0), (1, 0, 0), (1, 0, -1), (0, 0, -1)], [(-1, 0), (1, 0), (1, 0)],
   [(1, 0), (0, 1), (0, -1)]⟩, ⟨[(-1, 0, 0), (-1, -1, 0), (0, -1, 0), (1, 0, 0), (1, 0, 1), (0,
   0, 1)], [(-1, 0), (1, 0), (0, -1)], [(1, 0), (0, 1), (1, 0)]⟩, ⟨[(-1, 0, 0), (-1, 1, 0), (0,
   1, 0), (0, 1, 1), (0, 0, 1), (-1, 0, 1)], [(1, 0), (0, 1), (-1, -1)], [(1, 0), (1, 0), (1,
   0)]⟩, ⟨[(-1, 0, 0), (-1, 1, 0), (0, 1, 0), (0, 1, -1), (0, 0, -1), (-1, 0, -1)], [(1, 0),
   (0, 1), (1, 0)], [(1, 0), (1, 0), (-1, -1)]⟩, ⟨[(-1, 0, 0), (-1, -1, 0), (0, -1, 0), (0, 0,
   1), (0, 1, 1), (0, 1, 0)], [(1, 0), (0, -1), (-1, 0)], [(1, 0), (0, 1), (1, 0)]⟩, ⟨[(-1, 0,
   0), (-1, -1, 0), (0, -1, 0), (0, 0, -1), (0, 1, -1), (0, 1, 0)], [(1, 0), (0, -1), (1, 0)],
   [(1, 0), (0, 1), (-1, 0)]⟩, ⟨[(-1, 0, 0), (-1, 0, -1), (0, 0, -1), (0, 1, 0), (0, 1, 1), (0,
   0, 1)], [(1, 0), (-1, 0), (0, -1)], [(1, 0), (1, 0), (0, 1)]⟩, ⟨[(-1, 0, 0), (0, -1, 0), (0,
   0, 1), (1, 0, 0), (0, 1, 0), (0, 0, -1)], [(-1, 0), (-1, -1), (0, 1)], [(1, 0), (1, 1), (0,
   -1)]⟩, ⟨[(-1, 0, 0), (0, -1, 0), (0, 0, -1), (1, 0, 0), (1, 1, 0), (0, 1, 0)], [(-1, 0), (0,
   -1), (1, 0)], [(1, 0), (1, 1), (0, 1)]⟩, ⟨[(-1, 0, 0), (-1, -1, 0), (0, -1, 0), (0, -1, 1),
   (0, 0, 1), (-1, 0, 1)], [(1, 0), (1, 0), (-1, -1)], [(1, 0), (0, 1), (1, 0)]⟩, ⟨[(-1, 0, 0),
   (-1, 1, 0), (0, 1, 0), (1, 0, 0), (1, 0, -1), (0, 0, -1)], [(-1, 0), (0, 1), (0, 1)], [(1,
   0), (1, 0), (0, -1)]⟩, ⟨[(-1, 0, 0), (-1, -1, 0), (0, -1, 0), (1, 0, 0), (1, 0, -1), (0, 0,
   -1)], [(-1, 0), (1, 0), (0, 1)], [(1, 0), (0, 1), (0, -1)]⟩, ⟨[(-1, 0, 0), (0, -1, 0), (0,
   0, 1), (1, 0, 0), (1, 1, 0), (0, 1, 0)], [(-1, 0), (0, -1), (0, 1)], [(1, 0), (1, 1), (1,
   0)]⟩, ⟨[(-1, 0, 0), (0, 1, 0), (1, 0, 0), (0, 0, -1), (0, -1, 0), (0, 0, 1)], [(0, 1), (1,
   1), (0, -1)], [(1, 0), (-1, -1), (-1, 0)]⟩, ⟨[(-1, 0, 0), (-1, 0, -1), (0, 0, -1), (0, -1,
   0), (0, -1, 1), (0, 0, 1)], [(1, 0), (1, 0), (0, -1)], [(1, 0), (-1, 0), (0, 1)]⟩, ⟨[(-1, 0,
   0), (0, 1, 0), (1, 0, 0), (0, -1, 0), (0, -1, -1), (0, 0, -1)], [(0, 1), (1, 1), (1, 0)],
   [(1, 0), (-1, 0), (0, -1)]⟩, ⟨[(-1, 0, 0), (0, -1, 0), (1, 0, 0), (0, 1, 0), (0, 1, 1), (0,
   0, 1)], [(0, 1), (-1, 0), (0, -1)], [(1, 0), (1, 1), (1, 0)]⟩, ⟨[(-1, 0, 0), (-1, 0, -1),
   (0, 0, -1), (0, 1, 0), (0, 1, 1), (0, 0, 1)], [(0, 1), (-1, 0), (0, -1)], [(1, 0), (1, 0),
   (0, 1)]⟩, ⟨[(-1, 0, 0), (0, 1, 0), (1, 0, 0), (0, -1, 0), (0, -1, 1), (0, 0, 1)], [(0, 1),
   (1, 1), (0, -1)], [(1, 0), (-1, 0), (1, 0)]⟩, ⟨[(-1, 0, 0), (-1, -1, 0), (0, -1, 0), (0, -1,
   -1), (0, 0, -1), (-1, 0, -1)], [(1, 0), (1, 0), (1, 0)], [(1, 0), (0, 1), (-1, -1)]⟩]

/-- The index of the local datum for each code. -/
def index : List ℕ :=
  [
   0, 9, 17, 9, 9, 9, 9, 9, 17, 3, 12, 12, 12, 12, 12, 12, 12, 19, 3, 12, 8, 14, 17, 16, 31,
   12, 19, 3, 12, 12, 12, 19, 0, 3, 12, 19, 8, 14, 17, 12, 27, 9, 33, 12, 19, 3, 12, 12, 12,
   12, 12, 12, 12, 19, 8, 16, 24, 16, 16, 16, 16, 16, 24, 1, 10, 10, 10, 10, 10, 10, 10, 21, 4,
   0, 4, 0, 0, 0, 0, 0, 4, 4, 0, 6, 10, 10, 10, 21, 0, 4, 4, 0, 0, 0, 4, 0, 4, 0, 4, 6, 10, 21,
   0, 6, 10, 29, 0, 4, 4, 0, 4, 0, 0, 0, 0, 0, 4, 6, 10, 10, 10, 10, 10, 10, 10, 29, 1, 10, 2,
   25, 25, 25, 25, 25, 18, 4, 0, 5, 12, 12, 12, 12, 12, 20, 0, 9, 17, 26, 26, 26, 32, 12, 20,
   5, 12, 19, 0, 4, 0, 5, 12, 20, 7, 15, 22, 9, 28, 11, 8, 16, 24, 4, 0, 5, 12, 12, 12, 19, 0,
   4, 6, 10, 7, 26, 26, 26, 24, 10, 29, 1, 10, 10, 10, 10, 10, 10, 10, 21, 4, 0, 0, 0, 0, 0, 0,
   0, 4, 6, 10, 10, 10, 10, 10, 21, 0, 4, 4, 0, 4, 0, 4, 0, 4, 0, 4, 4, 0, 6, 10, 29, 0, 6, 10,
   29, 4, 0, 0, 0, 0, 0, 4, 0, 4, 6, 10, 10, 10, 10, 10, 10, 10, 29, 2, 11, 11, 11, 11, 11, 11,
   11, 18, 5, 12, 12, 12, 12, 12, 12, 12, 20, 7, 13, 18, 15, 2, 13, 18, 12, 20, 5, 12, 20, 0,
   5, 12, 12, 12, 20, 5, 12, 23, 11, 30, 12, 7, 13, 34, 5, 12, 12, 12, 12, 12, 12, 12, 20, 7,
   15, 15, 15, 15, 15, 34, 15, 34]

/-- The local datum for the code `h`. -/
def cfg (h : Z3) : Cfg :=
  cfgs.getD (index.getD (h.1 + 9 * (h.2.1 + 7 * h.2.2)).toNat 0) ⟨[], [], []⟩

/-- The code of a nearby point, one coordinate. -/
def shift (h s : ℤ) : ℤ := if h % 2 = 0 then h + s else h

/-- The code of a nearby point. -/
def shift3 (h s : Z3) : Z3 := (shift h.1 s.1, shift h.2.1 s.2.1, shift h.2.2 s.2.2)

/-- The six vertices of the hexagon. -/
def hex : List (ℤ × ℤ) := [(1, 0), (1, 1), (0, 1), (-1, 0), (-1, -1), (0, -1)]

/-- A vector is a sign vector. -/
def isSign (a : Z3) : Bool :=
  let f (x : ℤ) : Bool := decide (-1 ≤ x) && decide (x ≤ 1)
  f a.1 && (f a.2.1 && f a.2.2)

/-- Two vectors have no coordinates of opposite signs. -/
def noCancel (a b : Z3) : Bool :=
  decide (0 ≤ a.1 * b.1) && (decide (0 ≤ a.2.1 * b.2.1) && decide (0 ≤ a.2.2 * b.2.2))

/-- The sign of the sum of two sign vectors without cancellation. -/
def join (a b : Z3) : Z3 :=
  let f (x y : ℤ) : ℤ := if x = 0 then y else x
  (f a.1 b.1, f a.2.1 b.2.1, f a.2.2 b.2.2)

/-- The value of the piecewise linear map on a unit vector or zero, by sign. -/
def val1 (p n : ℤ × ℤ) (s : ℤ) : ℤ × ℤ := if s = 0 then 0 else if 0 < s then p else n

/-- The value of the piecewise linear map with the given data at a sign vector. -/
def val (c : Cfg) (a : Z3) : ℤ × ℤ :=
  val1 (c.pos.getD 0 0) (c.neg.getD 0 0) a.1 +
    (val1 (c.pos.getD 1 0) (c.neg.getD 1 0) a.2.1 + val1 (c.pos.getD 2 0) (c.neg.getD 2 0) a.2.2)

/-- The signs. -/
def signs : List ℤ := [-1, 0, 1]

/-- The coefficients of the functionals used. -/
def coefs : List ℤ := [-2, -1, 0, 1, 2]

/-- A functional is positive on the value at a unit vector unless the sign is zero. -/
def posOn (c : Cfg) (l : ℤ × ℤ) (i : ℕ) (s : ℤ) : Bool :=
  decide (s = 0) ||
    decide (0 < l.1 * (val1 (c.pos.getD i 0) (c.neg.getD i 0) s).1 +
      l.2 * (val1 (c.pos.getD i 0) (c.neg.getD i 0) s).2)

/-- Compatibility of one side of the hexagon with the complex. -/
def checkSide (h : Z3) (c : Cfg) (j : ℕ) : Bool :=
  let a := c.dir.getD j (0, 0, 0)
  let b := c.dir.getD ((j + 1) % 6) (0, 0, 0)
  isSign a && (isSign b && (noCancel a b && (decide (val c a = hex.getD j 0) &&
    (decide (val c b = hex.getD ((j + 1) % 6) 0) && (memT (shift3 h a) && (memT (shift3 h b) &&
      memT (shift3 h (join a b))))))))

/-- In a direction into the complex the piecewise linear map has no zero. -/
def checkSign (h : Z3) (c : Cfg) (s : Z3) : Bool :=
  decide (s = (0, 0, 0)) || (!memT (shift3 h s) || coefs.any fun x ↦ coefs.any fun y ↦
    posOn c (x, y) 0 s.1 && (posOn c (x, y) 1 s.2.1 && posOn c (x, y) 2 s.2.2))

/-- All conditions on the local datum at a code of the complex. -/
def check (h : Z3) : Bool :=
  !memT h || ((List.range 6).all (checkSide h (cfg h)) &&
    signs.all fun x ↦ signs.all fun y ↦ signs.all fun z ↦ checkSign h (cfg h) (x, y, z))

/-- The conditions hold in a horizontal layer. -/
def checkLayer (z : ℕ) : Bool :=
  (List.range 9).all fun x ↦ (List.range 7).all fun y ↦ check (x, y, z)

/-- The conditions which make the removal of a cube and one of its faces a collapse: the cube has
not been touched before, and the cube across the face has been removed. -/
def checkStep (done : List (Z3 × ℕ × Bool)) (s : Z3 × ℕ × Bool) : Bool :=
  let c : Z3 := (2 * s.1.1, 2 * s.1.2.1, 2 * s.1.2.2)
  let sg : ℤ := if s.2.2 then 2 else -2
  let d (i : ℕ) : ℤ := if s.2.1 = i then sg else 0
  let o : Z3 := (c.1 + 1 + d 0, c.2.1 + 1 + d 1, c.2.2 + 1 + d 2)
  decide (s.2.1 < 3) && ((signs.all fun x ↦ signs.all fun y ↦ signs.all fun z ↦
    memAfter done (c.1 + 1 + x, c.2.1 + 1 + y, c.2.2 + 1 + z)) && !memAfter done o)

/-- The condition on all steps. -/
def checkSteps : Bool :=
  (List.range 24).all fun n ↦ checkStep (steps.take n) (steps.getD n ((0, 0, 0), 0, false))

end TopologyByExample.OpenProblems.Resolved.CubicalHouse
