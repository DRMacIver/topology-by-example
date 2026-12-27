/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Bits
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic.Linarith

/-!
# Failure of functional balance

Take the distance from the event coordinate of the inverse to the set of
single-bit events. This bounded right uniformly continuous function changes
by at least one half along a sequence of arbitrarily small left differences.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

open Metric
noncomputable section
namespace G

variable (B : Base)

/-- The function detecting failure of functional balance. -/
def witness (x : G B) : ℝ := infDist (x⁻¹).left (range (bitEvent B))

theorem witness_bounded (x : G B) : |witness B x| ≤ 1 := by
  rw [witness, abs_of_nonneg infDist_nonneg]
  exact (infDist_le_dist_of_mem (mem_range_self 0)).trans (EventGroup.dist_bound _ _)

theorem witness_right : ∀ ε > 0, ∃ U : Set (G B), IsOpen U ∧ (1 : G B) ∈ U ∧
    ∀ x y, x * y⁻¹ ∈ U → |witness B x - witness B y| < ε := by
  intro ε hε
  refine ⟨{x | dist 0 x.left < ε}, isOpen_lt (continuous_const.dist cont_left) continuous_const,
    ?_, fun x y h ↦ ?_⟩
  · change dist 0 (1 : G B).left < ε
    rwa [left_one, dist_self]
  · have hdist : dist (x⁻¹).left (y⁻¹).left < ε := by
      rw [← left_difference, inv_inv]
      exact h
    unfold witness
    rw [abs_lt]
    have hx := infDist_le_infDist_add_dist (x := (x⁻¹).left) (y := (y⁻¹).left)
      (s := range (bitEvent B))
    have hy := infDist_le_infDist_add_dist (x := (y⁻¹).left) (y := (x⁻¹).left)
      (s := range (bitEvent B))
    rw [dist_comm] at hy
    constructor <;> linarith only [hx, hy, hdist]

theorem witness_left : ¬ ∀ ε > 0, ∃ V : Set (G B), IsOpen V ∧ (1 : G B) ∈ V ∧
    ∀ x y, x⁻¹ * y ∈ V → |witness B x - witness B y| < ε := by
  intro h
  obtain ⟨V, ho, h1, hv⟩ := h (1 / 2) (by norm_num)
  have ht : Tendsto (fun n ↦ pair 0 (toggle B n)) atTop (𝓝 (1 : G B)) :=
    tendsto_const_nhds.prodMk_nhds (toggle_tendsto B)
  obtain ⟨n, hn⟩ := (ht.eventually (ho.mem_nhds h1)).exists
  let x := pair (bitEvent B n) 0
  let u := pair 0 (toggle B n)
  have hx : witness B x = 0 := by
    change infDist (act (0 : Controls B) (bitEvent B n)) (range (bitEvent B)) = 0
    rw [zero_act]
    exact infDist_zero_of_mem (mem_range_self n)
  have hy : 1 / 2 ≤ witness B (x * u) := by
    change 1 / 2 ≤ infDist (act (0 + toggle B n)
      (bitEvent B n + act (0 : Controls B) 0)) (range (bitEvent B))
    rw [zero_add, act_zero, add_zero, le_infDist (range_nonempty _)]
    rintro _ ⟨m, rfl⟩
    exact flip_separated B n m
  have hxy := hv x (x * u) (by rw [inv_mul_cancel_left]; exact hn)
  rw [hx, zero_sub, abs_neg] at hxy
  exact (hy.trans (le_abs_self _)).not_gt hxy

end G
end
end TopologyByExample.InjectiveGroup
