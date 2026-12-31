/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Pick
public import Mathlib.Topology.Order.OrderClosed

/-!
# Coordinate comparisons

Directions retain just the signs of the coordinate differences.
In a sufficiently small neighbourhood of a second point only
the coordinates still equal can acquire new signs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

/-- Compare a coordinate with the level at a reference point. -/
def side (x y : ℝ) : Option Bool :=
  if x < y then some true else if y < x then some false else none

/-- All three comparisons at once. -/
def dir (a b : Pt) : Dir := fun i ↦ side (a i) (b i)

/-- Fill the remaining zero positions with a second direction. -/
def refineDir (d e : Dir) : Dir := fun i ↦ (d i).or (e i)

@[simp] theorem side_pos {u v : ℝ} : side u v = some true ↔ u < v := by
  unfold side
  split_ifs <;> simp_all

@[simp] theorem side_neg {u v : ℝ} : side u v = some false ↔ v < u := by
  unfold side
  split_ifs <;> simp_all [not_lt_of_ge, le_of_lt]

@[simp] theorem side_zero {u v : ℝ} : side u v = none ↔ u = v := by
  unfold side
  split_ifs <;> simp_all <;> linarith

@[simp] theorem dir_self (a : Pt) : dir a a = center :=
  funext fun _ ↦ side_zero.mpr rfl

theorem dir_eq {i : Axis} : dir a b i = none ↔ a i = b i := side_zero

@[simp] theorem refine_center (d : Dir) : refineDir d center = d := by
  funext i
  simp only [refineDir, center]
  cases d i <;> rfl

@[simp] theorem center_refine (d : Dir) : refineDir center d = d := rfl

theorem part_refine (d e : Dir) : Part d (refineDir d e) := by
  intro i t he
  rw [refineDir, he]
  rfl

theorem refine_part {d e u : Dir} (h : Part d e) : Part (refineDir u d) (refineDir u e) := by
  intro i t hi
  unfold refineDir at *
  cases hu : u i with
  | none =>
    rw [hu] at hi
    exact h (i := i) hi
  | some t =>
    rw [hu] at hi
    exact hi

theorem side_eventually (u v : ℝ) :
    ∀ᶠ w in 𝓝 v, side u w = (side u v).or (side v w) := by
  rcases lt_trichotomy u v with h | h | h
  · filter_upwards [lt_mem_nhds h] with w hw
    rw [side_pos.mpr hw, side_pos.mpr h]
    rfl
  · subst v
    exact Eventually.of_forall fun w ↦ by rw [side_zero.mpr (rfl : u = u)]; rfl
  filter_upwards [gt_mem_nhds h] with w hw
  rw [side_neg.mpr hw, side_neg.mpr h]
  rfl

theorem dir_eventually (a b : Pt) :
    ∀ᶠ c in 𝓝 b, dir a c = refineDir (dir a b) (dir b c) := by
  have aux (i : Axis) :
      ∀ᶠ c in 𝓝 b, side (a i) (c i) = (side (a i) (b i)).or (side (b i) (c i)) :=
    (show Continuous (fun c : Pt ↦ c i) from continuous_apply i).continuousAt.eventually
      (side_eventually _ _)
  exact (eventually_all.mpr aux).mono fun _ h ↦ funext h

end TopologyByExample.FixedPointIndex.Cubical
