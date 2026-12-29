/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceOuterCollar
public import TopologyByExample.Theorems.SurfaceRegular
import Mathlib.Topology.Order.IntermediateValue

/-!
# Choosing the exterior side of a circle

If a continuous injection on a collar sends its boundary to the
unit circle, its open part stays on a single side. Complex inversion
interchanges the two sides and is regular away from zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

open Metric

variable {r : ℝ} {g : ℂ → ℂ}

/-- A map of a closed inner boundary and its exterior collar into the
plane with the indicated orientation of the sides. -/
structure CollarMap (r : ℝ) (g : ℂ → ℂ) : Prop where
  /-- The unit circle maps onto itself bijectively. -/
  bij : BijOn g (sphere 0 1) (sphere 0 1)
  /-- Injectivity on the collar. -/
  inj : InjOn g (collar r)
  /-- Continuity on the collar. -/
  cont : ContinuousOn g (collar r)
  /-- Exterior points stay exterior. -/
  outer : ∀ z ∈ outside r, 1 < ‖g z‖

private theorem side (hr : 1 < r) (hs : SurjOn g (sphere 0 1) (sphere 0 1))
    (hi : InjOn g (collar r)) (hc : ContinuousOn g (collar r)) :
    (∀ z ∈ outside r, 1 < ‖g z‖) ∨ (∀ z ∈ outside r, ‖g z‖ < 1) := by
  have hn (z : ℂ) (hz : z ∈ outside r) : ‖g z‖ ≠ 1 := by
    intro he
    obtain ⟨w, hw, h⟩ := hs (mem_sphere_zero_iff_norm.mpr he)
    obtain rfl := hi (sphere_subset_collar hr hw) (outside_subset r hz) h
    exact hz.1.ne' (mem_sphere_zero_iff_norm.mp hw)
  refine or_iff_not_imp_left.mpr fun h ↦ ?_
  push Not at h
  obtain ⟨x, hx, hle⟩ := h
  intro y hy
  by_contra! hge
  obtain ⟨z, hz, he⟩ := (preconnected_outside r).intermediate_value hx hy
    (hc.norm.mono (outside_subset r)) (show (1 : ℝ) ∈ Icc ‖g x‖ ‖g y‖ from ⟨hle, hge⟩)
  exact hn z hz he

private theorem regular_inv {z : ℂ} (hz : z ≠ 0) : Regular (fun w ↦ w⁻¹) z :=
  Regular.of_leftInverse (g := fun w ↦ w⁻¹)
    (contDiffAt_id.inv hz) (contDiffAt_id.inv (inv_ne_zero hz))
    (Eventually.of_forall inv_inv)

theorem choose_side (hr : 1 < r) (hb : BijOn g (sphere 0 1) (sphere 0 1))
    (hi : InjOn g (collar r)) (hc : ContinuousOn g (collar r))
    (hn : ∀ z ∈ collar r, g z ≠ 0) :
    ∃ J : ℂ → ℂ, CollarMap r (J ∘ g) ∧ ∀ z ∈ collar r, Regular J (g z) := by
  rcases side hr hb.surjOn hi hc with hu | hu
  · exact ⟨id, ⟨hb, hi, hc, hu⟩, fun _ _ ↦ Regular.identity _⟩
  have hs : BijOn (fun z : ℂ ↦ z⁻¹) (sphere 0 1) (sphere 0 1) := by
    have hm : MapsTo (fun z : ℂ ↦ z⁻¹) (sphere 0 1) (sphere 0 1) := by
      intro z hz
      rw [mem_sphere_zero_iff_norm, norm_inv, mem_sphere_zero_iff_norm.mp hz, inv_one]
    exact ⟨hm, inv_injective.injOn, fun z hz ↦ ⟨z⁻¹, hm hz, inv_inv _⟩⟩
  refine ⟨fun z ↦ z⁻¹, ⟨hs.comp hb, inv_injective.injOn.comp hi (mapsTo_univ _ _), ?_, ?_⟩,
    fun z hz ↦ regular_inv (hn z hz)⟩
  · exact hc.inv₀ hn
  intro z hz
  rw [comp_apply, norm_inv]
  exact (one_lt_inv₀ (norm_pos_iff.mpr (hn z (outside_subset r hz)))).mpr (hu z hz)

end TopologyByExample.FixedPointIndex.Surface
