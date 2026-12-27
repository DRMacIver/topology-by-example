/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Rescale

/-!
# Collapsing a family of ball fibres over a closed set

The base has an extra interval coordinate. Over the zero set of a
nonnegative function, at height zero, an entire ball is sent to its
centre. Positive perturbations give genuine homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking.Wedge

variable {Z E : Type*} [TopologicalSpace Z] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {d δ : Z → ℝ}

/-- Rescale in every closed ball over the base, adjusting the height. -/
def compress (hd : ∀ z, 0 ≤ d z) (δ : Z → ℝ) :
    (Z × I) × Disk E → (Z × I) × Disk E :=
  fun ⟨⟨z, s⟩, y⟩ ↦ ((z, down (hd z) (δ z) s y), scale (hd z) (δ z) s y)

omit [NormedSpace ℝ E] in
/-- Recover the projection onto the base. -/
def recover (hd : ∀ z, 0 ≤ d z) (δ : Z → ℝ) :
    (Z × I) × Disk E → Z × I :=
  fun ⟨⟨z, s⟩, y⟩ ↦ (z, up (hd z) (δ z) s y)

omit [TopologicalSpace Z] in
theorem recover_compress (hd : ∀ z, 0 ≤ d z) (δ : Z → ℝ) (u : (Z × I) × Disk E) :
    recover hd δ (compress hd δ u) = u.1 :=
  Prod.ext rfl (up_down ..)

omit [NormedSpace ℝ E] in
theorem continuous_recover (hd : ∀ z, 0 ≤ d z) (hc : Continuous d) (hδ : Continuous δ) :
    Continuous (recover (E := E) hd δ) := by
  unfold recover up raise floorAt
  fun_prop

theorem continuous_compress (hd : ∀ z, 0 ≤ d z) (hc : Continuous d) (hδ : Continuous δ) :
    Continuous (compress (E := E) hd δ) := by
  let S (p : (Z × I) × Disk E) := scale (hd p.1.1) (δ p.1.1) p.1.2 p.2
  have hs : Continuous S := by
    unfold S scale reach
    fun_prop
  let a (p : (Z × I) × Disk E) := floorAt (d p.1.1) (δ p.1.1) ‖(S p).val‖
  have ha : Continuous a := by
    unfold a floorAt
    fun_prop
  have hh : Continuous fun p : (Z × I) × Disk E ↦ lower (a p) p.1.2 :=
    ((continuous_subtypeVal.comp (continuous_snd.comp continuous_fst)).sub ha).div
      (continuous_const.sub ha)
      (fun p ↦ (sub_pos.mpr (floorAt_lt_one (hd _) (norm_mem (S p)))).ne')
  exact ((continuous_fst.comp continuous_fst).prodMk (hh.subtype_mk _)).prodMk hs

/-- When all radial factors are positive this is a homeomorphism. -/
def perturb (hd : ∀ z, 0 ≤ d z) (hc : Continuous d) (hδ : Continuous δ)
    (hp : ∀ z, 0 < δ z) : (Z × I) × Disk E ≃ₜ (Z × I) × Disk E where
  toFun := compress hd δ
  invFun p := (recover hd δ p, undo (hd p.1.1) (hp p.1.1) p.1.2 p.2)
  left_inv p := Prod.ext (recover_compress hd δ p) (undo_scale (hd _) (hp _) _ _)
  right_inv p := Prod.ext (Prod.ext rfl (down_up (hd _) (hp _) _ _)) (scale_undo (hd _) (hp _) _ _)
  continuous_toFun := continuous_compress hd hc hδ
  continuous_invFun := by
    have hr := continuous_recover (E := E) hd hc hδ
    let R (p : (Z × I) × Disk E) := reach (d p.1.1) (δ p.1.1) (recover hd δ p).2
    have hR : Continuous R := by unfold R reach; fun_prop
    have hn (p) : R p ≠ 0 := (reach_pos (hd _) (hp _) (recover hd δ p).2.property.1).ne'
    exact hr.prodMk (((hR.inv₀ hn).smul (continuous_subtypeVal.comp continuous_snd)).subtype_mk _)

omit [TopologicalSpace Z] in
/-- The height can only decrease. -/
theorem down_le (hd : ∀ z, 0 ≤ d z) (δ : Z → ℝ) (p : (Z × I) × Disk E) :
    (compress hd δ p).1.2 ≤ p.1.2 := by
  let a := floorAt (d p.1.1) (δ p.1.1) ‖(compress hd δ p).2.val‖
  let s : ℝ := (compress hd δ p).1.2
  have h₀ : 0 ≤ a := floorAt_nonneg
  have h₁ : s ≤ 1 := (compress hd δ p).1.2.property.2
  have he : raise a s = p.1.2 :=
    congrArg (fun x : Z × I ↦ (x.2 : ℝ)) (recover_compress hd δ p)
  change s ≤ (p.1.2 : ℝ)
  rw [← he, raise]
  nlinarith

end TopologyByExample.Banach.Shrinking.Wedge
