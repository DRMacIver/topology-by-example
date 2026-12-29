/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Bars
import Mathlib.Tactic.Linarith

/-!
# Coordinate geometry of a mesh square

The open square misses every mesh edge and stays within the open
ball of one mesh width from any of its corners.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Steps
open scoped Topology

variable {S O U V B : Set Pt} {a b x y : Pt} {h r t u : ℝ} {i j k : Axis}

/-- A square based at `a`, parametrized by the unit square. -/
def tile (a : Pt) (h : ℝ) (i j : Axis) (t u : ℝ) := rail (rail a h i t) h j u

theorem tile_flip : tile a h i j t u = tile a h j i u t := add_right_comm ..

theorem tile_low : tile a h i j t 0 = rail a h i t := rail_zero ..

theorem tile_high : tile a h i j t 1 = rail (a + stride h j) h i t := by
  rw [tile_flip, tile, rail_one]

theorem tile_left : tile a h i j 0 u = rail a h j u := by rw [tile_flip, tile_low]

theorem tile_right : tile a h i j 1 u = rail (a + stride h i) h j u := by
  rw [tile_flip, tile_high]

theorem tile_i (hij : i ≠ j) : tile a h i j t u i = a i + t * h := by
  rw [tile, rail_other _ _ _ hij, rail_self]

theorem tile_j (hij : i ≠ j) : tile a h i j t u j = a j + u * h := by
  rw [tile_flip, tile_i hij.symm]

theorem tile_lt (a : Pt) (hij : i ≠ j) (hh : 0 < h) (ht : t ∈ Ico (0 : ℝ) 1)
    (hu : u ∈ Ico (0 : ℝ) 1) : dist a (tile a h i j t u) < h := by
  rw [dist_pi_lt_iff hh]
  intro k
  by_cases hkj : k = j
  · subst k
    rw [tile_j hij, Real.dist_eq, abs_lt]
    constructor <;> nlinarith [hu.1, hu.2]
  rw [tile, rail_other _ _ _ hkj]
  exact (dist_pi_lt_iff hh).mp (rail_lt a i hh ht) _

theorem tile_upper_lt (a : Pt) (hij : i ≠ j) (hh : 0 < h) (ht : t ∈ Ico (0 : ℝ) 1)
    (hu : u ∈ Ioc (0 : ℝ) 1) : dist (a + stride h j) (tile a h i j t u) < h := by
  rw [dist_pi_lt_iff hh]
  intro k
  by_cases hkj : k = j
  · subst k
    rw [tile_j hij, Pi.add_apply, stride_self, Real.dist_eq, abs_lt]
    constructor <;> nlinarith [hu.1, hu.2]
  rw [tile, rail_other _ _ _ hkj, Pi.add_apply, stride_other h hkj, add_zero]
  exact (dist_pi_lt_iff hh).mp (rail_lt a i hh ht) _

theorem tile_dir (a : Pt) (hc : Tri k i j) (hh : 0 < h) (ht : 0 < t) (hu : 0 < u) :
    dir a (tile a h i j t u) = plane k := by
  refine hc.ext ?_ ?_ ?_
  · rw [plane, quad_self]
    exact dir_eq.mpr (by rw [tile, rail_other _ _ _ hc.ik, rail_other _ _ _ hc.ij])
  · rw [plane, quad_other hc.ij.symm]
    exact side_pos.mpr (by rw [tile_i hc.jk]; exact lt_add_of_pos_right _ (mul_pos ht hh))
  rw [plane, quad_other hc.ik.symm]
  exact side_pos.mpr (by rw [tile_j hc.jk]; exact lt_add_of_pos_right _ (mul_pos hu hh))

theorem tile_off (ha : Lattice h a) (hb : Lattice h b) (hij : i ≠ j) (hh : 0 < h)
    (ht : t ∈ Ioo (0 : ℝ) 1) (hu : u ∈ Ioo (0 : ℝ) 1) (k : Axis) (r : ℝ) :
    tile a h i j t u ≠ rail b h k r := by
  intro e
  by_cases hi : i = k
  · subst k
    apply rail_off ha j hh hu
    rw [rail_self, ← tile_j (t := t) hij, e, rail_other _ _ _ hij.symm]
    exact hb _
  apply rail_off ha i hh ht
  rw [rail_self, ← tile_i (u := u) hij, e, rail_other _ _ _ hi]
  exact hb _

end TopologyByExample.FixedPointIndex.Cubical
