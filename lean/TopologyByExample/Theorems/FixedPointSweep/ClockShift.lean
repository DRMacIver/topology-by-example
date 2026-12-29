/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Clock
public import TopologyByExample.Theorems.FixedPointSweep.RuleLipschitz
public import TopologyByExample.Theorems.FixedPointSweep.Perturb
import Mathlib.Tactic.Linarith

/-!
# Realizing a time shift on both sides of the moving graph

Use the new label on input and output alike. At the output this is a
shear of the time coordinate. At the input the correction is still a
contraction if the time offset has small enough Lipschitz constant.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

open scoped NNReal

variable {m : ℕ} {δ : ℝ} {P Q : Tiling m} {R S : Route m δ}
  {A B C D : Panel m} {x y : V m} {z w : E m}

theorem relabel_rules {d : V m → ℝ} (hd : Rules univ d) :
    Rules univ (relabel d) :=
  let h := Rules.identity (Set.univ : Set (E m))
  h.fst.pair (h.snd.plus (hd.after h.fst))

/-- Continuous time shift on the target. -/
def timeShear {d : V m → ℝ} (h : Continuous d) : E m ≃ₜ E m where
  toFun := relabel d
  invFun z := (z.1, z.2 - d z.1)
  left_inv _ := by simp [relabel]
  right_inv _ := by simp [relabel]
  continuous_toFun := by unfold relabel; fun_prop
  continuous_invFun := by fun_prop

theorem limitTime_le (a s t : ℝ) : |limitTime a s - limitTime a t| ≤ |s - t| := by
  have h₁ := le_abs_self (s - t)
  have h₂ := neg_le_abs (s - t)
  unfold limitTime
  rw [max_comm (-a), max_comm (-a)]
  refine (abs_max_sub_max_le_abs _ _ _).trans ?_
  rw [abs_le, min_def, min_def]
  split_ifs <;> constructor <;> linarith

theorem limitTime_rules (a : ℝ) (b : V m →L[ℝ] ℝ) :
    Rules univ (fun x ↦ limitTime a (b x)) :=
  (Rules.const _ (-a)).maximum ((Rules.const _ a).minimum (Rules.linear _ b.toLinearMap))

theorem input_shift {K : ℝ≥0} (hK : LipschitzWith K R.e)
    {b : V m →L[ℝ] ℝ} (hb : ‖b‖ * K ≤ 1 / 2) (a : ℝ) :
    ∃ e : E m ≃ₜ E m, ∀ z, e z = (z.1, z.2 + limitTime a (b (R.e z).1)) := by
  let v (z : E m) : E m := (0, limitTime a (b (R.e z).1))
  have hv : ∀ z w, dist (v z) (v w) ≤ dist z w / 2 := by
    intro z w
    rw [Prod.dist_eq, max_le_iff]
    refine ⟨by dsimp [v]; rw [dist_self]; positivity, ?_⟩
    rw [Real.dist_eq]
    have he : dist (R.e z).1 (R.e w).1 ≤ K * dist z w :=
      (show dist (R.e z).1 (R.e w).1 ≤ dist (R.e z) (R.e w) from le_max_left _ _).trans
        (hK.dist_le_mul z w)
    apply (limitTime_le a _ _).trans
    rw [← map_sub, ← Real.norm_eq_abs]
    apply (b.le_opNorm _).trans
    rw [← dist_eq_norm]
    apply (mul_le_mul_of_nonneg_left he (norm_nonneg _)).trans
    rw [← mul_assoc]
    linarith [mul_le_mul_of_nonneg_right hb (dist_nonneg (x := z) (y := w))]
  obtain ⟨e, h⟩ := perturb hv
  exact ⟨e, fun z ↦ (h z).trans (Prod.ext (add_zero z.1) rfl)⟩

end TopologyByExample.FixedPointIndex.Sweep
