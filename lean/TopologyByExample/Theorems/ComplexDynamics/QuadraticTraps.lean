/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.OpenMapping
public import TopologyByExample.Theorems.NestedPreimages
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticDynamics

/-!
# Connected filled Julia sets and the first escaping level

The quadratic is open and closed with a singleton fibre over its critical value. This
gives connected finite inverse images of a disc as long as the critical value stays in
it. If the critical point never escapes, their intersection is connected. If it escapes,
the last connected domain before splitting still contains the whole filled Julia set,
but its closure omits the critical value.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Metric Function

namespace TopologyByExample

variable {c z : ℂ} {R : ℝ}

/-- Quadratic maps are continuous. -/
theorem continuous_quadraticMap (c : ℂ) : Continuous (quadraticMap c) :=
  (continuous_id.pow 2).add continuous_const

/-- A quadratic map is open. -/
theorem isOpenMap_quadraticMap (c : ℂ) : IsOpenMap (quadraticMap c) :=
  (Homeomorph.addRight c).isOpenMap.comp (Complex.isOpenQuotientMap_pow 2).isOpenMap

/-- A quadratic map is closed. -/
theorem isClosedMap_quadraticMap (c : ℂ) : IsClosedMap (quadraticMap c) :=
  (Homeomorph.addRight c).isClosedMap.comp (isClosedMap_pow ℂ 2)

/-- The critical value has exactly one inverse image. -/
theorem preimage_quadraticMap_self (c : ℂ) : quadraticMap c ⁻¹' {c} = {0} := by
  ext z
  simp [quadraticMap, MLC.f]

/-- A round disc of at least the escape radius contains its own inverse image. -/
theorem preimage_quadraticMap_closedBall_subset (hR : max 2 ‖c‖ ≤ R) :
    quadraticMap c ⁻¹' closedBall 0 R ⊆ closedBall 0 R := by
  intro z hz
  rw [mem_preimage, mem_closedBall, dist_zero_right] at hz
  rw [mem_closedBall, dist_zero_right]
  have h := norm_sub_le (z ^ 2 + c) c
  rw [add_sub_cancel_right, norm_pow] at h
  obtain ⟨h₂, hc⟩ := max_le_iff.mp hR
  change ‖z ^ 2 + c‖ ≤ R at hz
  nlinarith

/-- Enlarging the radius makes the inverse image lie strictly in the disc. -/
theorem preimage_quadraticMap_closedBall_subset_ball (hR : max 2 ‖c‖ < R) :
    quadraticMap c ⁻¹' closedBall 0 R ⊆ ball 0 R := by
  intro z hz
  rw [mem_preimage, mem_closedBall, dist_zero_right] at hz
  rw [mem_ball, dist_zero_right]
  have h := norm_sub_le (z ^ 2 + c) c
  rw [add_sub_cancel_right, norm_pow] at h
  obtain ⟨h₂, hc⟩ := max_lt_iff.mp hR
  change ‖z ^ 2 + c‖ ≤ R at hz
  nlinarith

/-- A bounded critical orbit implies a connected filled Julia set. -/
theorem isConnected_filledJuliaSet_of_mem (hc : c ∈ mandelbrotSet) :
    IsConnected (filledJuliaSet c) := by
  refine isConnected_boundedOrbitSet (continuous_quadraticMap c)
    (isOpenMap_quadraticMap c) (isClosedMap_quadraticMap c) (isCompact_closedBall _ _)
    isBounded_closedBall (convex_closedBall _ _).isPreconnected
    (preimage_quadraticMap_closedBall_subset le_rfl) (filledJuliaSet_subset c)
    (mem_mandelbrotSet_iff_self.mp hc) ?_
  rw [preimage_quadraticMap_self]
  exact isPreconnected_singleton

/-- Before the critical value leaves an open disc, inverse images of that disc
are preconnected. -/
theorem isPreconnected_quadraticMap_level {n : ℕ}
    (h : ∀ k < n, ‖(quadraticMap c)^[k] c‖ < R) :
    IsPreconnected ((quadraticMap c)^[n] ⁻¹' ball 0 R) := by
  apply isPreconnected_iterate_preimage (isOpenMap_quadraticMap c) (isClosedMap_quadraticMap c)
    (convex_ball _ _).isPreconnected (y := c)
  · rw [preimage_quadraticMap_self]
    exact isPreconnected_singleton
  · simpa only [mem_ball, dist_zero_right] using h

/-- At any level a larger disc still pulls back strictly under one more iteration. -/
theorem preimage_closure_quadraticMap_level_subset (hR : max 2 ‖c‖ < R) (n : ℕ) :
    quadraticMap c ⁻¹' closure ((quadraticMap c)^[n] ⁻¹' ball 0 R) ⊆
      (quadraticMap c)^[n] ⁻¹' ball 0 R := by
  have h : closure ((quadraticMap c)^[n] ⁻¹' ball 0 R) ⊆
      (quadraticMap c)^[n] ⁻¹' closedBall 0 R :=
    closure_minimal (preimage_mono ball_subset_closedBall)
      (isClosed_closedBall.preimage ((continuous_quadraticMap c).iterate n))
  intro z hz
  apply preimage_quadraticMap_closedBall_subset_ball hR
  rw [mem_preimage, ← iterate_succ_apply' (quadraticMap c) n z]
  exact h hz

/-- A first escape can be arranged with strict inequalities on both sides by
choosing the radius after the first crossing of a preliminary radius. -/
theorem exists_strict_escape_level (hc : c ∉ mandelbrotSet) :
    ∃ (n : ℕ) (R : ℝ), max 2 ‖c‖ < R ∧ R < ‖(quadraticMap c)^[n] c‖ ∧
      ∀ k < n, ‖(quadraticMap c)^[k] c‖ < R := by
  have hex : ∃ n : ℕ, max 2 ‖c‖ < ‖(quadraticMap c)^[n] c‖ := by
    by_contra! h
    exact hc (mem_mandelbrotSet_iff_self.mpr (mem_filledJuliaSet_iff.mpr h))
  obtain ⟨R, hR, hR'⟩ := exists_between (Nat.find_spec hex)
  exact ⟨Nat.find hex, R, hR, hR', fun k hk ↦ (not_lt.mp (Nat.find_min hex hk)).trans_lt hR⟩

end TopologyByExample
