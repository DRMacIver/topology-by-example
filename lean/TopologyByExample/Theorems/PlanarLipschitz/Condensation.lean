/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Integral
import Mathlib.Order.SuccPred.IntervalSucc
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Condensation of the integral test for monotone errors

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped Function

variable {E : ℝ → ℝ}

/-- The integral test is equivalent to the series test on thirds
when an error bound is increasing. -/
theorem integral_iff_sum (hm : MonotoneOn E (Ioc 0 1))
    (he : ∀ t ∈ Ioc 0 1, 0 < E t) :
    IntegrableOn (fun t ↦ t / E t) (Ioc 0 1) ↔
      Summable fun i ↦ third i ^ 2 / E (third i) := by
  refine ⟨fun hi ↦ ?_, integrable_of_thirds hm he⟩
  let S i := Ioc (third (i + 1)) (third i)
  have hp (i) : third i ∈ Ioc 0 1 := ⟨third_pos i, third_le i⟩
  have hsub (i) : S i ⊆ Ioc 0 1 :=
    fun _ ht ↦ ⟨(third_pos _).trans ht.1, ht.2.trans (third_le _)⟩
  have ha : Antitone third := antitone_nat_of_succ_le fun i ↦ by
    linarith [third_step i, third_pos (i + 1)]
  have hd : Pairwise (Disjoint on S) := ha.pairwise_disjoint_on_Ioc_succ
  have hs := (hasSum_integral_iUnion (fun _ ↦ measurableSet_Ioc) hd
    (hi.mono_set (iUnion_subset hsub))).summable
  refine (hs.mul_left (9 / 2)).of_nonneg_of_le
    (fun _ ↦ div_nonneg (sq_nonneg _) (he _ (hp _)).le) fun i ↦ ?_
  have hb (t) (ht : t ∈ S i) : third (i + 1) / E (third i) ≤ t / E t :=
    div_le_div₀ (hsub i ht).1.le ht.1.le (he _ (hsub i ht)) (hm (hsub i ht) (hp _) ht.2)
  have hlow := setIntegral_ge_of_const_le_real measurableSet_Ioc measure_Ioc_lt_top.ne
    hb (hi.mono_set (hsub i))
  refine le_trans ?_ (mul_le_mul_of_nonneg_left hlow (show (0 : ℝ) ≤ 9 / 2 by norm_num))
  rw [Real.volume_real_Ioc_of_le (ha (Nat.le_succ _)), Nat.succ_eq_add_one,
    div_mul_eq_mul_div (third (i + 1)), ← mul_div_assoc]
  refine div_le_div_of_nonneg_right ?_ (he _ (hp _)).le
  rw [← third_step i]
  linarith

end TopologyByExample.PlanarLipschitz
