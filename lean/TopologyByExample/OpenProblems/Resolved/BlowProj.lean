/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlowCells

/-!
# Projective space without a point

The complement of a point in complex projective space contracts to a hyperplane, and the
complement of the origin in complex coordinate space contracts to a sphere.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Metric Projectivization unitInterval
open scoped LinearAlgebra.Projectivization

namespace TopologyByExample.OpenProblems.Resolved.BlowUp

/-- The complement of the origin contracts to the sphere. -/
def puncturedEquiv (n : ℕ) :
    ContinuousMap.HomotopyEquiv ({0}ᶜ : Set (E n)) (sphere (0 : E n) 1) := by
  have hv (v : ({0}ᶜ : Set (E n))) : 0 < ‖v.val‖ := norm_pos_iff.mpr v.property
  have hc : Continuous fun v : ({0}ᶜ : Set (E n)) ↦ ‖v.val‖⁻¹ :=
    continuous_subtypeVal.norm.inv₀ fun v ↦ (hv v).ne'
  let f : C(({0}ᶜ : Set (E n)), sphere (0 : E n) 1) :=
    ⟨fun v ↦ ⟨‖v.val‖⁻¹ • v.val, mem_sphere_zero_iff_norm.mpr (by
      rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (hv v).ne'])⟩,
      (hc.smul continuous_subtypeVal).subtype_mk _⟩
  let g : C(sphere (0 : E n) 1, ({0}ᶜ : Set (E n))) :=
    ⟨fun u ↦ ⟨u.val, norm_ne_zero_iff.mp
      ((mem_sphere_zero_iff_norm.mp u.property).trans_ne one_ne_zero)⟩,
      continuous_subtypeVal.subtype_mk _⟩
  refine ⟨f, g, ⟨⟨⟨fun p ↦ ⟨((1 - p.1.val) * ‖p.2.val‖⁻¹ + p.1.val) • p.2.val, ?_⟩, ?_⟩,
    fun v ↦ ?_, fun v ↦ ?_⟩⟩, ?_⟩
  · refine smul_ne_zero ?_ p.2.property
    have h1 := p.1.property.1
    have h2 := p.1.property.2
    have h3 := inv_pos.mpr (hv p.2)
    rcases h1.lt_or_eq with h | h
    · have : 0 ≤ (1 - p.1.val) * ‖p.2.val‖⁻¹ := mul_nonneg (by linarith) h3.le
      positivity
    · rw [← h, sub_zero, one_mul, add_zero]
      exact h3.ne'
  · refine Continuous.subtype_mk ?_ _
    have h1 : Continuous fun p : I × ({0}ᶜ : Set (E n)) ↦ p.1.val :=
      continuous_subtypeVal.comp continuous_fst
    exact (((continuous_const.sub h1).mul (hc.comp continuous_snd)).add h1).smul
      (continuous_subtypeVal.comp continuous_snd)
  · apply Subtype.ext
    simp [f, g]
  · apply Subtype.ext
    simp
  · have : f.comp g = ContinuousMap.id _ := by
      ext1 u
      apply Subtype.ext
      change ‖u.val‖⁻¹ • u.val = u.val
      rw [mem_sphere_zero_iff_norm.mp u.property, inv_one, one_smul]
    rw [this]

/-- The sphere of complex coordinate space is a round sphere. -/
def roundSphere (m : ℕ) : sphere (0 : E (m + 1)) 1 ≃ₜ EuclSphere (2 * m + 1) :=
  sphereHomeo ((realCoordinates (m + 1)).trans
    (EuclideanSpace.equiv (Fin (2 * m + 1 + 1)) ℝ).symm)

variable {m : ℕ}

theorem mk_eq_origin {w : Fin (m + 1 + 1) → ℂ} (hw : w ≠ 0) :
    mk ℂ w hw = origin (m + 1) ↔ Fin.tail w = 0 := by
  have h : mk ℂ w hw = mk ℂ (vec (w 0) (Fin.tail w)) (by rwa [vec_eta]) := by
    congr 1
    exact (vec_eta w).symm
  rw [h]
  refine (mk_vec_eq_iff _ _).trans ⟨?_, fun h0 ↦ ⟨w 0, by rw [mul_one], by rw [h0, smul_zero]⟩⟩
  rintro ⟨c, -, h2⟩
  rw [← h2, smul_zero]

theorem tail_ne (y : ({origin (m + 1)}ᶜ : Set (CP (m + 1)))) : Fin.tail y.val.rep ≠ 0 := by
  intro h
  refine y.property ?_
  change y.val = origin (m + 1)
  rw [← y.val.mk_rep]
  exact (mk_eq_origin _).mpr h

/-- Shrink the leading coordinate of a line. -/
def shrink (p : I × ({origin (m + 1)}ᶜ : Set (CP (m + 1)))) :
    ({origin (m + 1)}ᶜ : Set (CP (m + 1))) :=
  ⟨mk ℂ (vec (p.1.val * p.2.val.rep 0) (Fin.tail p.2.val.rep)) (vec_ne (Or.inr (tail_ne p.2))),
    fun h ↦ tail_ne p.2 ((mk_eq_origin (vec_ne (Or.inr (tail_ne p.2)))).mp h)⟩

/-- Forget the leading coordinate of a line. -/
def retract (y : ({origin (m + 1)}ᶜ : Set (CP (m + 1)))) : CP m :=
  mk ℂ (Fin.tail y.val.rep) (tail_ne y)

/-- Adjoin the leading coordinate zero. -/
def flat (y : CP m) : ({origin (m + 1)}ᶜ : Set (CP (m + 1))) :=
  ⟨mk ℂ (vec 0 y.rep) (vec_ne (Or.inr y.rep_ne_zero)),
    fun h ↦ y.rep_ne_zero ((mk_eq_origin _).mp h)⟩

/-- The vectors which are not on the line of the origin. -/
abbrev Off (m : ℕ) : Type :=
  Projectivization.mk' ℂ ⁻¹' ({origin (m + 1)}ᶜ : Set (CP (m + 1)))

/-- The class of a vector. -/
def cls (w : Off m) : ({origin (m + 1)}ᶜ : Set (CP (m + 1))) :=
  ⟨Projectivization.mk' ℂ w.val, w.property⟩

theorem cls_quotient : IsOpenQuotientMap (cls (m := m)) :=
  (Projectivization.isOpenQuotientMap_mk' (K := ℂ) (V := Fin (m + 1 + 1) → ℂ)).restrictPreimage _

theorem off_tail (w : Off m) : Fin.tail w.val.val ≠ 0 := fun h ↦
  w.property ((mk_eq_origin w.val.property).mpr h)

theorem cls_rep (w : Off m) : ∃ c : ℂˣ, (cls w).val.rep = c.val • w.val.val := by
  obtain ⟨c, hc⟩ := exists_smul_eq_mk_rep ℂ w.val.val w.val.property
  exact ⟨c, hc.symm⟩

theorem retract_cls (w : Off m) : retract (cls w) = mk ℂ (Fin.tail w.val.val) (off_tail w) := by
  obtain ⟨c, hc⟩ := cls_rep w
  refine (mk_eq_mk_iff' ℂ _ _ _ _).mpr ⟨c.val, ?_⟩
  rw [hc]
  rfl

theorem continuous_tail_off : Continuous fun w : Off m ↦ Fin.tail w.val.val :=
  continuous_pi fun i ↦ (continuous_apply i.succ).comp
    (continuous_subtypeVal.comp continuous_subtypeVal)

theorem continuous_retract : Continuous (retract (m := m)) := by
  rw [cls_quotient.isQuotientMap.continuous_iff]
  exact (Projectivization.continuous_mk continuous_tail_off off_tail).congr
    fun w ↦ (retract_cls w).symm

theorem continuous_shrink : Continuous (shrink (m := m)) := by
  have hq := (IsOpenQuotientMap.id (X := I)).prodMap (cls_quotient (m := m))
  rw [hq.isQuotientMap.continuous_iff]
  refine continuous_induced_rng.mpr ?_
  have hne (p : I × Off m) : vec (p.1.val * p.2.val.val 0) (Fin.tail p.2.val.val) ≠ 0 :=
    vec_ne (Or.inr (off_tail p.2))
  have h1 : Continuous fun p : I × Off m ↦
      vec (p.1.val * p.2.val.val 0 : ℂ) (Fin.tail p.2.val.val) := by
    refine continuous_vec.comp (Continuous.prodMk (Continuous.mul ?_ ?_) ?_)
    · exact Complex.continuous_ofReal.comp (continuous_subtypeVal.comp continuous_fst)
    · exact (continuous_apply 0).comp
        ((continuous_subtypeVal.comp continuous_subtypeVal).comp continuous_snd)
    · exact continuous_tail_off.comp continuous_snd
  refine (Projectivization.continuous_mk h1 hne).congr fun p ↦ ?_
  obtain ⟨c, hc⟩ := cls_rep p.2
  refine Eq.symm (Eq.trans (b := mk ℂ (vec (p.1.val * (cls p.2).val.rep 0 : ℂ)
    (Fin.tail (cls p.2).val.rep)) (vec_ne (Or.inr (tail_ne _)))) rfl ?_)
  refine (mk_vec_eq_iff _ _).mpr ⟨c.val, ?_, ?_⟩
  · rw [hc, Pi.smul_apply, smul_eq_mul]
    ring
  · change c.val • Fin.tail p.2.val.val = Fin.tail (cls p.2).val.rep
    rw [hc]
    rfl

theorem continuous_flat : Continuous (flat (m := m)) := by
  have hq := Projectivization.isOpenQuotientMap_mk' (K := ℂ) (V := Fin (m + 1) → ℂ)
  rw [hq.isQuotientMap.continuous_iff]
  refine continuous_induced_rng.mpr ?_
  have h1 : Continuous fun w : {w : Fin (m + 1) → ℂ // w ≠ 0} ↦ vec 0 w.val :=
    continuous_vec.comp (continuous_const.prodMk continuous_subtypeVal)
  refine (Projectivization.continuous_mk h1 fun w ↦ vec_ne (Or.inr w.property)).congr fun w ↦ ?_
  obtain ⟨c, hc⟩ := exists_smul_eq_mk_rep ℂ w.val w.property
  symm
  exact (mk_vec_eq_iff _ _).mpr ⟨c.val, mul_zero _, hc⟩

theorem retract_flat (y : CP m) : retract (flat y) = y := by
  obtain ⟨c, hc⟩ := exists_smul_eq_mk_rep ℂ (vec 0 y.rep) (vec_ne (Or.inr y.rep_ne_zero))
  conv_rhs => rw [← y.mk_rep]
  refine (mk_eq_mk_iff' ℂ _ _ _ _).mpr ⟨c.val, ?_⟩
  change _ = Fin.tail (mk ℂ (vec 0 y.rep) _).rep
  rw [← hc]
  rfl

/-- The complement of a point contracts to a hyperplane. -/
def hyperplaneEquiv (m : ℕ) :
    ContinuousMap.HomotopyEquiv ({origin (m + 1)}ᶜ : Set (CP (m + 1))) (CP m) where
  toFun := ⟨retract, continuous_retract⟩
  invFun := ⟨flat, continuous_flat⟩
  left_inv := by
    refine ⟨⟨⟨shrink, continuous_shrink⟩, fun y ↦ ?_, fun y ↦ ?_⟩⟩
    · obtain ⟨c, hc⟩ := exists_smul_eq_mk_rep ℂ _ (tail_ne y)
      apply Subtype.ext
      change mk ℂ (vec ((0 : ℝ) * y.val.rep 0 : ℂ) (Fin.tail y.val.rep)) _ =
        mk ℂ (vec 0 (mk ℂ (Fin.tail y.val.rep) _).rep) _
      refine (mk_vec_eq_iff _ _).mpr ⟨c.val⁻¹, by simp, ?_⟩
      rw [← hc]
      exact inv_smul_smul₀ c.ne_zero _
    · apply Subtype.ext
      change mk ℂ (vec ((1 : ℝ) * y.val.rep 0 : ℂ) (Fin.tail y.val.rep)) _ = y.val
      conv_rhs => rw [← y.val.mk_rep]
      refine (mk_eq_mk_iff' ℂ _ _ _ _).mpr ⟨1, ?_⟩
      rw [one_smul, Complex.ofReal_one, one_mul, vec_eta]
  right_inv := by
    have : (⟨retract, continuous_retract⟩ : C(_, CP m)).comp ⟨flat, continuous_flat⟩ =
        ContinuousMap.id _ := ContinuousMap.ext retract_flat
    rw [this]

end TopologyByExample.OpenProblems.Resolved.BlowUp
