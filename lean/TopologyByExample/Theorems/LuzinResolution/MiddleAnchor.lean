/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.MiddleCone
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith

/-!
# Raising points into the parabolic region

The rise time is a continuous function of the point. At the
prescribed anchor it never raises the height above the anchor.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Midpoint

namespace Pointed

open scoped unitInterval

variable {E : Set ℝ}

/-- Half the larger horizontal difference between two points, a number in `[0,1]`. -/
noncomputable def radius (q p : Space E) :=
  max |t p - t q| |u p - u q| / 2

theorem radius_bound (q p : Space E) : radius q p ≤ 1 := by
  rw [radius, div_le_iff₀ (by norm_num : (0 : ℝ) < 2)]
  apply max_le
  · rw [abs_le]
    constructor <;> linarith [(abs_le.mp (abs_t p)).1, (abs_le.mp (abs_t p)).2,
            (abs_le.mp (abs_t q)).1, (abs_le.mp (abs_t q)).2]
  have hp := (abs_u p).trans (le_v p)
  have hq := (abs_u q).trans (le_v q)
  rw [abs_le]
  constructor <;> linarith [(abs_le.mp hp).1, (abs_le.mp hp).2, (abs_le.mp hq).1,
    (abs_le.mp hq).2]

/-- How far `p` is raised: the height reached is at least that of `q` and at
least the square root of the radius. -/
noncomputable def duration (q p : Space E) : I :=
  ⟨√(max (v q) (√(radius q p))), Real.sqrt_nonneg _, Real.sqrt_le_one.mpr
    (max_le (le_v q) (Real.sqrt_le_one.mpr (radius_bound q p)))⟩

private theorem duration_sq (q p : Space E) :
    (duration q p : ℝ) ^ 2 = max (v q) (√(radius q p)) :=
  Real.sq_sqrt ((nonneg_v q).trans (le_max_left _ _))

theorem continuous_duration (q : Space E) : Continuous (duration q) := by
  unfold duration radius
  fun_prop

/-- Raise each point vertically for its own duration. -/
noncomputable def lift (q : Section E) (a : I × Section E) : Section E :=
  ⟨(zero E).push (a.1 * duration q.val a.2.val) a.2.val, push_mem _ _⟩

theorem continuous_lift (q : Section E) : Continuous (lift q) :=
  ((continuous_push E).comp ((continuous_fst.mul
    ((continuous_duration q.val).comp (continuous_subtypeVal.comp continuous_snd))).prodMk
      continuous_snd)).subtype_mk _

theorem lift_zero (q p : Section E) : lift q (0, p) = p := by
  apply Subtype.ext
  change (zero E).push (0 * _) p.val = p.val
  rw [zero_mul, Correction.push_zero]

theorem lift_fixed (q : Section E) (s : I) : lift q (s, q) = q := by
  apply separate
  refine Prod.ext ((zero E).t_push _ _) (Prod.ext (u_zero _ _) ?_)
  change v ((zero E).push (s * duration q.val q.val) q.val) = v q.val
  rw [height, max_eq_left]
  have ht : ((s * duration q.val q.val : I) : ℝ) ≤ duration q.val q.val :=
    unitInterval.mul_le_right
  apply (pow_le_pow_left₀ (s * duration q.val q.val : I).property.1 ht 2).trans
  rw [duration_sq]
  simp [radius, nonneg_v q.val]

theorem near (q p : Section E) : Near q.val (lift q (1, p)).val := by
  change Near q.val ((zero E).push (1 * duration q.val p.val) p.val)
  rw [one_mul, Near, height, duration_sq, (zero E).t_push, u_zero]
  let H := max (v p.val) (max (v q.val) (√(radius q.val p.val)))
  have hr : 0 ≤ radius q.val p.val :=
    div_nonneg ((abs_nonneg _).trans (le_max_left _ _)) (by norm_num)
  have hh : √(radius q.val p.val) ≤ H := (le_max_right _ _).trans (le_max_right _ _)
  have hd := pow_le_pow_left₀ (Real.sqrt_nonneg _) hh 2
  rw [Real.sq_sqrt hr, radius] at hd
  refine ⟨(le_max_left _ _).trans (le_max_right _ _), ?_⟩
  exact max_le_iff.mp (by linarith)

end Pointed

end Midpoint

end TopologyByExample.LuzinResolution
