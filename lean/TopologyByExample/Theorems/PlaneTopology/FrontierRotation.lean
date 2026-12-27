/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierExteriorMap
public import TopologyByExample.Theorems.PlaneTopology.FrontierRadial
public import Mathlib.Analysis.Complex.Circle
import TauCetiPlane.Analysis.Complex.Conformal.RiemannMapping.Uniqueness
import TauCetiPlane.Analysis.Complex.Conformal.Inverse.Function

/-!
# Uniqueness of exterior maps up to rotation

Two conformal parametrisations of the same exterior fixing infinity differ
by a unique rotation. This comparison holds up to the boundary whenever
the maps extend continuously, so it applies to the landing maps as well.
Inverting at any omitted point reduces the argument to uniqueness of a
pointed Riemann mapping.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Filter Metric Set TauCeti

namespace TopologyByExample

/-- Two biholomorphic parametrisations by the disc sending the origin to
the same point differ by a rotation of the source. -/
theorem exists_eqOn_rotation_of_pointed_ball_maps {U : Set ℂ} (ho : IsOpen U)
    {f g : ℂ → ℂ} (hf : DifferentiableOn ℂ f (ball 0 1)) (hfb : BijOn f (ball 0 1) U)
    (hg : DifferentiableOn ℂ g (ball 0 1)) (hgb : BijOn g (ball 0 1) U) (he : f 0 = g 0) :
    ∃ u : Circle, EqOn f (fun z ↦ g ((u : ℂ) * z)) (ball 0 1) := by
  have inv (φ : ℂ → ℂ) (hd : DifferentiableOn ℂ φ (ball 0 1)) (hb : BijOn φ (ball 0 1) U) :
      DifferentiableOn ℂ (Function.invFunOn φ (ball 0 1)) U := by
    rw [← hb.image_eq]
    exact DifferentiableOn.invFunOn hd isOpen_ball hb.injOn
  have hi := hfb.symm hfb.invOn_invFunOn.symm
  have hj := hgb.symm hgb.invOn_invFunOn.symm
  have h₀ : (0 : ℂ) ∈ ball 0 1 := mem_ball_self zero_lt_one
  obtain ⟨u, hu⟩ := exists_eqOn_const_mul_of_image_eq_ball_of_apply_eq_zero ho
    (inv f hf hfb) (inv g hg hgb) hi.injOn hj.injOn hi.image_eq hj.image_eq
    (hfb.mapsTo h₀) (hfb.injOn.leftInvOn_invFunOn h₀)
    (by rw [he]; exact hgb.injOn.leftInvOn_invFunOn h₀)
  refine ⟨u, fun z hz ↦ ?_⟩
  have h := hu (hfb.mapsTo hz)
  dsimp only at h ⊢
  rw [hfb.injOn.leftInvOn_invFunOn hz] at h
  rw [← h]
  exact (hgb.surjOn.rightInvOn_invFunOn (hfb.mapsTo hz)).symm

variable {K : Set ℂ} {φ ψ : ℂ → ℂ}

