/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.EnergyChange
import Mathlib.Tactic.Linarith

/-!
# Refinement probabilities

Use an independent test at each coordinate with success probability given
by the energy times the inverse squared fractionality, capped at one.
The following estimates apply away from the zero set of the fractionality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section
namespace Cylinder

variable {B : Base}

/-- Magnification factor in the refinement tests. -/
def factor (f : Cylinder B) : ℝ := (f.amount ^ 2)⁻¹

theorem factor_nonneg (f : Cylinder B) : 0 ≤ f.factor := inv_nonneg.mpr (sq_nonneg _)

theorem factor_le (f : Cylinder B) {r : ℝ} (hr : 0 < r) (h : r ≤ f.amount ^ 2) :
    f.factor ≤ r⁻¹ := one_div_le_one_div_of_le hr h |>.trans_eq (one_div _)
      |>.trans' (one_div _).symm.le

theorem factor_change (f g : Cylinder B) {r : ℝ} (hr : 0 < r)
    (hf : r ≤ f.amount ^ 2) (hg : r ≤ g.amount ^ 2) :
    |f.factor - g.factor| ≤ (2 * r⁻¹ * r⁻¹) * dist f g := by
  have ha : |g.amount ^ 2 - f.amount ^ 2| ≤ 2 * dist f g := by
    rw [sq_sub_sq, abs_mul, abs_of_nonneg (add_nonneg g.amount_mem.1 f.amount_mem.1),
      abs_sub_comm]
    exact mul_le_mul (by linarith [f.amount_mem.2, g.amount_mem.2]) (amount_lip f g)
      (abs_nonneg _) zero_le_two
  rw [factor, factor, inv_sub_inv' (hr.trans_le hf).ne' (hr.trans_le hg).ne',
    abs_mul, abs_mul]
  change |f.factor| * _ * |g.factor| ≤ _
  rw [abs_of_nonneg f.factor_nonneg, abs_of_nonneg g.factor_nonneg]
  refine (mul_le_mul (mul_le_mul (f.factor_le hr hf) ha (abs_nonneg _) (by positivity))
    (g.factor_le hr hg) (g.factor_nonneg) (by positivity)).trans_eq ?_
  ring

/-- Success probability at index `i`. -/
def prob (f : Cylinder B) (i : ℕ) : ℝ := min 1 (f.factor * f.energy i)

theorem prob_mem (f : Cylinder B) (i : ℕ) : f.prob i ∈ Icc 0 1 :=
  ⟨le_min zero_le_one (mul_nonneg f.factor_nonneg (f.energy_mem i).1), min_le_left _ _⟩

theorem prob_zero (f : Cylinder B) {i : ℕ} (h : f.length ≤ i) : f.prob i = 0 := by
  simp [prob, f.energy_zero h]

theorem prob_change (f g : Cylinder B) (i : ℕ) :
    |f.prob i - g.prob i| ≤ f.factor * |f.energy i - g.energy i| +
      |f.factor - g.factor| * g.energy i := by
  unfold prob
  apply (abs_min_sub_min_le_max _ _ _ _).trans
  rw [sub_self, abs_zero, max_eq_right (abs_nonneg _)]
  have he : f.factor * f.energy i - g.factor * g.energy i =
      f.factor * (f.energy i - g.energy i) + (f.factor - g.factor) * g.energy i := by ring
  rw [he]
  simpa only [abs_mul, abs_of_nonneg f.factor_nonneg, abs_of_nonneg (g.energy_mem i).1]
    using abs_add_le (f.factor * (f.energy i - g.energy i)) ((f.factor - g.factor) * g.energy i)

theorem sum_prob_change (f g : Cylinder B) {m : ℕ} (hp : f.length ≤ m) (hq : g.length ≤ m)
    {r : ℝ} (hr : 0 < r) (hf : r ≤ f.amount ^ 2) (hg : r ≤ g.amount ^ 2)
    {t : ℝ} (ht : 0 < t) :
    ∑ i ∈ Finset.range m, |f.prob i - g.prob i| ≤
      r⁻¹ * (t * (1 + 1) + t⁻¹ * dist f g) + (2 * r⁻¹ * r⁻¹) * dist f g := by
  apply (Finset.sum_le_sum (s := Finset.range m) fun i _ ↦ f.prob_change g i).trans
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum]
  refine add_le_add (mul_le_mul (f.factor_le hr hf) (f.sum_abs_energy_change g hp hq ht)
    (Finset.sum_nonneg fun _ _ ↦ abs_nonneg _) (by positivity)) ?_
  exact (mul_le_of_le_one_right (abs_nonneg _) (g.energy_sum_le m)).trans
    (f.factor_change g hr hf hg)

end Cylinder
end
end TopologyByExample.InjectiveGroup
