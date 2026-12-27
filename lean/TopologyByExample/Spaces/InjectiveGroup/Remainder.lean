/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Stage
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
# Accuracy of adaptive rounding

Once the remaining energy drops below the fractionality, the chosen level
is unlikely to be earlier. Later choices have small error by monotonicity
on each fiber, even though the choice may depend on that fiber.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section
namespace Cylinder

variable {B : Base}

theorem early (f : Cylinder B) {k : ℕ} (hk : k ≤ f.length)
    (ha : 0 < f.amount) (hr : f.amount < f.residual k) :
    B.mean (fun u ↦ if f.stage u ≤ k then (1 : ℝ) else 0) ≤ f.amount := by
  let a (i : ℕ) := f.factor * (if k ≤ i then f.energy i else 0)
  have he (i : ℕ) : (if k ≤ i then f.prob i else 0) = min 1 (a i) := by
    unfold a
    split <;> simp [prob]
  have hsum : ∑ i ∈ Finset.range f.length, a i = f.factor * f.residual k := by
    unfold a
    rw [← Finset.mul_sum, f.energy_tail hk]
  have hs := prod_miss a (fun i ↦ mul_nonneg f.factor_nonneg (by
    split <;> first | exact (f.energy_mem _).1 | exact le_rfl)) f.length
  rw [hsum] at hs
  have hpos : 0 < 1 + f.factor * f.residual k :=
    add_pos_of_pos_of_nonneg one_pos (mul_nonneg f.factor_nonneg (f.residual_mem _).1)
  simp only [stage, ite_eq_right ha.ne']
  rw [B.pick_probability f.prob f.prob_mem]
  simp_rw [he]
  apply le_of_mul_le_mul_right _ hpos
  apply hs.trans
  have h1 : f.amount * (f.factor * f.amount) = 1 := by
    rw [factor]
    field_simp
  exact h1.symm.trans_le (mul_le_mul_of_nonneg_left
    ((mul_le_mul_of_nonneg_left hr.le f.factor_nonneg).trans (le_add_of_nonneg_left zero_le_one))
    ha.le)

theorem remainder_le (f : Cylinder B) : f.remainder ≤ 2 * f.amount := by
  rcases f.amount_mem.1.eq_or_lt with h | ha
  · have he (u : B.X) : f.stage u = f.length := by simp [stage, h.symm]
    simp only [remainder, he, error_zero (f.row_prefix _), Mean.const, h.symm, mul_zero, le_refl]
  have hex : ∃ n, f.residual n ≤ f.amount :=
    ⟨f.length, (f.residual_zero le_rfl).trans_le ha.le⟩
  have hn := Nat.find_spec hex
  have hm : Nat.find hex ≤ f.length := Nat.find_min' hex
    ((f.residual_zero le_rfl).trans_le ha.le)
  cases he : Nat.find hex with
  | zero =>
    rw [he] at hn
    refine (show f.remainder ≤ f.residual 0 from ?_).trans (hn.trans (by linarith))
    exact B.mean.mono (a := 0) (b := 1) (fun u ↦ (error_mem (f.row_mem u) _).1)
      (fun u ↦ (error_mem (f.row_mem u) _).2)
      fun u ↦ error_anti (f.row_mem u) (f.row_prefix u) (Nat.zero_le _)
  | succ k =>
    rw [he] at hn hm
    have hr : f.amount < f.residual k := lt_of_not_ge (Nat.find_min hex (by omega))
    have hs := f.early (Nat.le_of_succ_le hm) ha hr
    rw [two_mul]
    apply le_trans _ (add_le_add hn hs)
    rw [residual, ← B.mean.add]
    refine B.mean.mono (a := 0) (b := 1 + 1) (fun u ↦ (error_mem (f.row_mem u) _).1) ?_ ?_
    · intro u
      exact add_le_add (error_mem (f.row_mem u) _).2 (by split <;> simp)
    · intro u
      split
      · exact (error_mem (f.row_mem u) _).2.trans
          (le_add_of_nonneg_left (error_mem (f.row_mem u) _).1)
      · rw [add_zero]
        exact error_anti (f.row_mem u) (f.row_prefix u) (by omega)

/-- The adaptive rule is uniformly close to every nearly binary input. -/
theorem rounding_bound (f : Cylinder B) : dist f f.rounded.indicator ≤ 11 * f.amount := by
  linarith only [f.dist_rounded, f.remainder_le]

end Cylinder
end
end TopologyByExample.InjectiveGroup
