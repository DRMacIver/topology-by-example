/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Columns
public import TopologyByExample.Theorems.TriangleGroups.Dual.Balance
import Mathlib.Tactic.Abel

/-!
# Twisted incidence in degree three

The mixed square and the two vertex sums are the three components
of the boundary of a prism chain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open Product Finset

variable {t u : Signature} [Infinite t.W] [Infinite u.W] {G A : Type} [Group G]
  [AddCommGroup A] (R : Diagram t u G) (a : Rep G A)
  [Finite (Orbits G (R.rows.B 3))]

theorem rowValue_D₃_i11 (z : Row R 3 A) (x : t.W) (y : u.W) (i j : Fin 3) :
    rowValue R a 2 (i11 (edge x i) (edge y j)) (differential R.rows a 2 z) =
      rowValue R a 3 (i21 x (edge y j)) z + rowValue R a 3 (i21 (x * t.s i) (edge y j)) z -
        (rowValue R a 3 (i12 (edge x i) y) z + rowValue R a 3 (i12 (edge x i) (y * u.s j)) z) := by
  induction z using induction_put R a 3 with
  | zero => simp
  | add z w hz hw =>
    simp only [map_add, hz, hw]
    abel
  | term z v =>
    have h : R.column 2 (D₃ t u z) (i11 (edge x i) (edge y j)) =
        R.column 3 z (i21 x (edge y j)) + R.column 3 z (i21 (x * t.s i) (edge y j)) -
          (R.column 3 z (i12 (edge x i) y) + R.column 3 z (i12 (edge x i) (y * u.s j))) := by
      ext g
      simp only [Diagram.column_D₃, Finsupp.add_apply, Finsupp.sub_apply, Diagram.column₃, D₃_i11]
    erw [rowValue_d_put, boundary, h, map_sub, map_add, map_add, rowValue_put, rowValue_put,
      rowValue_put, rowValue_put]

theorem rowValue_D₃_i02 (z : Row R 3 A) (d : t.D) (y : u.W) (i : Fin 3)
    (h : orderOf (t.rot i) = t.n i) :
    rowValue R a 2 (i02 (vertex d.val i) y) (differential R.rows a 2 z) =
      ∑ k ∈ range (t.n i), (rowValue R a 3 (i12 (edge (around d i k).val (i + 1)) y) z -
        rowValue R a 3 (i12 (edge (around d i k).val (i + 2)) y) z) := by
  induction z using induction_put R a 3 with
  | zero => simp
  | add z w hz hw =>
    simp only [map_add, hz, hw, add_sub_add_comm, sum_add_distrib]
  | term z v =>
    have e : R.column 2 (D₃ t u z) (i02 (vertex d.val i) y) =
        ∑ k ∈ range (t.n i), (R.column 3 z (i12 (edge (around d i k).val (i + 1)) y) -
          R.column 3 z (i12 (edge (around d i k).val (i + 2)) y)) := by
      ext g
      simp only [Diagram.column_D₃, Finsupp.finsetSum_apply, Finsupp.sub_apply,
        Diagram.column₃, D₃_i02 _ d y i h]
    erw [rowValue_d_put, boundary, e, map_sum]
    apply sum_congr rfl
    intro k _
    erw [map_sub, rowValue_put, rowValue_put]

theorem rowValue_D₃_i20 (z : Row R 3 A) (x : t.W) (e : u.D) (j : Fin 3)
    (h : orderOf (u.rot j) = u.n j) :
    rowValue R a 2 (i20 x (vertex e.val j)) (differential R.rows a 2 z) =
      ∑ k ∈ range (u.n j), (rowValue R a 3 (i21 x (edge (around e j k).val (j + 1))) z -
        rowValue R a 3 (i21 x (edge (around e j k).val (j + 2))) z) := by
  induction z using induction_put R a 3 with
  | zero => simp
  | add z w hz hw =>
    simp only [map_add, hz, hw, add_sub_add_comm, sum_add_distrib]
  | term z v =>
    have he : R.column 2 (D₃ t u z) (i20 x (vertex e.val j)) =
        ∑ k ∈ range (u.n j), (R.column 3 z (i21 x (edge (around e j k).val (j + 1))) -
          R.column 3 z (i21 x (edge (around e j k).val (j + 2)))) := by
      ext g
      simp only [Diagram.column_D₃, Finsupp.finsetSum_apply, Finsupp.sub_apply,
        Diagram.column₃, D₃_i20 _ x e j h]
    erw [rowValue_d_put, boundary, he, map_sum]
    apply sum_congr rfl
    intro k _
    erw [map_sub, rowValue_put, rowValue_put]

end TopologyByExample.TriangleGroups.Dual.Twisted