/-- Two conformal exterior parametrisations of the complement of a
nonempty compact set fixing infinity differ by a unique rotation. -/
theorem existsUnique_rotation_of_exterior_uniformizations
    (hK : IsCompact K) (hne : K.Nonempty)
    (hd : DifferentiableOn ℂ φ {z | 1 < ‖z‖}) (hb : BijOn φ {z | 1 < ‖z‖} Kᶜ)
    (ht : Tendsto φ (cobounded ℂ) (cobounded ℂ))
    (hd' : DifferentiableOn ℂ ψ {z | 1 < ‖z‖}) (hb' : BijOn ψ {z | 1 < ‖z‖} Kᶜ)
    (ht' : Tendsto ψ (cobounded ℂ) (cobounded ℂ)) :
    ∃! u : Circle, EqOn φ (fun z ↦ ψ ((u : ℂ) * z)) {z | 1 < ‖z‖} := by
  obtain ⟨q, hq⟩ := hne
  have hopen := isOpen_insert_zero_image_inv_sub (q := q) hK.isClosed.isOpen_compl
    (by rw [compl_compl]; exact hK.isBounded)
  have hrot (v : Circle) : (v : ℂ) * 2 ∈ {z : ℂ | 1 < ‖z‖} := by
    simp
  have h₂ : (2 : ℂ) ∈ {z : ℂ | 1 < ‖z‖} := by simp
  rw [setOf_one_lt_norm_eq_compl_closedBall] at hd hb hd' hb' hrot h₂ ⊢
  obtain ⟨f, hf, hfb, hf0, hfe⟩ :=
    exists_differentiableOn_ball_of_exterior hd hb ht (not_not.mpr hq)
  obtain ⟨g, hg, hgb, hg0, hge⟩ :=
    exists_differentiableOn_ball_of_exterior hd' hb' ht' (not_not.mpr hq)
  obtain ⟨u, hu⟩ := exists_eqOn_rotation_of_pointed_ball_maps hopen hf hfb hg hgb
    (hf0.trans hg0.symm)
  have he : EqOn φ (fun z ↦ ψ ((↑u⁻¹ : ℂ) * z)) (closedBall 0 1)ᶜ := by
    intro z hz
    have hz' := bijOn_inv_compl_closedBall_one.mapsTo hz
    have hmul : (u : ℂ) * z⁻¹ ∈ ball 0 1 \ {0} := by
      refine ⟨mem_ball_zero_iff.mpr ?_, mul_ne_zero u.coe_ne_zero hz'.2⟩
      rw [norm_mul, u.norm_coe, one_mul]
      exact mem_ball_zero_iff.mp hz'.1
    have h := hu hz'.1
    simp only [hfe hz', hge hmul, inv_inv, mul_inv] at h
    exact sub_left_injective (b := q) (inv_injective h)
  refine ⟨u⁻¹, he, fun v hv ↦ Subtype.ext ?_⟩
  exact mul_right_cancel₀ (two_ne_zero' ℂ) (hb'.injOn (hrot v) (hrot u⁻¹)
    ((hv h₂).symm.trans (he h₂)))

/-- When the maps are continuous up to the unit circle, the same unique
rotation compares their extensions, including their boundary traces. -/
theorem existsUnique_rotation_of_continuous_exterior_uniformizations
    (hK : IsCompact K) (hne : K.Nonempty)
    (hc : ContinuousOn φ {z | 1 ≤ ‖z‖}) (hd : DifferentiableOn ℂ φ {z | 1 < ‖z‖})
    (hb : BijOn φ {z | 1 < ‖z‖} Kᶜ) (ht : Tendsto φ (cobounded ℂ) (cobounded ℂ))
    (hc' : ContinuousOn ψ {z | 1 ≤ ‖z‖}) (hd' : DifferentiableOn ℂ ψ {z | 1 < ‖z‖})
    (hb' : BijOn ψ {z | 1 < ‖z‖} Kᶜ) (ht' : Tendsto ψ (cobounded ℂ) (cobounded ℂ)) :
    ∃! u : Circle, EqOn φ (fun z ↦ ψ ((u : ℂ) * z)) {z | 1 ≤ ‖z‖} := by
  obtain ⟨u, hu, huniq⟩ := existsUnique_rotation_of_exterior_uniformizations
    hK hne hd hb ht hd' hb' ht'
  have hsub : {z : ℂ | 1 < ‖z‖} ⊆ {z | 1 ≤ ‖z‖} :=
    fun z h ↦ (show 1 < ‖z‖ from h).le
  refine ⟨u, hu.of_subset_closure hc ?_ hsub closure_setOf_one_lt_norm.ge,
    fun v hv ↦ huniq v (hv.mono hsub)⟩
  refine hc'.comp (continuousOn_const.mul continuousOn_id) ?_
  intro z hz
  change 1 ≤ ‖(u : ℂ) * z‖
  rwa [norm_mul, u.norm_coe, one_mul]

end TopologyByExample
