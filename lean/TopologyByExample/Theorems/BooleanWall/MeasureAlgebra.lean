/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanWall.Bits
public import TopologyByExample.Theorems.BooleanWall.Path
public import TopologyByExample.Theorems.BooleanWall.Geometry
public import Mathlib.Data.ZMod.Basic
public import Mathlib.MeasureTheory.Function.LpSpace.Complete
public import Mathlib.MeasureTheory.Measure.SeparableMeasure
public import Mathlib.Topology.MetricSpace.Polish

/-!
# A Polish Boolean group with metric intervals, medians and antipodes

Equip the two-element additive group with the discrete norm as in
the van Mill construction. Its L¹ group over the probability interval
realizes the required metric geometry.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.BooleanWall

open MeasureTheory
open scoped ENNReal

namespace Algebra

private def bitNorm : AddGroupNorm (ZMod 2) where
  toFun x := if x = 0 then 0 else 1
  map_zero' := by simp
  add_le' x y := by
    by_cases hx : x = 0
    · simp [hx]
    by_cases hy : y = 0
    · simp [hy]
    simp only [ite_eq_right hx, ite_eq_right hy]
    split <;> norm_num
  neg' x := by simp
  eq_zero_of_map_eq_zero' x := by simp

/-- The measure algebra, with its invariant metric and Boolean group structure. -/
theorem exists_normed :
    ∃ (X : Type) (_ : NormedAddCommGroup X), PolishSpace X ∧ Geometry X ∧
      ∀ x : X, x + x = 0 := by
  let := bitNorm.toNormedAddCommGroup
  let G := Lp (ZMod 2) 1 μ
  have : Fact ((1 : ℝ≥0∞) ≠ ∞) := ⟨ENNReal.one_ne_top⟩
  have hb : Binary (1 : ZMod 2) := by
    refine ⟨by decide, ?_, by decide⟩
    change (if (1 : ZMod 2) = 0 then (0 : ℝ) else 1) = 1
    simp
  refine ⟨G, inferInstance, inferInstance, ⟨path_between, hb.opposite, hb.median⟩, ?_⟩
  intro x
  apply Lp.ext
  refine (Lp.coeFn_add x x).trans (EventuallyEq.trans ?_ (Lp.coeFn_zero _ _ _).symm)
  have h : ∀ a : ZMod 2, a + a = 0 := by decide
  exact Eventually.of_forall fun t ↦ h (x t)

end Algebra

end TopologyByExample.BooleanWall
