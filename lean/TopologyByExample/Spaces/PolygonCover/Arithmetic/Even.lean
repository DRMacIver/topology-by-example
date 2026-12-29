/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Arithmetic.Assignments
public import TopologyByExample.Spaces.PolygonCover.Arithmetic.Relations
public import Mathlib.Data.Fin.VecNotation

/-!
# Parity of the trace on two alternating cycles

Choose the circuit with directions zero and two in each polygon, and
the circuit with directions zero and five in the heptagon. The common
sum fixes the complementary row in each of the three evaluations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

/-- Evaluations on the three circuits for rows x and y. -/
def circuit (x y : Row) : Fin 3 → F :=
  ![square x y 0, cross x y 1 3, square x y 1 + cross x y 1 6]

/-- Sum of the diagonal entries on the two alternating cycles. -/
def minors (l m n : Fin 3 → F) : F :=
  l 0 * (m 1 + n 2) + m 0 * l 1 + n 0 * l 2

private theorem circuit₀ (x y : Row) : circuit x y 0 = square x y 0 := rfl

private theorem circuit₁ (x y : Row) : circuit x y 1 = cross x y 1 3 := rfl

private theorem circuit₂ (x y : Row) :
    circuit x y 2 = square x y 1 + cross x y 1 6 := rfl

theorem trace_read (h x y z : Row) :
    Rows.trace (pack h) (pack x) (pack y) (pack z) =
      flag (minors (circuit x (x + h)) (circuit y (y + h)) (circuit z (z + h))) := by
  simp (disch := decide) only [Rows.trace, ← pack_add, Rows.first, Rows.second,
    Rows.third, bit_pack, minors, circuit₀, circuit₁, circuit₂, cross, square, flag_add,
    flag_mul, Bool.xor_assoc]
  rfl

/-- The nonedge constraints and the common-sum constraints. The rows are
ordered by the two polygons, beginning with directions zero through four
of the pentagon. -/
def Compatible (r : Fin 12 → Row) (h : Row) : Prop :=
  Relations (r 0) (r 2) ∧
  Relations (r 5) (r 5 + h) ∧ Relations (r 10) (r 10 + h) ∧
  Relations (r 5 + r 10) (r 5 + r 10 + h) ∧
  Relations (r 5) (r 10) ∧ Relations (r 5) (r 7) ∧ Relations (r 10) (r 7) ∧
  Relations (r 5) (r 8) ∧ Relations (r 10) (r 8) ∧
  Relations (r 0) (r 3) ∧ Relations (r 2) (r 4) ∧
  Relations (r 5) (r 9) ∧ Relations (r 7) (r 9) ∧
  Relations (r 7) (r 11) ∧ Relations (r 8) (r 11) ∧ Relations (r 9) (r 11) ∧
  Relations (r 3) (r 1) ∧ Relations (r 4) (r 1) ∧
  Relations (r 8) (r 6) ∧ Relations (r 9) (r 6) ∧
  Relations (r 10) (r 6) ∧ Relations (r 11) (r 6)

/-- The common sum and the four colour equations, solved for five rows. -/
def ColourEquations (r : Fin 12 → Row) (h : Row) : Prop :=
  r 2 = r 0 + h ∧ r 8 = h + r 5 + r 10 + r 7 ∧ r 11 = r 3 + r 5 + r 7 + r 9 ∧
    r 1 = r 9 + r 2 + r 4 ∧ r 6 = r 4 + r 8 + r 10 + r 11

theorem Compatible.even {r : Fin 12 → Row} {h : Row}
    (g : Compatible r h) (e : ColourEquations r h) :
    minors (circuit (r 0) (r 0 + h)) (circuit (r 5 + r 10) (r 5 + r 10 + h))
      (circuit (r 10) (r 10 + h)) = 0 := by
  apply (flag_false _).mp
  rw [← trace_read, pack_add]
  apply Rows.even_trace (u := pack (r 7)) (w := pack (r 9)) (p := pack (r 3)) (q := pack (r 4))
  obtain ⟨e₂, e₈, e₁₁, e₁, e₆⟩ := e
  obtain ⟨a, b, c, d, i, j, k, l, m, n, o, p, q, s, t, u, v, w, x, y, z, f⟩ := g
  simp only [Rows.Fits, ← pack_add, ← e₂, ← e₈, ← e₁₁, ← e₁, ← e₆]
  exact ⟨pack_lt _, pack_lt _, pack_lt _, pack_lt _, pack_lt _, pack_lt _, pack_lt _,
    pack_lt _, a.good, b.good, c.good, d.good, i.good, j.good, k.good, l.good,
    m.good, n.good, o.good, p.good, q.good, s.good, t.good, u.good, v.good, w.good,
    x.good, y.good, z.good, f.good⟩

end TopologyByExample.PolygonCover
