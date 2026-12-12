/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Complex.UpperHalfPlane.ProperAction
public import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# The lifted angle of the automorphy factor

For a real matrix of determinant one, the bottom row gives a nowhere vanishing
affine function on the upper half-plane. Its ratio to the value at the imaginary
unit misses the negative real axis. A real lift at that base point therefore
extends uniquely, and the extensions obey the product identity.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Matrix Complex Set Topology
open scoped MatrixGroups UpperHalfPlane Real

/-- The automorphy factor on the upper half-plane. -/
def factor (g : SL(2, ℝ)) (z : ℍ) := UpperHalfPlane.denom g z

theorem factor_ne (g : SL(2, ℝ)) (z : ℍ) : factor g z ≠ 0 :=
  UpperHalfPlane.denom_ne_zero g z

theorem factor_mul (g h : SL(2, ℝ)) (z : ℍ) :
    factor (g * h) z = factor g (h • z) * factor h z := by
  unfold factor
  rw [UpperHalfPlane.coe_specialLinearGroup_apply]
  rw [map_mul]
  exact UpperHalfPlane.denom_cocycle g h z.im_ne_zero

@[simp] theorem factor_one (z : ℍ) : factor 1 z = 1 := by
  change UpperHalfPlane.denom 1 z = 1
  simp

theorem continuous_factor :
    Continuous (fun p : SL(2, ℝ) × ℍ ↦ factor p.1 p.2) := by
  change Continuous fun p : SL(2, ℝ) × ℍ ↦
    (p.1 1 0 : ℂ) * (p.2 : ℂ) + (p.1 1 1 : ℂ)
  fun_prop

local notation "ι" => UpperHalfPlane.I

/-- The quotient always lies in the domain of the continuous principal argument. -/
theorem factor_slit (g : SL(2, ℝ)) (z : ℍ) : factor g z / factor g ι ∈ slitPlane := by
  by_cases hc : g 1 0 = 0
  · have he : factor g z = factor g ι := by
      change (g 1 0 : ℂ) * z + (g 1 1 : ℂ) = (g 1 0 : ℂ) * (ι : ℂ) + (g 1 1 : ℂ)
      simp [hc]
    rw [he, div_self (factor_ne g _)]
    simp
  let w := factor g z / factor g ι
  have he : w * factor g ι = factor g z := div_mul_cancel₀ _ (factor_ne _ _)
  apply mem_slitPlane_iff.mpr
  change 0 < w.re ∨ w.im ≠ 0
  by_cases hi : w.im = 0
  · left
    have h := congrArg Complex.im he
    have hm (t : ℍ) : (factor g t).im = g 1 0 * t.im := by
      change ((g 1 0 : ℂ) * (t : ℂ) + (g 1 1 : ℂ)).im = _
      simp
    rw [mul_im, hm, hm, hi, zero_mul, add_zero, show UpperHalfPlane.I.im = 1 by simp] at h
    rw [mul_one, mul_comm] at h
    exact (mul_left_cancel₀ hc h).symm ▸ z.im_pos
  · exact Or.inr hi

theorem equal_lifts {X : Type} [TopologicalSpace X] [PreconnectedSpace X]
    {f g : X → ℝ} (hf : Continuous f) (hg : Continuous g)
    (he : ∀ x, (f x : Real.Angle) = (g x : Real.Angle))
    (x : X) (hx : f x = g x) (y : X) : f y = g y := by
  have hd : IsDiscrete (AddSubgroup.zmultiples (2 * π) : Set ℝ) :=
    isDiscrete_iff_discreteTopology.mpr (NormedSpace.discreteTopology_zmultiples _)
  have h := isPreconnected_univ.constant_of_mapsTo hd (hf.sub hg).continuousOn
    (fun z _ ↦ AddSubgroup.mem_zmultiples_iff.mpr
      (Real.Angle.coe_eq_zero_iff.mp (by rw [Pi.sub_apply, Real.Angle.coe_sub, he, sub_self])))
    (mem_univ y) (mem_univ x)
  exact sub_eq_zero.mp (h.trans (sub_eq_zero.mpr hx))

