/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Graph.Crossing
import Mathlib.Analysis.Convex.Basic

/-!
# Fixed points of the two crossings

Between the first model and the constant part the map moves strictly
to the right. It moves strictly to the left before the first model and
after the constant crossing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Crossing

variable (A : Crossing)

private theorem product {x y : ℝ} (hx : x ∈ I) (hy : y ∈ I) : x * y ∈ I :=
  ⟨mul_nonneg hx.1 hy.1, (mul_le_of_le_one_left hy.1 hx.2).trans hy.2⟩

theorem profile_mem (t : ℝ) : A.profile t ∈ I := by
  have h : A.rise t ∈ I := by
    let u := ramp A.r (A.path 1) t
    have hu : 1 - (u : ℝ) ∈ I := ⟨sub_nonneg.mpr u.property.2, sub_le_self _ u.property.1⟩
    exact convex_Icc (0 : ℝ) 1
      (product (ramp (A.path 0) A.l t).property (Ioo_subset_Icc_self (A.inside (ramp A.l A.r t))))
      (show A.q ∈ I from ⟨A.qpos.le, A.last⟩) hu.1 u.property.1 (sub_add_cancel _ _)
  exact product (show 1 - (ramp A.s A.c t : ℝ) ∈ I from
    ⟨sub_nonneg.mpr (ramp A.s A.c t).property.2,
      sub_le_self _ (ramp A.s A.c t).property.1⟩) h

theorem profile_middle {t : ℝ} (ht : t ∈ Icc A.l A.r) :
    A.profile t = A.path (clamp (A.coord t)) := by
  rw [A.profile_start (ht.2.trans (A.right.trans (A.next.trans A.flat)).le)]
  change A.rise t = A.path (ramp A.l A.r t)
  simp [rise, ramp_zero A.right ht.2, ramp_one A.left ht.1]

theorem profile_before {t : ℝ} (ht : 0 < t) (hl : t ≤ A.l) : A.profile t < t := by
  by_cases h : t ≤ A.path 0
  · rw [A.profile_off (fun he ↦ h.not_gt he.1)]
    exact ht
  rw [A.profile_start (hl.trans (A.width.trans (A.right.trans (A.next.trans A.flat))).le)]
  simp only [rise, ContinuousMap.coe_mk, ramp_zero A.width hl,
    ramp_zero A.right (hl.trans A.width.le), show ((0 : I) : ℝ) = 0 from rfl, sub_zero,
    one_mul, zero_mul, add_zero]
  exact (mul_le_of_le_one_left A.pos.le
    (ramp (A.path 0) A.l t).property.2).trans_lt (not_le.mp h)

theorem profile_between {t : ℝ} (hr : A.r ≤ t) (ht : t < A.path 1) : t < A.profile t := by
  rw [A.profile_start (ht.trans (A.next.trans A.flat)).le]
  simp only [rise, ContinuousMap.coe_mk, ramp_one A.width hr,
    ramp_one A.left (A.width.le.trans hr), show ((1 : I) : ℝ) = 1 from rfl, one_mul]
  linarith [mul_nonneg (ramp A.r (A.path 1) t).property.1 (sub_nonneg.mpr A.next.le)]

theorem profile_fixed {t : ℝ} (ht : 0 < t) (he : A.profile t = t) :
    t ∈ A.model.locus ∨ t = A.q := by
  by_cases hr : A.r ≤ t
  · by_cases h : t < A.path 1
    · exact ((A.profile_between hr h).ne he.symm).elim
    by_cases hs : t ≤ A.s
    · rw [A.profile_start hs, A.rise_end (not_lt.mp h)] at he
      exact Or.inr he.symm
    have hle : A.profile t ≤ A.q := by
      change (1 - (ramp A.s A.c t : ℝ)) * A.rise t ≤ _
      rw [A.rise_end (not_lt.mp h)]
      exact mul_le_of_le_one_left A.qpos.le (sub_le_self _ (ramp A.s A.c t).property.1)
    exact ((A.flat.trans (not_le.mp hs)).not_ge (he ▸ hle)).elim
  have hl : A.l < t := lt_of_not_ge fun h ↦ (A.profile_before ht h).ne he
  have hr' := not_le.mp hr
  have hm : A.coord t ∈ I := ⟨div_nonneg (sub_nonneg.mpr hl.le) (sub_nonneg.mpr A.width.le),
    (div_le_one (sub_pos.mpr A.width)).mpr (sub_le_sub_right hr'.le _)⟩
  rw [A.profile_middle ⟨hl.le, hr'.le⟩] at he
  have he' : A.path ⟨A.coord t, hm⟩ = t := by
    rwa [← clamp_val ⟨A.coord t, hm⟩]
  exact Or.inl ⟨⟨A.coord t, hm⟩, congrArg A.coord he', he'⟩

end TopologyByExample.FixedPointIndex.Crossing
