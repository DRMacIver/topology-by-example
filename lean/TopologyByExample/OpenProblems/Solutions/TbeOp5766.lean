/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ

/-!
# TBE-OP-5766: the telophase space has finitely many homeomorphism orbits

We prove `FrontierMined.PartialMatchTelophaseHasFinitelyManyOrbits`: every point of the telophase
space (the unit interval with its right endpoint doubled) lies in the homeomorphism orbit of the
left endpoint `0`, of the midpoint `1 / 2`, or of the first right endpoint. Exchanging the two
copies of the right endpoint is a homeomorphism. For `0 < x < 1`, the power map `t ↦ t ^ a` with
`a = log (1 / 2) / log x` is a homeomorphism of `[0, 1]` fixing `0` and `1` and sending `x` to
`1 / 2`; it induces a homeomorphism of the telophase space. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5766

open TopologyByExample TopologyByExample.OpenProblems Set WithOrigins

/-- Exchanging the two right endpoints of the telophase space. -/
private def swapEnds : Telophase ≃ₜ Telophase where
  toFun := Quotient.lift (s := WithOrigins.setoid unitInterval 1 Bool)
    (fun a ↦ mk a.2 (!a.1)) fun _ _ hab ↦ mk_eq_mk_iff.2 ⟨hab.1, fun hp ↦ by rw [hab.2 hp]⟩
  invFun := Quotient.lift (s := WithOrigins.setoid unitInterval 1 Bool)
    (fun a ↦ mk a.2 (!a.1)) fun _ _ hab ↦ mk_eq_mk_iff.2 ⟨hab.1, fun hp ↦ by rw [hab.2 hp]⟩
  left_inv r := by
    obtain ⟨x, i, rfl⟩ := exists_mk r
    change (mk x (!!i) : Telophase) = mk x i
    rw [Bool.not_not]
  right_inv r := by
    obtain ⟨x, i, rfl⟩ := exists_mk r
    change (mk x (!!i) : Telophase) = mk x i
    rw [Bool.not_not]
  continuous_toFun := continuous_iff.2 fun i ↦ continuous_chart (!i)
  continuous_invFun := continuous_iff.2 fun i ↦ continuous_chart (!i)

/-- The power map `t ↦ t ^ a` of `[0, 1]` for `a > 0`. -/
private noncomputable def powMap (a : ℝ) (ha : 0 < a) : unitInterval → unitInterval := fun t ↦
  ⟨(t : ℝ) ^ a, Real.rpow_nonneg t.property.1 a, Real.rpow_le_one t.property.1 t.property.2 ha.le⟩

private theorem continuous_powMap (a : ℝ) (ha : 0 < a) : Continuous (powMap a ha) :=
  (continuous_subtypeVal.rpow_const fun _ ↦ Or.inr ha.le).subtype_mk _

/-- The power map `t ↦ t ^ a` of `[0, 1]` for `a > 0`, as a homeomorphism. -/
private noncomputable def powHomeo (a : ℝ) (ha : 0 < a) : unitInterval ≃ₜ unitInterval where
  toFun := powMap a ha
  invFun := powMap a⁻¹ (inv_pos.2 ha)
  left_inv t := Subtype.ext (Real.rpow_rpow_inv t.property.1 ha.ne')
  right_inv t := Subtype.ext (Real.rpow_inv_rpow t.property.1 ha.ne')
  continuous_toFun := continuous_powMap a ha
  continuous_invFun := continuous_powMap a⁻¹ (inv_pos.2 ha)

/-- The midpoint of `[0, 1]`. -/
private noncomputable def half : unitInterval := ⟨1 / 2, by norm_num, by norm_num⟩

/-- TBE-OP-5766 holds: every point lies in the homeomorphism orbit of `0`, `1 / 2` or the first
right endpoint. -/
theorem proved : FrontierMined.PartialMatchTelophaseHasFinitelyManyOrbits := by
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.2
    ⟨{mk 0 false, mk half false, origin false}, by simp, fun q ↦ ?_⟩
  obtain ⟨x, i, rfl⟩ := exists_mk q
  by_cases hx1 : x = 1
  · subst hx1
    cases i
    · exact ⟨origin false, by simp, Homeomorph.refl _, rfl⟩
    · exact ⟨origin false, by simp, swapEnds, rfl⟩
  by_cases hx0 : x = 0
  · subst hx0
    exact ⟨mk 0 false, by simp, Homeomorph.refl _, mk_eq_mk_of_ne (by simp) false i⟩
  have hx0' : 0 < (x : ℝ) := lt_of_le_of_ne x.property.1 (fun h ↦ hx0 (Subtype.ext h.symm))
  have hx1' : (x : ℝ) < 1 := lt_of_le_of_ne x.property.2 (fun h ↦ hx1 (Subtype.ext h))
  have hlog : Real.log x < 0 := Real.log_neg hx0' hx1'
  set a := Real.log (1 / 2) / Real.log x with ha_def
  have ha : 0 < a := div_pos_of_neg_of_neg (Real.log_neg (by norm_num) (by norm_num)) hlog
  let e := powHomeo a ha
  have he1 : e 1 = 1 := Subtype.ext (Real.one_rpow a)
  have hex : e x = half := by
    refine Subtype.ext ?_
    change (x : ℝ) ^ a = 1 / 2
    rw [Real.rpow_def_of_pos hx0', ha_def, mul_div_cancel₀ _ hlog.ne,
      Real.exp_log (by norm_num)]
  have hes : e.symm 1 = 1 := by rw [e.symm_apply_eq, he1]
  refine ⟨mk half false, by simp, WithOrigins.congr e.symm hes, ?_⟩
  change (mk (e.symm half) false : Telophase) = mk x i
  rw [← hex, e.symm_apply_apply]
  exact mk_eq_mk_of_ne hx1 false i

end TopologyByExample.OpenProblems.Solutions.TbeOp5766