/-- A real angle above the value of the automorphy factor at the imaginary unit. -/
def Cover := {p : SL(2, ℝ) × ℝ // (p.2 : Real.Angle) = ((factor p.1 ι).arg : Real.Angle)}

namespace Cover

instance : TopologicalSpace Cover := inferInstanceAs (TopologicalSpace (Subtype _))
instance : T2Space Cover := inferInstanceAs (T2Space (Subtype _))

instance : LocallyCompactSpace Cover := by
  let _ : LocallyCompactSpace (Matrix (Fin 2) (Fin 2) ℝ) :=
    inferInstanceAs (LocallyCompactSpace (Fin 2 → Fin 2 → ℝ))
  have : LocallyCompactSpace SL(2, ℝ) :=
    SpecialLinearGroup.isClosedEmbedding_val.locallyCompactSpace
  apply IsClosed.locallyCompactSpace (s := {p : SL(2, ℝ) × ℝ |
    (p.2 : Real.Angle) = ((factor p.1 ι).arg : Real.Angle)})
  refine isClosed_eq (Real.Angle.continuous_coe.comp continuous_snd) ?_
  have hh : Continuous fun p : SL(2, ℝ) × ℝ ↦ factor p.1 ι :=
    continuous_factor.comp (continuous_fst.prodMk continuous_const)
  exact continuous_iff_continuousAt.mpr fun p ↦
    (continuousAt_arg_coe_angle (factor_ne p.1 ι)).comp
      (f := fun q : SL(2, ℝ) × ℝ ↦ factor q.1 ι) hh.continuousAt

/-- Projection to the matrix component. -/
def base (g : Cover) : SL(2, ℝ) := g.val.1
/-- Real angle over the imaginary unit. -/
def angle (g : Cover) : ℝ := g.val.2
/-- The continuous lift of the argument on the whole upper half-plane. -/
def lift (g : Cover) (z : ℍ) : ℝ := g.angle + (factor g.base z / factor g.base ι).arg

theorem base_angle (g : Cover) :
    (g.angle : Real.Angle) = ((factor g.base ι).arg : Real.Angle) := g.property

theorem lift_angle (g : Cover) (z : ℍ) :
    (g.lift z : Real.Angle) = ((factor g.base z).arg : Real.Angle) := by
  rw [lift, Real.Angle.coe_add, base_angle, arg_div_coe_angle (factor_ne _ _) (factor_ne _ _)]
  abel

theorem continuous_base : Continuous base :=
  continuous_fst.comp (continuous_subtypeVal (p := fun p : SL(2, ℝ) × ℝ ↦
    (p.2 : Real.Angle) = ((factor p.1 ι).arg : Real.Angle)))

theorem continuous_angle : Continuous angle :=
  continuous_snd.comp (continuous_subtypeVal (p := fun p : SL(2, ℝ) × ℝ ↦
    (p.2 : Real.Angle) = ((factor p.1 ι).arg : Real.Angle)))

theorem continuous_lift {X : Type} [TopologicalSpace X] {g : X → Cover} {z : X → ℍ}
    (hg : Continuous g) (hz : Continuous z) :
    Continuous fun x ↦ (g x).lift (z x) := by
  have hb := continuous_base.comp hg
  refine (continuous_angle.comp hg).add (continuousOn_arg.comp_continuous ?_ ?_)
  · exact (continuous_factor.comp (hb.prodMk hz)).div
      (continuous_factor.comp (hb.prodMk continuous_const)) (fun _ ↦ factor_ne _ _)
  · exact fun _ ↦ factor_slit _ _

@[simp] theorem lift_I (g : Cover) : g.lift ι = g.angle := by
  simp [lift, div_self (factor_ne _ _)]

@[ext] theorem ext {g h : Cover} (hb : g.base = h.base) (ha : g.angle = h.angle) :
    g = h := Subtype.ext (Prod.ext hb ha)

instance : One Cover := ⟨⟨(1, 0), by simp⟩⟩

instance : Mul Cover where
  mul g h := ⟨(g.base * h.base, g.lift (h.base • ι) + h.angle), by
    dsimp only
    rw [Real.Angle.coe_add, lift_angle, base_angle, factor_mul,
      arg_mul_coe_angle (factor_ne _ _) (factor_ne _ _)]⟩

@[simp] theorem base_mul (g h : Cover) : (g * h).base = g.base * h.base := rfl
@[simp] theorem angle_mul (g h : Cover) :
    (g * h).angle = g.lift (h.base • ι) + h.angle := rfl
@[simp] theorem base_one : (1 : Cover).base = 1 := rfl
@[simp] theorem angle_one : (1 : Cover).angle = 0 := rfl
@[simp] theorem lift_one (z : ℍ) : (1 : Cover).lift z = 0 := by simp [lift]

theorem lift_mul (g h : Cover) (z : ℍ) :
    (g * h).lift z = g.lift (h.base • z) + h.lift z := by
  refine equal_lifts (f := (g * h).lift) (g := fun w ↦ g.lift (h.base • w) + h.lift w)
    (continuous_lift continuous_const continuous_id)
    ((continuous_lift continuous_const (continuous_const.smul continuous_id)).add
      (continuous_lift continuous_const continuous_id)) ?_ ι (by simp) z
  intro w
  rw [Real.Angle.coe_add, lift_angle, lift_angle, lift_angle, base_mul, factor_mul,
    arg_mul_coe_angle (factor_ne _ _) (factor_ne _ _)]

instance : Inv Cover where
  inv g := ⟨(g.base⁻¹, -g.lift (g.base⁻¹ • ι)), by
    dsimp only
    have h := factor_mul g.base g.base⁻¹ ι
    rw [mul_inv_cancel, factor_one] at h
    have e := congrArg (fun z : ℂ ↦ (z.arg : Real.Angle)) h
    simp only [arg_one, Real.Angle.coe_zero, arg_mul_coe_angle (factor_ne _ _) (factor_ne _ _)] at e
    rw [Real.Angle.coe_neg, lift_angle, eq_comm, eq_neg_iff_add_eq_zero, add_comm]
    exact e.symm⟩

@[simp] theorem base_inv (g : Cover) : (g⁻¹).base = g.base⁻¹ := rfl
@[simp] theorem angle_inv (g : Cover) : (g⁻¹).angle = -g.lift (g.base⁻¹ • ι) := rfl

instance : Group Cover where
  mul_assoc g h k := by ext <;> simp [lift_mul, mul_smul, mul_assoc, add_assoc]
  one_mul g := by ext <;> simp
  mul_one g := by ext <;> simp
  inv_mul_cancel g := by
    have hh : g * g⁻¹ = 1 := by ext <;> simp
    have hl := lift_mul g g⁻¹ (g.base • ι)
    rw [hh, lift_one, base_inv, inv_smul_smul, lift_I] at hl
    exact ext (inv_mul_cancel _) ((add_comm _ _).trans hl.symm)

theorem continuous_pair {X : Type} [TopologicalSpace X] {g : X → Cover}
    (hb : Continuous fun x ↦ (g x).base) (ha : Continuous fun x ↦ (g x).angle) :
    Continuous g := (hb.prodMk ha).subtype_mk (fun x ↦ (g x).property)

instance : IsTopologicalGroup Cover where
  continuous_mul := by
    apply continuous_pair
    · exact (continuous_base.comp continuous_fst).mul (continuous_base.comp continuous_snd)
    · exact (continuous_lift continuous_fst
        ((continuous_base.comp continuous_snd).smul continuous_const)).add
          (continuous_angle.comp continuous_snd)
  continuous_inv := by
    apply continuous_pair
    · exact continuous_base.inv
    · exact (continuous_lift continuous_id
        (continuous_base.inv.smul continuous_const)).neg

end Cover

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
