/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierInversion
public import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Topology.Bornology.BoundedOperation

/-!
# Inverting an exterior conformal map

Suppose a conformal map from the exterior of the closed unit disc tends to infinity
at infinity. Inverting both its source and target gives a conformal map of the
unit disc after removing the singularity at zero. The converse constructs an
exterior parametrisation from a pointed disc map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Filter Metric Set Topology

namespace TopologyByExample

variable {φ : ℂ → ℂ} {U : Set ℂ} {q : ℂ}

/-- Invert both sides of an exterior conformal map. The new map is holomorphic
at the origin, where the prescribed value is the image of infinity. -/
theorem exists_differentiableOn_ball_of_exterior
    (hd : DifferentiableOn ℂ φ (closedBall 0 1)ᶜ)
    (hb : BijOn φ (closedBall 0 1)ᶜ U)
    (htend : Tendsto φ (cobounded ℂ) (cobounded ℂ)) (hq : q ∉ U) :
    ∃ f : ℂ → ℂ, DifferentiableOn ℂ f (ball 0 1) ∧
      BijOn f (ball 0 1) (insert 0 ((fun z : ℂ ↦ (z - q)⁻¹) '' U)) ∧
      f 0 = 0 ∧ EqOn f (fun z ↦ (φ z⁻¹ - q)⁻¹) (ball 0 1 \ {0}) := by
  classical
  let f := Function.update (fun z : ℂ ↦ (φ z⁻¹ - q)⁻¹) 0 0
  have hf0 : f 0 = 0 := Function.update_self _ _ _
  have heq : EqOn f (fun z ↦ (φ z⁻¹ - q)⁻¹) (ball 0 1 \ {0}) :=
    fun _ hz ↦ Function.update_of_ne hz.2 _ _
  have hinv : BijOn (fun z : ℂ ↦ z⁻¹) (ball 0 1 \ {0}) (closedBall 0 1)ᶜ :=
    TauCeti.bijOn_inv_compl_closedBall_one.symm ⟨fun _ _ ↦ inv_inv _, fun _ _ ↦ inv_inv _⟩
  refine ⟨f, ?_, ?_, hf0, heq⟩
  · refine (Complex.differentiableOn_compl_singleton_and_continuousAt_iff
      (ball_mem_nhds _ zero_lt_one)).mp ?_
    refine ⟨?_, continuousAt_update_same.mpr ?_⟩
    · have hi : DifferentiableOn ℂ (fun z : ℂ ↦ z⁻¹) (ball 0 1 \ {0}) :=
        differentiableOn_id.inv fun _ hz ↦ hz.2
      exact (((hd.comp hi hinv.mapsTo).sub_const q).inv fun _ hz ↦
        sub_ne_zero.mpr (ne_of_mem_of_not_mem (hb.mapsTo (hinv.mapsTo hz)) hq)).congr
          (fun _ hz ↦ heq hz)
    · exact tendsto_inv₀_cobounded.comp ((tendsto_sub_const_cobounded q).comp
        (htend.comp tendsto_inv₀_nhdsNE_zero))
  · have hqinv : InjOn (fun z : ℂ ↦ (z - q)⁻¹) U :=
      (inv_injective.comp (sub_left_injective (b := q))).injOn
    have hbij := (hqinv.bijOn_image.comp (hb.comp hinv)).congr heq.symm
    have hzero : f 0 ∉ (fun z : ℂ ↦ (z - q)⁻¹) '' U := by
      rw [hf0]
      rintro ⟨z, hz, he⟩
      exact hq ((sub_eq_zero.mp (inv_eq_zero.mp he)) ▸ hz)
    simpa only [insert_sdiff_singleton, insert_eq_of_mem (mem_ball_self zero_lt_one), hf0]
      using hbij.insert hzero

/-- Conversely, a pointed conformal map of the unit disc onto a completed
inversion gives a conformal bijection of the exterior tending to infinity.
The centre may lie on the boundary. -/
theorem exterior_uniformization_of_pointed_ball_map {f : ℂ → ℂ}
    (hd : DifferentiableOn ℂ f (ball 0 1))
    (hb : BijOn f (ball 0 1) (insert 0 ((fun z : ℂ ↦ (z - q)⁻¹) '' U)))
    (h0 : f 0 = 0) (hq : q ∉ U) :
    DifferentiableOn ℂ (fun z ↦ q + (f z⁻¹)⁻¹) (closedBall 0 1)ᶜ ∧
    BijOn (fun z ↦ q + (f z⁻¹)⁻¹) (closedBall 0 1)ᶜ U ∧
    Tendsto (fun z ↦ q + (f z⁻¹)⁻¹) (cobounded ℂ) (cobounded ℂ) := by
  have hne : (0 : ℂ) ∉ (fun z : ℂ ↦ (z - q)⁻¹) '' U := by
    rintro ⟨z, hz, he⟩
    exact hq ((sub_eq_zero.mp (inv_eq_zero.mp he)) ▸ hz)
  have hm := hb.sdiff_singleton (mem_ball_self zero_lt_one)
  rw [h0, insert_sdiff_of_mem _ (mem_singleton _), sdiff_singleton_eq_self hne] at hm
  have hinv := TauCeti.bijOn_inv_compl_closedBall_one (𝕜 := ℂ)
  have hm' := hm.comp hinv
  refine ⟨?_, (TauCeti.bijOn_add_inv_image_inv_sub U).comp hm', ?_⟩
  · have hi : DifferentiableOn ℂ (fun z : ℂ ↦ z⁻¹) (closedBall 0 1)ᶜ := by
      refine differentiableOn_id.inv ?_
      rintro z hz rfl
      exact hz (mem_closedBall_self zero_le_one)
    exact (differentiableOn_const q).add ((hd.comp hi (hinv.mapsTo.mono_right sdiff_subset)).inv
      fun _ hz ↦ ne_of_mem_of_not_mem (hm'.mapsTo hz) hne)
  · have ht : Tendsto f (𝓝[≠] 0) (𝓝[≠] 0) := by
      refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
      · have hc := hd.continuousOn.continuousAt (ball_mem_nhds 0 zero_lt_one)
        rw [ContinuousAt, h0] at hc
        exact hc.mono_left nhdsWithin_le_nhds
      · filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
          (ball_mem_nhds 0 zero_lt_one)] with z hz hz'
        exact ne_of_mem_of_not_mem (hm.mapsTo ⟨hz', hz⟩) hne
    exact (tendsto_const_add_cobounded q).comp
      (tendsto_inv₀_nhdsNE_zero.comp (ht.comp tendsto_inv₀_cobounded'))

end TopologyByExample
