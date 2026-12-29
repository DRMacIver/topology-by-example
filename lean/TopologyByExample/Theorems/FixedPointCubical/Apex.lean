/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Signs
public import TopologyByExample.Theorems.FixedPointCubical.Side
public import TopologyByExample.Theorems.FixedPointSweep.RuleNorm

/-!
# The signed height of a wall

Take the largest signed level reached on a whole family of coordinates
sufficient to force occupancy. This turns the monotone model of a wall
into a height function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Sweep
open scoped Topology

/-- A choice of increasing mask and preferred signs at a point of its wall. -/
structure Apex where
  /-- Occupied octants. -/
  mask : Mask
  /-- The preferred coordinate signs. -/
  pref : Bits
  inc : mask.Inc pref
  vertex : mask.wall center

namespace Apex

variable (A : Apex) {x y : Pt} {i : Axis} {b : Bits} {t : ℝ}

/-- The increasing diagonal. -/
def rise : Pt := fun i ↦ if A.pref i then 1 else -1

/-- A signed coordinate. -/
def num (x : Pt) (i : Axis) : ℝ := A.rise i * x i

theorem rise_square (i) : A.rise i * A.rise i = 1 := by
  unfold rise
  split <;> simp

theorem rise_ne_zero (i) : A.rise i ≠ 0 := by
  intro h
  simpa [h] using A.rise_square i

theorem num_add (x : Pt) (t : ℝ) (i) : A.num (x + t • A.rise) i = A.num x i + t := by
  simp only [num, Pi.add_apply, Pi.smul_apply, smul_eq_mul, mul_add,
    mul_left_comm (A.rise i) t, rise_square, mul_one]

theorem top : A.mask A.pref := (A.inc.boundary.mp A.vertex).1

theorem bottom : ¬A.mask (neg A.pref) := (A.inc.boundary.mp A.vertex).2

theorem min_axis (x : Pt) (hb : A.mask b) :
    ∃ i, b i = A.pref i ∧ ∀ j, b j = A.pref j → A.num x i ≤ A.num x j := by
  refine Set.exists_min_image {i | b i = A.pref i} (A.num x) (toFinite _) ?_
  by_contra h
  have e : b = neg A.pref := by
    ext i
    exact (either_sign (b i) (A.pref i)).resolve_left fun h' ↦ h ⟨i, h'⟩
  exact A.bottom (e ▸ hb)

/-- Some sufficient set of preferred signs all reach the specified level. -/
def reaches (x : Pt) (t : ℝ) : Prop :=
  ∃ b, A.mask b ∧ ∀ i, b i = A.pref i → t ≤ A.num x i

theorem reaches_max (x : Pt) :
    ∃ i, ∀ t, A.reaches x t ↔ t ≤ A.num x i := by
  let I := {i | A.reaches x (A.num x i)}
  have hi : I.Nonempty := by
    obtain ⟨i, -, h⟩ := A.min_axis x A.top
    exact ⟨i, _, A.top, h⟩
  obtain ⟨i, ⟨b, hb, h⟩, hm⟩ := Set.exists_max_image I (A.num x) (toFinite _) hi
  refine ⟨i, fun t ↦ ⟨?_, fun ht ↦ ⟨b, hb, fun j hj ↦ ht.trans (h j hj)⟩⟩⟩
  rintro ⟨d, hd, hd'⟩
  obtain ⟨j, hj, hj'⟩ := A.min_axis x hd
  exact (hd' _ hj).trans (hm j ⟨d, hd, hj'⟩)

/-- The maximal level determining membership in the upper set. -/
def height (x : Pt) : ℝ := A.num x (A.reaches_max x).choose

theorem test : A.reaches x t ↔ t ≤ A.height x := (A.reaches_max x).choose_spec t

theorem attained (x) : A.reaches x (A.height x) := A.test.mpr le_rfl

theorem rules : Rules univ A.height := by
  refine Rules.choose_finite (fun i x ↦ A.num x i) (fun i ↦ ?_) ?_
  · exact ((Rules.identity _).evaluate i).mul (A.rise i)
  · exact fun x _ ↦ ⟨_, rfl⟩

end Apex

end TopologyByExample.FixedPointIndex.Cubical
