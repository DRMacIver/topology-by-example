/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.DirectionBall
import Mathlib.Topology.Order.IntermediateValue

/-!
# Radial extension of a conical filling

The unit section of one cone parametrizes the closed unit ball of another.
Extend the parametrization at every radius. The image and the radius
together determine the original point, even at the apex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Filter

namespace TopologyByExample.PL.Directions

variable {P : Type*} [PartialOrder P] [Fintype P] {s t : Set P}

/-- Extend disk coordinates homogeneously. -/
def radial (e : level s ≃ₜ ball t) (x : Directions s) : Directions t :=
  if h : 0 < x.mass then (e (x.project h)).val.scale x.mass h.le else 0

variable (e : level s ≃ₜ ball t)

@[simp]
theorem radial_zero : radial e 0 = 0 := by simp [radial]

theorem radial_of_pos (x : Directions s) (h : 0 < x.mass) :
    radial e x = (e (x.project h)).val.scale x.mass h.le := dite_eq_left h

theorem radial_mass_le (x : Directions s) : (radial e x).mass ≤ x.mass := by
  rcases x.mass_nonneg.eq_or_lt with h | h
  · simp [mass_eq_zero.mp h.symm]
  rw [radial_of_pos e x h, mass_scale]
  exact mul_le_of_le_one_right h.le (e (x.project h)).property

theorem radial_scale (x : level s) {a : ℝ} (ha : 0 ≤ a) :
    radial e (x.val.scale a ha) = (e x).val.scale a ha := by
  rcases ha.eq_or_lt with rfl | h
  · simp
  have hm : (x.val.scale a ha).mass = a := by rw [mass_scale, level_mass, mul_one]
  have hp : 0 < (x.val.scale a ha).mass := h.trans_eq hm.symm
  rw [radial_of_pos e _ hp, project_scale x h hp]
  ext i
  rw [scale_wt, scale_wt, hm]

theorem radial_inj {x y : Directions s} (hm : x.mass = y.mass) (he : radial e x = radial e y) :
    x = y := by
  rcases x.mass_nonneg.eq_or_lt with h | hx
  · rw [mass_eq_zero.mp h.symm, mass_eq_zero.mp (h.trans hm).symm]
  have hy := hx.trans_eq hm
  rw [radial_of_pos e x hx, radial_of_pos e y hy] at he
  have hp : x.project hx = y.project hy := by
    apply e.injective
    refine Subtype.ext (ext fun i ↦ ?_)
    have he' := congrArg (fun z ↦ wt z i) he
    dsimp only [scale_wt] at he'
    rw [← hm] at he'
    exact mul_left_cancel₀ hx.ne' he'
  ext i
  have h' := congrArg (fun z : level s ↦ z.val.wt i) hp
  dsimp only [project_wt] at h'
  rw [← hm] at h'
  exact mul_left_cancel₀ (inv_ne_zero hx.ne') h'

theorem radial_onto (z : Directions t) {r : ℝ} (h : z.mass ≤ r) :
    ∃ x, x.mass = r ∧ radial e x = z := by
  rcases (z.mass_nonneg.trans h).eq_or_lt with hz | hr
  · rw [mass_eq_zero.mp (le_antisymm (h.trans_eq hz.symm) z.mass_nonneg)]
    exact ⟨0, mass_zero.trans hz, radial_zero e⟩
  let v := z.scale r⁻¹ (inv_pos.mpr hr).le
  have hv : v ∈ ball t := by
    change v.mass ≤ 1
    rw [show v.mass = _ from mass_scale ..]
    exact (inv_mul_le_iff₀ hr).mpr (by simpa using h)
  let w := e.symm ⟨v, hv⟩
  refine ⟨w.val.scale r hr.le, by rw [mass_scale, level_mass, mul_one], ?_⟩
  rw [radial_scale, show e w = _ from e.apply_symm_apply _]
  ext i
  exact mul_inv_cancel_left₀ hr.ne' _

theorem radial_on_base (he : ∀ x ∈ part s t, ∀ i, (e x).val.wt i = x.val.wt i)
    {x : Directions s} (hx : x.Over t) (i : P) : (radial e x).wt i = x.wt i := by
  rcases x.mass_nonneg.eq_or_lt with hz | h
  · simp [mass_eq_zero.mp hz.symm]
  have hp : x.project h ∈ part s t := by
    intro j hj
    rw [project_wt] at hj
    exact hx (pos_of_mul_pos_right hj (inv_pos.mpr h).le)
  rw [radial_of_pos e _ h, scale_wt, he _ hp, project_wt, mul_inv_cancel_left₀ h.ne']

theorem continuous_radial : Continuous (radial e) := by
  let U := {x : Directions s | 0 < x.mass}
  have hu : IsOpen U := isOpen_lt continuous_const continuous_mass
  have hc : ContinuousOn (radial e) U := by
    rw [continuousOn_iff_continuous_domRestrict]
    have hp : Continuous (fun x : U ↦ x.val.project x.property) :=
      continuous_project continuous_subtypeVal _
    refine (continuous_scale (continuous_mass.comp continuous_subtypeVal)
      (continuous_subtypeVal.comp (e.continuous.comp hp))
      (fun x : U ↦ x.val.mass_nonneg)).congr fun x ↦ ?_
    exact (radial_of_pos e x.val x.property).symm
  refine continuous_of_wt fun i ↦ continuous_iff_continuousAt.mpr fun x ↦ ?_
  rcases x.mass_nonneg.eq_or_lt with hz | h
  · rw [mass_eq_zero.mp hz.symm]
    unfold ContinuousAt
    simp only [radial_zero, zero_wt]
    have hm : Tendsto (mass : Directions s → ℝ) (𝓝 0) (𝓝 0) := by
      simpa only [mass_zero] using (continuous_mass.tendsto (0 : Directions s))
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hm
      (fun y ↦ (radial e y).nonneg i)
      (fun y ↦ ((radial e y).wt_le_mass i).trans (radial_mass_le e y))
  · exact (continuous_wt i).continuousAt.comp (hc.continuousAt (hu.mem_nhds h))

end TopologyByExample.PL.Directions
