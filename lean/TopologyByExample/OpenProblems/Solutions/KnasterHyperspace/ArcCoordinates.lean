/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.CircleArcs

/-!
# Coordinates for an oriented circle arc

The disk parametrization recovers the complementary length of an arc and, away from the full
circle, its initial point.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology
open TopologyByExample.OpenProblems
namespace TopologyByExample.OpenProblems.Solutions.Knaster54

noncomputable section
@[simp] theorem homeoSameFibers_apply {P A B : Type*} [TopologicalSpace P] [TopologicalSpace A]
    [TopologicalSpace B] {f : P → A} {g : P → B} (hf : IsQuotientMap f)
    (hg : IsQuotientMap g) (h : ∀ p q, f p = f q ↔ g p = g q) (p : P) :
    homeoSameFibers hf hg h (f p) = g p :=
  (h _ _).mp (hf.surjective (f p)).choose_spec
@[simp] theorem disk_param (p : Params) : circleHypDisk (param p) = diskParam p := by
  unfold circleHypDisk
  apply homeoSameFibers_apply
/-- The radius of the disk point representing a circle subcontinuum. It vanishes precisely for
the whole circle. -/
def arcRadius (A : SubcontinuaHyperspace C) : unitInterval :=
  ⟨‖(circleHypDisk A : ℂ)‖, norm_nonneg _, by
      simpa only [Metric.mem_closedBall, dist_zero_right] using (circleHypDisk A).property⟩
theorem arcRadius_cont : Continuous arcRadius :=
  (continuous_subtypeVal.comp circleHypDisk.continuous).norm.subtype_mk _
@[simp] theorem arcRadius_param (p : Params) : (arcRadius (param p) : ℝ) = 1 - p.2 := by
  change ‖(circleHypDisk (param p) : ℂ)‖ = _
  rw [disk_param, norm_diskParam, rad]
/-- The unit complex number in the direction of the disk point representing a proper arc. -/
def arcDir (A : SubcontinuaHyperspace C) (h : arcRadius A ≠ 0) : Circle :=
  let z : ℂ := circleHypDisk A
  ⟨‖z‖⁻¹ • z, by
    change ‖z‖⁻¹ • z ∈ Metric.sphere 0 1
    rw [mem_sphere_zero_iff_norm, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
    exact inv_mul_cancel₀ (fun hh => h (Subtype.ext hh))⟩
/-- The starting angle, in turns, of the positively oriented proper arc representing the
subcontinuum. -/
def arcStart (A : SubcontinuaHyperspace C) (h : arcRadius A ≠ 0) : C := angHomeo.symm (arcDir A h)
theorem arcStart_cont : Continuous (fun x : {A : SubcontinuaHyperspace C // arcRadius A ≠ 0} =>
    arcStart x.val x.property) := by
  apply angHomeo.symm.continuous.comp
  apply Continuous.subtype_mk
  have hz := continuous_subtypeVal.comp (circleHypDisk.continuous.comp
    (continuous_subtypeVal (p := fun A => arcRadius A ≠ 0)))
  exact (hz.norm.inv₀ (fun x hh => x.property (Subtype.ext hh))).smul hz
theorem arcStart_param (p : Params) (h : arcRadius (param p) ≠ 0) :
    arcStart (param p) h = p.1 := by
  have hz : rad p ≠ 0 := fun hh => h (Subtype.ext ((arcRadius_param p).trans hh))
  apply angHomeo.injective
  rw [arcStart, angHomeo.apply_symm_apply]
  apply Subtype.ext
  change ‖(circleHypDisk (param p) : ℂ)‖⁻¹ • (circleHypDisk (param p) : ℂ) = _
  rw [disk_param, norm_diskParam]
  change (rad p)⁻¹ • (rad p • (angHomeo p.1 : ℂ)) = _
  rw [smul_smul, inv_mul_cancel₀ hz, one_smul]
theorem radius_zero_iff (A : SubcontinuaHyperspace C) : arcRadius A = 0 ↔ A.val.val = univ := by
  obtain ⟨⟨a, t⟩, rfl⟩ := param_surj A
  induction a using QuotientAddGroup.induction_on with | _ a =>
  have hr := arcRadius_param ((a : C), t)
  change (arcRadius (param ((a : C), t)) : ℝ) = 1 - (t : ℝ) at hr
  constructor
  · intro he
    rw [he] at hr
    change 0 = 1 - (t : ℝ) at hr
    have h : t = 1 := Subtype.ext (by change (t : ℝ) = 1; linarith)
    subst t
    exact param_full a
  · intro he
    have h : param ((a : C), t) = param ((a : C), 1) :=
        Subtype.ext (Subtype.ext (he.trans (param_full a).symm))
    have ht : t = 1 := by
      rcases (param_fibers ..).mp h with h|h
      · exact congrArg Prod.snd h
      · exact h.1
    exact Subtype.ext (by simpa only [ht, Set.Icc.coe_one, sub_self, Set.Icc.coe_zero] using hr)

end
end TopologyByExample.OpenProblems.Solutions.Knaster54
