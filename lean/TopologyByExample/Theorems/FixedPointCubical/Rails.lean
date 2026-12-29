/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Grid
public import Mathlib.Analysis.Convex.Segment
import Mathlib.Tactic.Linarith

/-!
# Straight lattice segments

At interior points the varying coordinate is strictly between
successive lattice levels. The other coordinates stay on the lattice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Steps
open scoped Topology

variable {S O U V B : Set Pt} {a b x y : Pt} {h r t u : ℝ} {i j k : Axis}

/-- A positive step of size `h`. -/
def stride (h : ℝ) (i : Axis) : Pt := fun j ↦ if j = i then h else 0

@[simp] theorem stride_self (h) (i) : stride h i i = h := ite_eq_left rfl

theorem stride_other (h) (he : j ≠ i) : stride h i j = 0 := ite_eq_right he

theorem stride_ne_zero (hh : 0 < h) (i) : stride h i ≠ 0 := by
  intro e
  exact hh.ne' ((stride_self h i).symm.trans (congrFun e i))

/-- An edge parametrized from its smaller endpoint. -/
def rail (a : Pt) (h : ℝ) (i : Axis) (t : ℝ) : Pt := a + t • stride h i

theorem rail_continuous (a h i) : Continuous (rail a h i) := by unfold rail; fun_prop

@[simp] theorem rail_zero (a h i) : rail a h i 0 = a := by simp [rail]

@[simp] theorem rail_one (a h i) : rail a h i 1 = a + stride h i := by simp [rail]

@[simp] theorem rail_self (a h i t) : rail a h i t i = a i + t * h := by simp [rail]

theorem rail_other (a h t) (he : j ≠ i) : rail a h i t j = a j := by
  simp [rail, stride_other h he]

theorem rail_dist (a i) (hh : 0 < h) (ht : t ∈ Icc (0 : ℝ) 1) :
    dist a (rail a h i t) ≤ h := by
  rw [dist_pi_le_iff hh.le]
  intro j
  by_cases hj : j = i
  · subst j
    rw [rail_self, Real.dist_eq, abs_le]
    constructor <;> nlinarith [ht.1, ht.2]
  rw [rail_other _ _ _ hj, dist_self]
  exact hh.le

theorem rail_lt (a i) (hh : 0 < h) (ht : t ∈ Ico (0 : ℝ) 1) :
    dist a (rail a h i t) < h := by
  rw [dist_pi_lt_iff hh]
  intro j
  by_cases hj : j = i
  · subst j
    rw [rail_self, Real.dist_eq, abs_lt]
    constructor <;> nlinarith [ht.1, ht.2]
  rw [rail_other _ _ _ hj, dist_self]
  exact hh

theorem rail_off (ha : Lattice h a) (i) (hh : 0 < h) (ht : t ∈ Ioo (0 : ℝ) 1) :
    ¬Line h (rail a h i t i) := by
  rw [rail_self]
  intro he
  have hw := (ha i).gap he hh (by linarith [mul_pos ht.1 hh])
  nlinarith [ht.2]

theorem rail_lattice (ha : Lattice h a) (hh : 0 < h) (ht : t ∈ Icc (0 : ℝ) 1)
    (hx : Lattice h (rail a h i t)) : t = 0 ∨ t = 1 := by
  by_contra! hn
  exact rail_off ha i hh ⟨lt_of_le_of_ne ht.1 hn.1.symm, lt_of_le_of_ne ht.2 hn.2⟩ (hx i)

theorem rail_unique (ha : Lattice h a) (hb : Lattice h b)
    (hh : 0 < h) (ht : t ∈ Ioo (0 : ℝ) 1) (hu : u ∈ Icc (0 : ℝ) 1)
    (he : rail a h i t = rail b h j u) : i = j ∧ a = b := by
  have hij : i = j := by
    by_contra hn
    apply rail_off ha i hh ht
    rw [he, rail_other _ _ _ hn]
    exact hb i
  subst j
  refine ⟨rfl, ha.equal hb hh ((dist_pi_lt_iff hh).mpr (fun k ↦ ?_))⟩
  have hk := congrFun he k
  by_cases hki : k = i
  · subst k
    rw [rail_self, rail_self] at hk
    rw [Real.dist_eq, abs_lt]
    constructor <;> nlinarith [ht.1, ht.2, hu.1, hu.2]
  rw [rail_other _ _ _ hki, rail_other _ _ _ hki] at hk
  rwa [hk, dist_self]

end TopologyByExample.FixedPointIndex.Cubical
