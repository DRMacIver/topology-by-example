/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.Window
import Mathlib.Analysis.Convex.GaugeRescale

/-!
# Disk coordinates for the cube slices

Use linear coordinates on the tangent space and then rescale radially.
The open unit ball parametrises the relative interior of the slice.
This construction also works for a zero-dimensional tangent space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

open Set Metric

variable {ι : Type*} [Fintype ι] (v : Plane ι)

/-- A homeomorphism carrying the open ball to the allowed variations. -/
theorem exists_rescale :
    ∃ e : (Fin (height v) → ℝ) ≃ₜ tangent v, e '' ball 0 1 = window v := by
  let L : (Fin (height v) → ℝ) ≃ₗ[ℝ] tangent v :=
    LinearEquiv.ofFinrankEq _ _ (by rw [Module.finrank_pi, Fintype.card_fin]; rfl)
  let e := L.toContinuousLinearEquiv
  let U := e ⁻¹' window v
  have ho : IsOpen U := (window_open v).preimage e.continuous
  have hz : (interior U).Nonempty := by
    rw [ho.interior_eq]
    exact ⟨0, by change e 0 ∈ window v; rw [map_zero]; exact zero_mem_window v⟩
  have hc : Convex ℝ U := (window_convex v).linear_preimage L.toLinearMap
  have hb : Bornology.IsBounded U := e.antilipschitzWith.isBounded_preimage (window_bounded v)
  obtain ⟨h, he, -, -⟩ := exists_homeomorph_image_interior_closure_frontier_eq_unitBall hc hz hb
  rw [ho.interior_eq] at he
  refine ⟨h.symm.trans e.toHomeomorph, ?_⟩
  change (e ∘ h.symm) '' ball 0 1 = _
  rw [image_comp, Homeomorph.image_symm, ← he, preimage_image_eq _ h.injective]
  exact image_preimage_eq _ e.surjective

/-- Disk coordinates on the tangent space. -/
def rescale : (Fin (height v) → ℝ) ≃ₜ tangent v := (exists_rescale v).choose

theorem rescale_image : rescale v '' ball 0 1 = window v := (exists_rescale v).choose_spec

theorem rescale_mem_iff {z : Fin (height v) → ℝ} :
    rescale v z ∈ window v ↔ z ∈ ball 0 1 := by
  rw [← rescale_image, (rescale v).injective.mem_set_image]

theorem rescale_closed {z : Fin (height v) → ℝ} (hz : z ∈ closedBall 0 1) :
    rescale v z ∈ closure (window v) := by
  rw [← rescale_image, ← Homeomorph.image_closure, closure_ball _ one_ne_zero]
  exact mem_image_of_mem _ hz

end TopologyByExample.TwistedTorus
