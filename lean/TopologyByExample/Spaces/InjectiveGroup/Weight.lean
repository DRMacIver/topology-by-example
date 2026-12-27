/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Entourages
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# From entourage weights to pseudometric control

The least sufficiently fine dyadic scale works simultaneously for three links.
Consequently the path pseudometric loses only a factor of two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

open scoped Uniformity SetRel NNReal

noncomputable section

variable {X : Type*} [UniformSpace X] {Y : Type*} [PseudoMetricSpace Y] {A : Set X}
  {f : A → Y}

namespace Chain

variable (c : Chain f)

theorem weight_self (x : X) : c.weight x x = 0 := by
  by_contra h
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (pos_iff_ne_zero.mpr h)
    (NNReal.half_lt_self one_ne_zero)
  exact hn.not_ge (c.weight_le (refl_mem_uniformity (c.mem n)))

theorem weight_comm (x y : X) : c.weight x y = c.weight y x := by
  have h (x y : X) : c.weight x y ≤ c.weight y x :=
    c.le_weight fun n hn ↦ c.weight_le ((c.symm n).symm _ _ hn)
  exact le_antisymm (h x y) (h y x)

theorem triple_weight (x y z w : X) :
    c.weight x w ≤ 2 * max (c.weight x y) (max (c.weight y z) (c.weight z w)) := by
  by_contra! h
  let r := c.weight x w / 2
  have hr : max (c.weight x y) (max (c.weight y z) (c.weight z w)) < r :=
    (lt_div_iff₀' zero_lt_two).mpr h
  have hex : ∃ n : ℕ, (1 / 2 : ℝ≥0) ^ n < r :=
    exists_pow_lt_of_lt_one (zero_le.trans_lt hr) (NNReal.half_lt_self one_ne_zero)
  have small {a b : X} (hab : c.weight a b < r) : (a, b) ∈ c.U (Nat.find hex) := by
    by_contra hn
    apply hab.not_ge
    refine c.le_weight fun i hi ↦ le_of_not_gt fun hh ↦ ?_
    exact hn (c.anti (Nat.find_min' hex hh) hi)
  have hn := Nat.find_spec hex
  rw [max_lt_iff, max_lt_iff] at hr
  have hxy := small hr.1
  have hyz := small hr.2.1
  have hzw := small hr.2.2
  cases he : Nat.find hex with
  | zero =>
    rw [he, pow_zero] at hn
    have hx : c.weight x w ≤ (1 / 2 : ℝ≥0) ^ 0 := c.weight_le (by rw [c.zero]; trivial)
    rw [pow_zero] at hx
    exact hn.not_ge ((half_le_self zero_le).trans hx)
  | succ n =>
    rw [he] at hxy hyz hzw hn
    have hx := c.weight_le (c.triple n ⟨y, hxy, z, hyz, hzw⟩)
    rw [pow_succ, mul_one_div] at hn
    exact hn.not_ge (div_le_div_of_nonneg_right hx zero_le_two)

theorem dist_le_weight (a b : A) : dist (f a) (f b) ≤ c.weight a b := by
  change (nnDist (f a) (f b) : ℝ≥0) ≤ c.weight a.val b.val
  apply c.le_weight
  intro n hn
  rw [← NNReal.coe_le_coe, NNReal.coe_pow, NNReal.coe_div, NNReal.coe_one, NNReal.coe_two]
  exact c.control n a b hn

end Chain
end
end TopologyByExample.InjectiveGroup
