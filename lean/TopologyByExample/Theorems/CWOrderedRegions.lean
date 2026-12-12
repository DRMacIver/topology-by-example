/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.ClosedRealRayProperties
public import TopologyByExample.Spaces.HyperbolicRegionProperties
public import TopologyByExample.Theorems.BinaryCW

/-!
# CW structures on the closed ray sum and the hyperbolic region

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CWComplexes

open CWManifolds

/-- The closed rays and the interval carry their usual subdivisions. -/
theorem closedRealRaySums_cw : CWComplexSpace ClosedRealRaySums.Space :=
  sum_cwComplexSpace_iff.mpr
    ⟨sum_cwComplexSpace_iff.mpr ⟨ici_cwComplexSpace, unitInterval_cwComplexSpace⟩,
      ici_cwComplexSpace⟩

private noncomputable def puncturedLine : (ℝ ⊕ ℝ) ≃ₜ {x : ℝ | x ≠ 0} where
  toFun := Sum.elim (fun x ↦ ⟨Real.exp x, (Real.exp_pos x).ne'⟩)
    (fun x ↦ ⟨-Real.exp x, neg_ne_zero.mpr (Real.exp_pos x).ne'⟩)
  invFun x := if 0 < x.val then Sum.inl (Real.log x.val) else Sum.inr (Real.log (-x.val))
  left_inv := by
    rintro (x|x)
    · simp [Real.exp_pos]
    simp [not_lt.mpr (neg_nonpos.mpr (Real.exp_pos x).le)]
  right_inv := by
    intro x
    apply Subtype.ext
    dsimp only
    split
    · rename_i hx; exact Real.exp_log hx
    rename_i hx
    have h : 0 < -x.val := neg_pos.mpr (lt_of_le_of_ne (not_lt.mp hx) x.property)
    simp only [Sum.elim_inr, Real.exp_log h, neg_neg]
  continuous_toFun := (Real.continuous_exp.subtype_mk _).sumElim
    (Real.continuous_exp.neg.subtype_mk _)
  continuous_invFun := by
    rw [continuous_iff_continuousAt]
    intro x
    rcases lt_or_gt_of_ne x.property with hx | hx
    · have h := (Real.continuousAt_log (neg_ne_zero.mpr x.property)).comp
        (f := fun y : {x : ℝ | x ≠ 0} ↦ -y.val)
        (continuous_subtypeVal.neg.continuousAt (x := x))
      apply (continuous_inr.continuousAt.comp h).congr
      filter_upwards [continuous_subtypeVal.continuousAt.eventually
        (gt_mem_nhds hx)] with y hy
      exact (ite_eq_right (not_lt.mpr (le_of_lt hy))).symm
    have h := (Real.continuousAt_log x.property).comp
      (continuous_subtypeVal.continuousAt (x := x))
    apply (continuous_inl.continuousAt.comp h).congr
    filter_upwards [continuous_subtypeVal.continuousAt.eventually
      (lt_mem_nhds hx)] with y hy
    exact (ite_eq_left hy).symm

private noncomputable def shiftRay : Ici (0 : ℝ) ≃ₜ Ici (1 : ℝ) where
  toFun x := ⟨x.val + 1, le_add_of_nonneg_left x.property⟩
  invFun x := ⟨x.val - 1, sub_nonneg.mpr x.property⟩
  left_inv _ := Subtype.ext (add_sub_cancel_right _ _)
  right_inv _ := Subtype.ext (sub_add_cancel _ _)
  continuous_toFun := (continuous_subtypeVal.add continuous_const).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.sub continuous_const).subtype_mk _

/-- Straightening the hyperbolas gives two copies of a closed half-plane. -/
theorem hyperbolicRegion_cw : CWComplexSpace HyperbolicRegion := by
  have : CWComplexSpace (ℝ ⊕ ℝ) := sum_cwComplexSpace_iff.mpr
    ⟨realLine_cwComplexSpace, realLine_cwComplexSpace⟩
  have := ici_cwComplexSpace
  have : CWComplexSpace ((ℝ ⊕ ℝ) × Ici (0 : ℝ)) := prod_cwComplex_of_locallyCompact_left
  exact cwComplexSpace_of_homeomorph ((puncturedLine.prodCongr shiftRay).trans
    HyperbolicRegion.productHomeomorph.symm)

end TopologyByExample.CWComplexes
