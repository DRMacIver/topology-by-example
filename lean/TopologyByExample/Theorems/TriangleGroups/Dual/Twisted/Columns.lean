/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Rows
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Horizontal
public import TopologyByExample.Theorems.TriangleGroups.Dual.Upper
public import TopologyByExample.Theorems.TriangleGroups.Dual.Columns

/-!
# Reading coefficients on products of triangle complexes

Column formulas for integral chains yield incidence relations for
arbitrary twisted coefficients. For each term we transport a single
coefficient along the orbit, then apply the integral column identity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open Product

variable {t u : Signature} [Infinite t.W] [Infinite u.W] {G A : Type} [Group G]
  [AddCommGroup A] (R : Diagram t u G) (a : Rep G A)

/-- Orbit chains on the product tiling. -/
abbrev Row (n) (A : Type) := Orb G (R.rows.B n) A

/-- Coefficient at a chosen lift. -/
abbrev rowValue (n) (v : Cells t u n) : Row R n A →ₗ[ℤ] A := read a (S := R.rows.B n) v

/-- Resolve a product chain into chains with one coefficient. -/
theorem induction_put (n) [Finite (Orbits G (R.rows.B n))]
    {P : Row R n A → Prop} (x : Row R n A) (zero : P 0)
    (add : ∀ x y, P x → P y → P (x + y))
    (term : ∀ z : Ch (Cells t u n), ∀ v, P (put a (S := R.rows.B n) z v)) : P x := by
  classical
  let _ := Fintype.ofFinite (Orbits G (R.rows.B n))
  rw [← decompose a x]
  apply Finset.sum_induction _ _ add zero
  intro i _
  rw [← put_atom]
  exact term _ _

theorem rowValue_put (n) (s) (z) (v) :
    rowValue R a n s (put a (S := R.rows.B n) z v) =
      lin (fun g : G ↦ a g⁻¹ v) (R.column n z s) :=
  read_put a (S := R.rows.B n) s z v

theorem rowValue_d_put (n) [Finite (Orbits G (R.rows.B (n + 1)))] (s) (z) (v) :
    rowValue R a n s (differential R.rows a n (put a z v)) =
      lin (fun g : G ↦ a g⁻¹ v) (R.column n (boundary t u n z) s) := by
  unfold differential
  rw [(compatible R.rows _).transfer_put, rowValue_put]
  rfl

variable [Finite (Orbits G (R.rows.B 4))]

theorem rowValue_D₄_i12 (z : Row R 4 A) (x : t.W) (y : u.W) (i : Fin 3) :
    rowValue R a 3 (i12 (edge x i) y) (differential R.rows a 3 z) =
      rowValue R a 4 (x, y) z + rowValue R a 4 (x * t.s i, y) z := by
  induction z using induction_put R a 4 with
  | zero => simp
  | add z w hz hw => rw [map_add, map_add, hz, hw, map_add, map_add, add_add_add_comm]
  | term z v =>
    have h : R.column 3 (D₄ t u z) (i12 (edge x i) y) =
        R.column 4 z (x, y) + R.column 4 z (x * t.s i, y) := by
      ext g
      simp only [Diagram.column_D₄, Finsupp.add_apply, Diagram.column₄, D₄_i12]
    erw [rowValue_d_put, boundary, h, map_add, rowValue_put, rowValue_put]

theorem rowValue_D₄_i21 (z : Row R 4 A) (x : t.W) (y : u.W) (j : Fin 3) :
    rowValue R a 3 (i21 x (edge y j)) (differential R.rows a 3 z) =
      rowValue R a 4 (x, y) z + rowValue R a 4 (x, y * u.s j) z := by
  induction z using induction_put R a 4 with
  | zero => simp
  | add z w hz hw => rw [map_add, map_add, hz, hw, map_add, map_add, add_add_add_comm]
  | term z v =>
    have h : R.column 3 (D₄ t u z) (i21 x (edge y j)) =
        R.column 4 z (x, y) + R.column 4 z (x, y * u.s j) := by
      ext g
      simp only [Diagram.column_D₄, Finsupp.add_apply, Diagram.column₄, D₄_i21]
    erw [rowValue_d_put, boundary, h, map_add, rowValue_put, rowValue_put]

end TopologyByExample.TriangleGroups.Dual.Twisted
