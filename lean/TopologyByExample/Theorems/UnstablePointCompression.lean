/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnstablePointRadial

/-!
# Punctured neighbourhoods under radial scaling

A space with radial scaling admits arbitrarily strong compressions
preserving its puncture. Consequently each sufficiently small radial
sublevel in the puncture has the same homotopy type as the whole
puncture. Even for an arbitrary neighbourhood, its punctured inclusion
is nullhomotopic precisely when the centre can be avoided instantaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology ContinuousMap
open scoped unitInterval

namespace TopologyByExample.UnstablePoint.Radial

variable {X : Type*} [TopologicalSpace X] {a : X} (R : Radial a) {δ : ℝ} (hd : 0 < δ)

/-- A punctured neighbourhood in the punctured space. -/
def deleted (a : X) (U : Set X) : Set ↥({a}ᶜ : Set X) := {x | x.val ∈ U}

/-- Strict sublevel of the radius. -/
def ball (δ : ℝ) : Set X := {x | R.radius x < δ}

include hd in
theorem ball_mem : R.ball δ ∈ 𝓝 a :=
  (isOpen_lt R.continuous_radius continuous_const).mem_nhds (R.centre.trans_lt hd)

private def ratio (z : I × ↥({a}ᶜ : Set X)) : I :=
  ⟨δ / (δ + z.1 * R.radius z.2.val),
    div_nonneg hd.le (add_nonneg hd.le (mul_nonneg z.1.property.1 (R.nonneg _))),
    div_le_one_of_le₀ (le_add_of_nonneg_right (mul_nonneg z.1.property.1 (R.nonneg _)))
      (add_nonneg hd.le (mul_nonneg z.1.property.1 (R.nonneg _)))⟩

private theorem continuous_ratio : Continuous (R.ratio hd) := by
  refine (continuous_const.div (continuous_const.add
    ((continuous_subtypeVal.comp continuous_fst).mul
      (R.continuous_radius.comp (continuous_subtypeVal.comp continuous_snd)))) ?_).subtype_mk _
  exact fun z ↦ (add_pos_of_pos_of_nonneg hd (mul_nonneg z.1.property.1 (R.nonneg _))).ne'

private def move (z : I × ↥({a}ᶜ : Set X)) : ↥({a}ᶜ : Set X) :=
  ⟨R.scale z.2.val (R.ratio hd z), by
    have hp : 0 < (R.ratio hd z : ℝ) := div_pos hd
      (add_pos_of_pos_of_nonneg hd (mul_nonneg z.1.property.1 (R.nonneg _)))
    intro h
    have h' := congrArg R.radius (show R.scale z.2.val (R.ratio hd z) = a from h)
    rw [R.radius_scale, R.centre] at h'
    exact (mul_pos (R.pos _ z.2.property) hp).ne' h'⟩

private theorem continuous_move : Continuous (R.move hd) :=
  (R.continuous_scale.comp ((continuous_subtypeVal.comp continuous_snd).prodMk
    (R.continuous_ratio hd))).subtype_mk _

private theorem move_zero (x : ↥({a}ᶜ : Set X)) : R.move hd (0, x) = x := by
  have h : R.ratio hd (0, x) = 1 := by
    apply Subtype.ext
    simp only [ratio, Icc.coe_zero, zero_mul, add_zero, div_self hd.ne', Icc.coe_one]
  exact Subtype.ext ((congrArg (R.scale x.val) h).trans (R.scale_one _))

private theorem move_one (x : ↥({a}ᶜ : Set X)) : R.move hd (1, x) ∈ deleted a (R.ball δ) := by
  change R.radius (R.scale x.val (R.ratio hd (1, x))) < δ
  rw [R.radius_scale]
  simp only [ratio, Icc.coe_one, one_mul, ← mul_div_assoc]
  rw [div_lt_iff₀ (add_pos_of_pos_of_nonneg hd (R.nonneg _)), mul_comm, mul_add]
  exact lt_add_of_pos_left _ (mul_pos hd hd)

private theorem move_mem (z : I × deleted a (R.ball δ)) :
    R.move hd (z.1, z.2.val) ∈ deleted a (R.ball δ) := by
  change R.radius (R.scale z.2.val.val (R.ratio hd (z.1, z.2.val))) < δ
  rw [R.radius_scale]
  exact (mul_le_of_le_one_right (R.nonneg _) (R.ratio hd _).property.2).trans_lt z.2.property

private def equivalence (hd : 0 < δ) : deleted a (R.ball δ) ≃ₕ ↥({a}ᶜ : Set X) where
  toFun := subtypeVal _
  invFun := ⟨fun x ↦ ⟨R.move hd (1, x), R.move_one hd x⟩,
    ((R.continuous_move hd).comp (continuous_const.prodMk continuous_id)).subtype_mk _⟩
  left_inv := Homotopic.symm ⟨{
    toFun := fun z ↦ ⟨R.move hd (z.1, z.2.val), R.move_mem hd z⟩
    continuous_toFun := ((R.continuous_move hd).comp
      (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
    map_zero_left := fun x ↦ Subtype.ext (R.move_zero hd x.val)
    map_one_left := fun _ ↦ rfl }⟩
  right_inv := Homotopic.symm ⟨{
    toFun := R.move hd
    continuous_toFun := R.continuous_move hd
    map_zero_left := R.move_zero hd
    map_one_left := fun _ ↦ rfl }⟩

include hd in
/-- Each punctured radial sublevel includes by a homotopy equivalence. -/
theorem ballEquiv : ∃ e : deleted a (R.ball δ) ≃ₕ ↥({a}ᶜ : Set X),
    e.toFun = subtypeVal _ := ⟨R.equivalence hd, rfl⟩

include hd in
/-- Contractibility of even one punctured radial sublevel suffices for
instantaneous avoidance. -/
theorem instantPush_iff_ball : InstantPush a ↔ ContractibleSpace (deleted a (R.ball δ)) :=
  R.instantPush_iff.trans (R.equivalence hd).contractibleSpace_iff.symm

include R in
/-- A single punctured neighbourhood that contracts inside the puncture
suffices for instantaneous avoidance. -/
theorem instantPush_iff_deleted {U : Set X} (hu : U ∈ 𝓝 a) :
    InstantPush a ↔ (subtypeVal (deleted a U)).Nullhomotopic := by
  rw [R.instantPush_iff, contractible_iff_id_nullhomotopic]
  refine ⟨fun h ↦ h.comp_left (subtypeVal _), fun h ↦ ?_⟩
  obtain ⟨δ, hδ, hs⟩ := R.basis U hu
  have hi : deleted a (R.ball δ) ⊆ deleted a U := fun _ hx ↦ hs _ hx
  let e := R.equivalence hδ
  obtain ⟨y, hy⟩ := h.comp_left ((ContinuousMap.inclusion hi).comp e.invFun)
  exact ⟨y, e.right_inv.symm.trans hy⟩

include R in
/-- A centre that cannot be avoided instantaneously has no
contractible punctured neighbourhood. -/
theorem not_contractible_deleted (h : ¬InstantPush a) {U : Set X} (hu : U ∈ 𝓝 a) :
    ¬ContractibleSpace (deleted a U) := by
  intro hc
  exact h ((R.instantPush_iff_deleted hu).mpr
    ((id_nullhomotopic _).comp_right (subtypeVal _)))

end TopologyByExample.UnstablePoint.Radial
