/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.SeparableFactor
public import TopologyByExample.Theorems.Banach.ClosedBall
public import TopologyByExample.Theorems.Banach.Sequence.Separable
public import TopologyByExample.Theorems.Banach.Frechet.Projection
public import Mathlib.Topology.UnitInterval

/-!
# A separable factor for a collapse

An infinite-dimensional Banach space can absorb a countable power of
the line and an interval by a homeomorphism as close to projection as
prescribed. The assertion includes nonseparable spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Topology TopologicalSpace Metric
open scoped unitInterval lp

namespace TopologyByExample.Banach

open Frechet

/-- Adjoining a closed interval preserves the countable power of the
line. In the maximum norm this is a comparison of closed balls. -/
theorem homeomorph_realPower_interval : Nonempty ((Lines × I) ≃ₜ Lines) := by
  have : SeparableSpace ℓ²(ℕ, ℝ) := separableSpace_lp (p := 2) (by norm_num)
  have hi : ¬ FiniteDimensional ℝ ℓ²(ℕ, ℝ) := infiniteDimensional_lp
  have hr : (0 : ℝ) < 1 / 2 := by norm_num
  obtain ⟨e⟩ := closedBall_homeomorph_realPower hi 0 hr
  obtain ⟨d⟩ := closedBall_homeomorph_realPower (infinite_prod_left hi ℝ) (0, 1 / 2) hr
  have hI : closedBall (1 / 2 : ℝ) (1 / 2) = I := by
    rw [Real.closedBall_eq_Icc]
    norm_num [unitInterval]
  rw [← closedBall_prod_same, hI] at d
  exact ⟨(e.symm.prodCongr (Homeomorph.refl I)).trans
    ((Homeomorph.Set.prod _ _).symm.trans d)⟩

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]

/-- Absorb a copy of the countable power of the line by a homeomorphism
close to the projection, with arbitrary variable precision. -/
theorem near_fst_lines (hi : ¬ FiniteDimensional ℝ X) :
    IsNearHomeomorphism (@Prod.fst X Lines) :=
  isNearHomeomorphism_fst_factor (homeomorph_prod_separable (F := Lines) hi).some.symm (.refl _)

/-- Both the coordinates and an interval can be absorbed at once. -/
theorem near_fst_lines_interval (hi : ¬ FiniteDimensional ℝ X) :
    IsNearHomeomorphism (@Prod.fst X (Lines × I)) :=
  isNearHomeomorphism_fst_factor (homeomorph_prod_separable (F := Lines) hi).some.symm
    homeomorph_realPower_interval.some

end TopologyByExample.Banach
