/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinCone.DiskMotion
import TopologyByExample.Spaces.TwinCone.DiskDirection
import Mathlib.Analysis.Calculus.FDeriv.Comp

/-!
# Lifting a change of coordinates to the split disk

Normalize the transformed displacement to obtain each direction coordinate.
On a split fibre the chain rule cancels the derivative of the inverse.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinCone.Motion

open TopologyByExample.FilippovDiskConstructions

variable (m : Motion)

private theorem undo_deriv (z u : ℂ) :
    fderiv ℝ m.f.symm (m.f z) (fderiv ℝ m.f z u) = u := by
  have h : m.f.symm ∘ m.f = id := funext m.f.symm_apply_apply
  rw [← ContinuousLinearMap.comp_apply, ← fderiv_comp z (m.invDiff _) (m.diff _), h,
    fderiv_id]
  rfl

private theorem vector_ne (p : centres) (x : Disk) : m.vector p x ≠ 0 := by
  unfold vector
  split
  · intro h
    have e := m.undo_deriv p.val (x.val.2 p).val
    rw [h, map_zero] at e
    have hn := (x.val.2 p).property
    rw [Metric.mem_sphere, dist_zero_right, ← e, norm_zero] at hn
    exact zero_ne_one hn
  · rename_i h
    exact smul_ne_zero (inv_ne_zero (norm_ne_zero_iff.mpr (sub_ne_zero.mpr h)))
      (sub_ne_zero.mpr (m.f.injective.ne h))

/-- The normalized transformed displacement. -/
def dir (p : centres) (x : Disk) : S1 :=
  ⟨‖m.vector p x‖⁻¹ • m.vector p x, by
    rw [Metric.mem_sphere, dist_zero_right, norm_smul,
      Real.norm_of_nonneg (inv_nonneg.mpr (norm_nonneg _))]
    exact inv_mul_cancel₀ (norm_ne_zero_iff.mpr (m.vector_ne p x))⟩

private theorem normalize_smul {r : ℝ} (hr : 0 < r) (v : ℂ) :
    ‖r • v‖⁻¹ • (r • v) = ‖v‖⁻¹ • v := by
  rw [norm_smul, Real.norm_of_nonneg hr.le, mul_inv_rev, smul_smul,
    mul_assoc, inv_mul_cancel₀ hr.ne', mul_one]

private theorem dir_prop (p : centres) (x : Disk) :
    (‖m.f (proj x).val - m.f p.val‖ : ℂ) * (m.dir p x).val =
      m.f (proj x).val - m.f p.val := by
  by_cases h : (proj x).val = p.val
  · rw [h, sub_self, norm_zero, Complex.ofReal_zero, zero_mul]
  change _ * (‖m.vector p x‖⁻¹ • m.vector p x) = _
  rw [vector, ite_eq_right h, normalize_smul (inv_pos.mpr (norm_pos_iff.mpr (sub_ne_zero.mpr h))),
    ← Complex.real_smul, smul_smul, mul_inv_cancel₀ (norm_ne_zero_iff.mpr
      (sub_ne_zero.mpr (m.f.injective.ne h))), one_smul]

/-- The action on the points that are split. -/
def centreMap (p : centres) : centres := ⟨m.f p, (m.split p).mpr p.property⟩

private theorem centreMap_symm (p : centres) : m.symm.centreMap (m.centreMap p) = p :=
  Subtype.ext (m.f.symm_apply_apply p)

/-- Lift the motion, retaining the transformed approach direction over a split point. -/
def act (x : Disk) : Disk :=
  ⟨(⟨m.f (proj x).val, (m.disk _).mpr (proj x).property⟩,
    fun p ↦ m.dir (m.symm.centreMap p) x), fun p ↦ by
      have h := m.dir_prop (m.symm.centreMap p) x
      rw [show m.f (m.symm.centreMap p).val = p.val from m.f.apply_symm_apply p] at h
      exact h⟩

@[simp] theorem proj_act (x : Disk) : (proj (m.act x)).val = m.f (proj x).val := rfl

theorem act_fibre (x : Disk) (p : centres) (h : (proj x).val = p.val) :
    ((m.act x).val.2 (m.centreMap p)).val =
      ‖fderiv ℝ m.f p.val (x.val.2 p).val‖⁻¹ • fderiv ℝ m.f p.val (x.val.2 p).val := by
  change (m.dir (m.symm.centreMap (m.centreMap p)) x).val = _
  rw [centreMap_symm]
  simp only [dir, vector, ite_eq_left h]

theorem undo_act (x : Disk) : m.symm.act (m.act x) = x := by
  have hp : (proj (m.symm.act (m.act x))).val = (proj x).val :=
    m.f.symm_apply_apply _
  apply Subtype.ext
  refine Prod.ext (Subtype.ext hp) (funext fun p ↦ ?_)
  by_cases h : (proj x).val = p.val
  · have hv := m.vector_ne p x
    rw [vector, ite_eq_left h] at hv
    have e := m.symm.act_fibre (m.act x) (m.centreMap p) (congrArg m.f h)
    rw [centreMap_symm, m.act_fibre x p h, map_smul] at e
    apply Subtype.ext
    refine e.trans ?_
    rw [normalize_smul (inv_pos.mpr (norm_pos_iff.mpr hv))]
    change ‖fderiv ℝ m.f.symm (m.f p.val) (fderiv ℝ m.f p.val (x.val.2 p).val)‖⁻¹ •
      fderiv ℝ m.f.symm (m.f p.val) (fderiv ℝ m.f p.val (x.val.2 p).val) = _
    have hu := (x.val.2 p).property
    rw [Metric.mem_sphere, dist_zero_right] at hu
    rw [undo_deriv, hu, inv_one, one_smul]
  · refine (unitDir_eq_of_eq h ?_).trans (coord_eq_unitDir x p h).symm
    rw [← hp]
    exact (m.symm.act (m.act x)).property p

theorem continuous_act : Continuous m.act := by
  refine Continuous.subtype_mk (Continuous.prodMk
    ((m.f.continuous.comp (continuous_subtypeVal.comp continuous_proj)).subtype_mk _)
    (continuous_pi fun p ↦ ?_)) _
  have h := m.continuous_vector (m.symm.centreMap p)
  exact ((h.norm.inv₀ fun x ↦ norm_ne_zero_iff.mpr (m.vector_ne _ x)).smul h).subtype_mk _

/-- The motion lifted to the split disk. -/
def lift : Disk ≃ₜ Disk where
  toFun := m.act
  invFun := m.symm.act
  left_inv := m.undo_act
  right_inv := m.symm.undo_act
  continuous_toFun := m.continuous_act
  continuous_invFun := m.symm.continuous_act

end TopologyByExample.TwinCone.Motion
