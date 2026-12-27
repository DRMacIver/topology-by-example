/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Pixley.Box
public import TopologyByExample.Theorems.Banach.Selection.Pixley.Control
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith

/-!
# A uniform estimate for retractions onto positive shells

Increase one allowed coordinate to supply precisely the deficit in
the sum of squares. The squared displacement in ℓ¹ is at most the
deficit, which is at most twice the distance to any point of the
shell. The bound is independent of the number of coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set
open scoped lp

namespace TopologyByExample.Banach.Pixley

variable {ι : Type*} {s : Finset ι} {a : ℝ} {i : ι} {z y : ℓ¹(ι, ℝ)}

/-- The sum of squares varies by at most twice the ℓ¹ distance
within the box. -/
theorem energy_sub_le (hy : y ∈ box s) (hz : z ∈ box s) :
    energy s y - energy s z ≤ 2 * dist z y := by
  unfold energy
  rw [← Finset.sum_sub_distrib, dist_eq_norm]
  refine le_trans ?_ (mul_le_mul_of_nonneg_left
    (sum_le_hasSum s (fun _ _ ↦ norm_nonneg _) (hasSum_norm_one (z - y))) (by norm_num))
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun j _ ↦ ?_
  change (y j) ^ 2 - (z j) ^ 2 ≤ 2 * ‖z j - y j‖
  rw [Real.norm_eq_abs, abs_sub_comm, sq_sub_sq, mul_comm]
  rw [mul_comm (2 : ℝ)]
  exact mul_le_mul (le_abs_self _) (by linarith [(hy.1 j).2, (hz.1 j).2])
    (add_nonneg (hy.1 j).1 (hz.1 j).1) (abs_nonneg _)

/-- The new value of coordinate i. -/
def raised (s : Finset ι) (a : ℝ) (i : ι) (z : ℓ¹(ι, ℝ)) : ℝ :=
  Real.sqrt (z i ^ 2 + max 0 (a - energy s z))

theorem raised_sq : raised s a i z ^ 2 = z i ^ 2 + max 0 (a - energy s z) :=
  Real.sq_sqrt (add_nonneg (sq_nonneg _) (le_max_left _ _))

theorem raised_le_one (hi : i ∈ s) (ha : a ≤ 1) (hz : z ∈ box s) : raised s a i z ≤ 1 := by
  apply Real.sqrt_le_one.mpr
  rw [add_max, add_zero]
  refine max_le (by nlinarith [(hz.1 i).1, (hz.1 i).2]) ?_
  have h : z i ^ 2 ≤ energy s z :=
    Finset.single_le_sum (f := fun j ↦ z j ^ 2) (fun j _ ↦ sq_nonneg _) hi
  linarith

variable [DecidableEq ι]

/-- The retraction increasing only coordinate i. -/
def raiseCoord (s : Finset ι) (a : ℝ) (i : ι) (z : ℓ¹(ι, ℝ)) : ℓ¹(ι, ℝ) :=
  z + lp.single 1 i (raised s a i z - z i)

theorem raiseCoord_self : raiseCoord s a i z i = raised s a i z := by
  change z i + lp.single (E := fun _ : ι ↦ ℝ) 1 i _ i = _
  rw [lp.single_apply_self, add_sub_cancel]

theorem raiseCoord_other {j : ι} (h : j ≠ i) : raiseCoord s a i z j = z j := by
  change z j + lp.single (E := fun _ : ι ↦ ℝ) 1 i _ j = _
  rw [lp.single_apply_ne 1 i _ h, add_zero]

theorem continuous_raiseCoord (s : Finset ι) (a : ℝ) (i : ι) :
    Continuous (raiseCoord s a i) := by
  have h : Continuous (raised s a i) := (((continuous_entry i).pow 2).add
    (continuous_const.max (continuous_const.sub (continuous_energy s)))).sqrt
  exact continuous_id.add ((lp.singleContinuousLinearMap ℝ (fun _ : ι ↦ ℝ) 1 i).continuous.comp
    (h.sub (continuous_entry i)))

theorem raiseCoord_mem (hi : i ∈ s) (ha : a ≤ 1) (hz : z ∈ box s) :
    raiseCoord s a i z ∈ shell s a := by
  refine ⟨⟨fun j ↦ ?_, fun j hj ↦ (raiseCoord_other
    (show j ≠ i from fun e ↦ hj (e.symm ▸ hi))).trans (hz.2 j hj)⟩, ?_⟩
  · rcases eq_or_ne j i with rfl | h
    · rw [raiseCoord_self]
      exact ⟨Real.sqrt_nonneg _, raised_le_one hi ha hz⟩
    rw [raiseCoord_other h]
    exact hz.1 j
  · change a ≤ energy s _
    have he : energy s (raiseCoord s a i z) - energy s z = max 0 (a - energy s z) := by
      unfold energy
      rw [← Finset.sum_sub_distrib, Finset.sum_eq_single_of_mem i hi]
      · rw [raiseCoord_self, raised_sq]
        simp [energy]
      · intro j _ hj
        rw [raiseCoord_other hj, sub_self]
    linarith [le_max_right (0 : ℝ) (a - energy s z)]

theorem raiseCoord_fixes (hz : z ∈ shell s a) : raiseCoord s a i z = z := by
  have he : raised s a i z = z i := by
    rw [raised, max_eq_left (sub_nonpos.mpr hz.2), add_zero,
      Real.sqrt_sq (hz.1.1 i).1]
  rw [raiseCoord, he, sub_self, lp.single_zero, add_zero]

theorem raiseCoord_move (hz : z ∈ box s) (hy : y ∈ shell s a) :
    dist (raiseCoord s a i z) z ^ 2 ≤ 2 * dist z y := by
  rw [dist_eq_norm, raiseCoord, add_sub_cancel_left, lp.norm_single zero_lt_one,
    Real.norm_eq_abs, sq_abs]
  have hm : max 0 (a - energy s z) ≤ 2 * dist z y :=
    max_le (by positivity) ((sub_le_sub hy.2 le_rfl).trans (energy_sub_le hy.1 hz))
  have hn : 0 ≤ raised s a i z := Real.sqrt_nonneg _
  have hh : z i ≤ raised s a i z := by
    nlinarith [raised_sq (s := s) (a := a) (i := i) (z := z), le_max_left (0 : ℝ)
      (a - energy s z)]
  nlinarith [raised_sq (s := s) (a := a) (i := i) (z := z), (hz.1 i).1]

/-- Positive shells are retracts of their boxes with a common
displacement estimate. -/
def shellRetraction (hi : i ∈ s) (ha : a ≤ 1) : ControlledRetraction (shell s a) where
  carrier := box s
  convex := convex_box _
  closed := (isCompact_box _).isClosed
  subset := inter_subset_left
  r := raiseCoord s a i
  continuous := continuous_raiseCoord _ _ _
  mapsTo := fun _ hz ↦ raiseCoord_mem hi ha hz
  fixes := fun _ hz ↦ raiseCoord_fixes hz
  move := fun _ hz _ hy ↦ raiseCoord_move hz hy

end TopologyByExample.Banach.Pixley
