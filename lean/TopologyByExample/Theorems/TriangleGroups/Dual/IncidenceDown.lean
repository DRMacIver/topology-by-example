/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Upper
public import TopologyByExample.Theorems.TriangleGroups.Dual.Columns

/-!
# Incidence relations on coinvariant chains

Translate the incidence formulas by a common group element and
sum them over the free action. This accounts for multiplicities
even when several faces project to the same cell.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Diagram

open Product Finset

variable {t u : Signature} {G : Type} [Group G] (R : Diagram t u G)

theorem read_D₄_i12 (z : Ch (C₄ t u)) (x : t.W) (y : u.W) (i : Fin 3) :
    R.read 3 (D₄ t u z) (i12 (edge x i) y) = R.read 4 z (x, y) + R.read 4 z (x * t.s i, y) := by
  have h : R.column 3 (D₄ t u z) (i12 (edge x i) y) =
      R.column 4 z (x, y) + R.column 4 z (x * t.s i, y) := by
    ext g
    simp only [column_D₄, Finsupp.add_apply, column₄, D₄_i12]
  simp only [read_column, h, map_add]

theorem read_D₄_i21 (z : Ch (C₄ t u)) (x : t.W) (y : u.W) (j : Fin 3) :
    R.read 3 (D₄ t u z) (i21 x (edge y j)) = R.read 4 z (x, y) + R.read 4 z (x, y * u.s j) := by
  have h : R.column 3 (D₄ t u z) (i21 x (edge y j)) =
      R.column 4 z (x, y) + R.column 4 z (x, y * u.s j) := by
    ext g
    simp only [column_D₄, Finsupp.add_apply, column₄, D₄_i21]
  simp only [read_column, h, map_add]

theorem read_D₃_i11 (z : Ch (C₃ t u)) (x : t.W) (y : u.W) (i j : Fin 3) :
    R.read 2 (D₃ t u z) (i11 (edge x i) (edge y j)) =
      R.read 3 z (i21 x (edge y j)) + R.read 3 z (i21 (x * t.s i) (edge y j)) -
        (R.read 3 z (i12 (edge x i) y) + R.read 3 z (i12 (edge x i) (y * u.s j))) := by
  have h : R.column 2 (D₃ t u z) (i11 (edge x i) (edge y j)) =
      R.column 3 z (i21 x (edge y j)) + R.column 3 z (i21 (x * t.s i) (edge y j)) -
        (R.column 3 z (i12 (edge x i) y) + R.column 3 z (i12 (edge x i) (y * u.s j))) := by
    ext g
    simp only [column_D₃, Finsupp.add_apply, Finsupp.sub_apply, column₃, D₃_i11]
  simp only [read_column, h, map_add, map_sub]

theorem read_D₃_i02 (z : Ch (C₃ t u)) (d : t.D) (y : u.W) (i : Fin 3)
    (h : orderOf (t.rot i) = t.n i) :
    R.read 2 (D₃ t u z) (i02 (vertex d.val i) y) =
      ∑ k ∈ range (t.n i), (R.read 3 z (i12 (edge (around d i k).val (i + 1)) y) -
        R.read 3 z (i12 (edge (around d i k).val (i + 2)) y)) := by
  have e : R.column 2 (D₃ t u z) (i02 (vertex d.val i) y) =
      ∑ k ∈ range (t.n i), (R.column 3 z (i12 (edge (around d i k).val (i + 1)) y) -
        R.column 3 z (i12 (edge (around d i k).val (i + 2)) y)) := by
    ext g
    simp only [column_D₃, Finsupp.finsetSum_apply, Finsupp.sub_apply, column₃, D₃_i02 _ d y i h]
  simp only [read_column, e, map_sum, map_sub]

theorem read_D₃_i20 (z : Ch (C₃ t u)) (x : t.W) (e : u.D) (j : Fin 3)
    (h : orderOf (u.rot j) = u.n j) :
    R.read 2 (D₃ t u z) (i20 x (vertex e.val j)) =
      ∑ k ∈ range (u.n j), (R.read 3 z (i21 x (edge (around e j k).val (j + 1))) -
        R.read 3 z (i21 x (edge (around e j k).val (j + 2)))) := by
  have he : R.column 2 (D₃ t u z) (i20 x (vertex e.val j)) =
      ∑ k ∈ range (u.n j), (R.column 3 z (i21 x (edge (around e j k).val (j + 1))) -
        R.column 3 z (i21 x (edge (around e j k).val (j + 2)))) := by
    ext g
    simp only [column_D₃, Finsupp.finsetSum_apply, Finsupp.sub_apply, column₃, D₃_i20 _ x e j h]
  simp only [read_column, he, map_sum, map_sub]

end TopologyByExample.TriangleGroups.Dual.Diagram
