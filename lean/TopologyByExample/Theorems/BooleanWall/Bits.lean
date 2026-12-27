/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanWall.Interval
public import Mathlib.MeasureTheory.Function.LpSpace.Indicator

/-!
# Median and antipode of a binary measure algebra

In L¹ of the two-element group, addition of the nonzero constant
takes a point to its antipode. Pointwise majority is a median because
its value agrees with a member of each pair of the three inputs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.BooleanWall

open MeasureTheory
open scoped ENNReal

namespace Algebra

variable {E : Type} [NormedAddCommGroup E]

/-- The coefficient group has just two points, at distance one. -/
structure Binary (e : E) : Prop where
  /-- Every coefficient is zero or the specified element. -/
  bits : ∀ a : E, a = 0 ∨ a = e
  /-- The nonzero element has norm one. -/
  unit : ‖e‖ = 1
  /-- Addition of the nonzero element is an involution. -/
  twice : e + e = 0

variable {e : E}

theorem Binary.opposite (h : Binary e) (x : Lp E 1 μ) :
    ∃ z, ∀ y, dist y x + dist y z = 1 := by
  let u := Lp.const 1 μ e
  refine ⟨x + u, fun y ↦ ?_⟩
  have hc : ∀ a b : E, dist a b + dist a (b + e) = 1 := by
    intro a b
    rcases h.bits a with rfl | rfl <;> rcases h.bits b with rfl | rfl <;>
      simp [h.twice, h.unit]
  rw [L1.dist_eq_integral_dist, L1.dist_eq_integral_dist,
    ← integral_add (integrable_dist y x) (integrable_dist y (x + u))]
  calc
    _ = ∫ _ : ℝ, (1 : ℝ) ∂μ := by
      apply integral_congr_ae
      have hu : ∀ᵐ t ∂μ, u t = e := Lp.coeFn_const _ _ _
      filter_upwards [Lp.coeFn_add x u, hu] with t ht hu'
      rw [ht, Pi.add_apply, hu']
      exact hc (y t) (x t)
    _ = 1 := by simp [μ]

theorem Binary.median [Finite E] (h : Binary e) (x y z : Lp E 1 μ) :
    ∃ m, dist x m + dist m y = dist x y ∧ dist x m + dist m z = dist x z ∧
      dist y m + dist m z = dist y z := by
  classical
  let f (p : E × E × E) := if p.1 = p.2.1 then p.1 else p.2.2
  have hf : Continuous f := continuous_of_discreteTopology
  let v (t : ℝ) := f (x t, y t, z t)
  have hv : AEStronglyMeasurable v μ := hf.comp_aestronglyMeasurable
    ((Lp.aestronglyMeasurable x).prodMk
      ((Lp.aestronglyMeasurable y).prodMk (Lp.aestronglyMeasurable z)))
  have hm : MemLp v 1 μ := MemLp.of_bound hv 1 (Eventually.of_forall fun t ↦ by
    rcases h.bits (v t) with ht | ht <;> simp [ht, h.unit])
  let m := hm.toLp v
  have hc : ∀ᵐ t ∂μ, (m t = x t ∨ m t = y t) ∧ (m t = x t ∨ m t = z t) ∧
      (m t = y t ∨ m t = z t) := by
    filter_upwards [hm.coeFn_toLp] with t ht
    change m t = v t at ht
    rw [ht]
    unfold v f
    rcases h.bits (x t) with h₁ | h₁ <;> rcases h.bits (y t) with h₂ | h₂ <;>
      rcases h.bits (z t) with h₃ | h₃ <;> simp [h₁, h₂, h₃]
  exact ⟨m, between_of_choice _ _ _ (hc.mono fun _ ht ↦ ht.1),
    between_of_choice _ _ _ (hc.mono fun _ ht ↦ ht.2.1),
    between_of_choice _ _ _ (hc.mono fun _ ht ↦ ht.2.2)⟩

end Algebra

end TopologyByExample.BooleanWall
