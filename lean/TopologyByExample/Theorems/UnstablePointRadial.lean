/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnstablePointRemoval
public import Mathlib.Topology.Homotopy.Contractible

/-!
# Instantaneous avoidance in spaces with radial scaling

Suppose a continuous radius function gives a neighbourhood basis at one
point and a continuous scaling multiplies radii by any factor between zero
and one. That point can be pushed off instantaneously if and only if its
complement contracts. Given a contraction of the complement, perform it
at a speed inversely proportional to the starting radius. Scale the result
to keep the radius at most the starting radius plus the elapsed time.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.UnstablePoint

variable {X : Type*} [TopologicalSpace X] {a : X}

/-- A local size function at a point, with a continuous way to scale
all sizes down to zero. No composition law on the scalings is required. -/
structure Radial (a : X) where
  /-- The distance parameter. -/
  radius : X → ℝ
  /-- Radius is continuous. -/
  continuous_radius : Continuous radius
  /-- The centre has radius zero. -/
  centre : radius a = 0
  /-- Elsewhere the radius is strictly positive. -/
  pos : ∀ x, x ≠ a → 0 < radius x
  /-- Small radii give a neighbourhood basis. -/
  basis : ∀ U ∈ 𝓝 a, ∃ δ : ℝ, 0 < δ ∧ ∀ x, radius x < δ → x ∈ U
  /-- Radial scaling. -/
  scale : X → I → X
  /-- Scaling is continuous in both variables. -/
  continuous_scale : Continuous (fun z : X × I ↦ scale z.1 z.2)
  /-- Scaling multiplies the radius by the given factor. -/
  radius_scale : ∀ x t, radius (scale x t) = radius x * (t : I)
  /-- Scaling by one leaves each point fixed. -/
  scale_one : ∀ x, scale x 1 = x

namespace Radial

variable (R : Radial a)

theorem nonneg (x : X) : 0 ≤ R.radius x := by
  by_cases h : x = a
  · rw [h, R.centre]
  exact (R.pos _ h).le

theorem eq_of_zero {x : X} (h : R.radius x = 0) : x = a :=
  by_contra fun hx ↦ (R.pos x hx).ne' h

theorem scale_zero (x : X) : R.scale x 0 = a := by
  apply R.eq_of_zero
  rw [R.radius_scale, Icc.coe_zero, mul_zero]

include R in
/-- The scaling contracts the space to the centre. -/
theorem contractible : ContractibleSpace X := by
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨a, ⟨{
    toFun := fun z ↦ R.scale z.2 (unitInterval.symm z.1)
    continuous_toFun := R.continuous_scale.comp (continuous_snd.prodMk
      (unitInterval.continuous_symm.comp continuous_fst))
    map_zero_left := fun x ↦ ?_
    map_one_left := fun x ↦ ?_ }⟩⟩
  · exact (congrArg (R.scale x) unitInterval.symm_zero).trans (R.scale_one x)
  · exact (congrArg (R.scale x) unitInterval.symm_one).trans (R.scale_zero x)

section

variable {y : ↥({a}ᶜ : Set X)}
  (H : ContinuousMap.Homotopy (ContinuousMap.id ↥({a}ᶜ : Set X)) (ContinuousMap.const _ y))

private def time (z : X × I) : I :=
  ⟨min 1 (z.2 / R.radius z.1), le_min zero_le_one (div_nonneg z.2.property.1 (R.nonneg _)),
    min_le_left _ _⟩

open scoped Classical in
private def direction (z : X × I) : ↥({a}ᶜ : Set X) :=
  if h : z.1 = a then y else H (R.time z, ⟨z.1, h⟩)

private theorem direction_zero {x : X} (hx : x ≠ a) :
    (R.direction H (x, 0)).val = x := by
  have ht : R.time (x, 0) = 0 := by
    apply Subtype.ext
    simp [time]
  simp only [direction, dite_eq_right hx, ht, H.apply_zero, ContinuousMap.id_apply]

private theorem direction_eq {z : X × I} (hz : R.radius z.1 < (z.2 : ℝ)) :
    R.direction H z = y := by
  unfold direction
  split
  · rfl
  next hx =>
    have ht : R.time z = 1 :=
      Subtype.ext (min_eq_left ((one_le_div (R.pos _ hx)).mpr hz.le))
    rw [ht, H.apply_one]
    rfl

private theorem continuousAt_direction {z : X × I}
    (hz : z.1 ≠ a ∨ 0 < (z.2 : ℝ)) : ContinuousAt (R.direction H) z := by
  classical
  have hr : ContinuousAt (fun w : X × I ↦ R.radius w.1) z :=
    (R.continuous_radius.comp continuous_fst).continuousAt
  have ht : ContinuousAt (fun w : X × I ↦ (w.2 : ℝ)) z :=
    (continuous_subtypeVal.comp continuous_snd).continuousAt
  by_cases hx : z.1 = a
  · have h : R.radius z.1 < (z.2 : ℝ) := by
      rw [hx, R.centre]
      exact hz.resolve_left (not_not.mpr hx)
    apply (continuousAt_const (y := y)).congr
    filter_upwards [hr.eventually_lt ht h] with w hw
    exact (R.direction_eq H hw).symm
  have hp := R.pos z.1 hx
  let lift : X × I → ↥({a}ᶜ : Set X) := fun w ↦ if h : w.1 = a then y else ⟨w.1, h⟩
  have hl : ContinuousAt lift z := by
    apply IsInducing.subtypeVal.continuousAt_iff.mpr
    apply continuousAt_fst.congr
    filter_upwards [hr.eventually (lt_mem_nhds hp)] with w hw
    have hw' : w.1 ≠ a := fun h ↦ (ne_of_gt hw) ((congrArg R.radius h).trans R.centre)
    simp only [Function.comp_apply, lift, dite_eq_right hw']
  have hq : ContinuousAt R.time z :=
    IsInducing.subtypeVal.continuousAt_iff.mpr (continuousAt_const.min (ht.div hr hp.ne'))
  apply (H.continuous.continuousAt.comp (hq.prodMk hl)).congr
  filter_upwards [hr.eventually (lt_mem_nhds hp)] with w hw
  have hw' : w.1 ≠ a := fun h ↦ (ne_of_gt hw) ((congrArg R.radius h).trans R.centre)
  simp only [Function.comp_apply, direction, lift, dite_eq_right hw']

private def factor (z : X × I) : I :=
  ⟨min 1 ((R.radius z.1 + z.2) / R.radius (R.direction H z).val),
    le_min zero_le_one (div_nonneg (add_nonneg (R.nonneg _) z.2.property.1) (R.nonneg _)),
    min_le_left _ _⟩

private def push (z : X × I) : X := R.scale (R.direction H z).val (R.factor H z)

private theorem radius_push (z : X × I) :
    R.radius (R.push H z) = min (R.radius (R.direction H z).val) (R.radius z.1 + z.2) := by
  have hp := R.pos _ (R.direction H z).property
  simp only [push, R.radius_scale, factor, mul_min_of_nonneg _ _ hp.le, mul_one,
    mul_div_cancel₀ _ hp.ne']

private theorem push_zero (x : X) : R.push H (x, 0) = x := by
  by_cases hx : x = a
  · subst x
    apply R.eq_of_zero
    rw [R.radius_push, R.centre, Icc.coe_zero, add_zero, min_eq_right (R.nonneg _)]
  have ht : R.factor H (x, 0) = 1 := by
    apply Subtype.ext
    simp only [factor, R.direction_zero H hx, Icc.coe_zero, add_zero, div_self (R.pos _ hx).ne',
      min_self, Icc.coe_one]
  rw [push, ht, R.scale_one, R.direction_zero H hx]

private theorem push_ne (x : X) (t : I) (ht : 0 < (t : ℝ)) : R.push H (x, t) ≠ a := by
  have h : 0 < R.radius (R.push H (x, t)) := by
    rw [R.radius_push]
    exact lt_min (R.pos _ (R.direction H _).property) (add_pos_of_nonneg_of_pos (R.nonneg _) ht)
  exact fun he ↦ h.ne' ((congrArg R.radius he).trans R.centre)

private theorem continuous_push : Continuous (R.push H) := by
  refine continuous_iff_continuousAt.mpr fun z ↦ ?_
  have hs : ContinuousAt (fun w : X × I ↦ R.radius w.1 + (w.2 : ℝ)) z :=
    ((R.continuous_radius.comp continuous_fst).add
      (continuous_subtypeVal.comp continuous_snd)).continuousAt
  by_cases hz : z.1 ≠ a ∨ 0 < (z.2 : ℝ)
  · have hv : ContinuousAt (fun w ↦ (R.direction H w).val) z :=
      continuous_subtypeVal.continuousAt.comp (R.continuousAt_direction H hz)
    have hr := R.continuous_radius.continuousAt.comp hv
    have hf : ContinuousAt (R.factor H) z :=
      IsInducing.subtypeVal.continuousAt_iff.mpr (continuousAt_const.min
        (hs.div hr (R.pos _ (R.direction H z).property).ne'))
    exact R.continuous_scale.continuousAt.comp (hv.prodMk hf)
  push Not at hz
  have ht : (z.2 : ℝ) = 0 := le_antisymm hz.2 z.2.property.1
  have h₀ : R.radius z.1 + z.2 = 0 := by rw [hz.1, R.centre, ht, zero_add]
  have ha : R.push H z = a :=
    R.eq_of_zero (by rw [R.radius_push, h₀, min_eq_right (R.nonneg _)])
  rw [ContinuousAt, ha]
  intro U hu
  obtain ⟨δ, hd, hδ⟩ := R.basis U hu
  change ∀ᶠ w in 𝓝 z, R.push H w ∈ U
  filter_upwards [hs.eventually (gt_mem_nhds (h₀.trans_lt hd))] with w hw
  exact hδ _ (by rw [R.radius_push]; exact (min_le_right _ _).trans_lt hw)

end

include R in
/-- The centre admits instantaneous avoidance precisely when its
complement contracts. -/
theorem instantPush_iff : InstantPush a ↔ ContractibleSpace ↥({a}ᶜ : Set X) := by
  constructor
  · intro h
    obtain ⟨e, -⟩ := h.homotopyEquiv
    exact e.contractibleSpace_iff.mpr R.contractible
  · intro h
    obtain ⟨y, ⟨H⟩⟩ := id_nullhomotopic ↥({a}ᶜ : Set X)
    exact ⟨R.push H, R.continuous_push H, R.push_zero H, R.push_ne H⟩

end Radial

end TopologyByExample.UnstablePoint
