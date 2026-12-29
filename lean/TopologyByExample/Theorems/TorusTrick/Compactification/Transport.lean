/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusTrick.Compactification.Estimate
public import TopologyByExample.Theorems.TorusTrick.Compactification.Inverse
import Mathlib.Tactic.Linarith

/-!
# Transporting a homeomorphism to the open ball

Transport by the radial map and extend by the identity. The original
displacement bound becomes a continuous bound vanishing on the exterior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Filter Topology

namespace TopologyByExample.FixedPointIndex.TorusTrick.Compactifier

variable (s : Compactifier) {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (H : V ≃ₜ V) {x : V} {M : ℝ}

/-- Conjugation by the radial map on the open ball, extended by the identity. -/
def transport (x : V) : V := if ‖x‖ < s.R then s.pack (H (s.unpack x)) else x

theorem transport_inner (hx : ‖x‖ < s.R) : s.transport H x = s.pack (H (s.unpack x)) :=
  ite_eq_left hx

theorem transport_outer (hx : s.R ≤ ‖x‖) : s.transport H x = x :=
  ite_eq_right hx.not_gt

theorem transport_core (hx : ‖x‖ ≤ s.r) (hy : ‖H x‖ ≤ s.r) : s.transport H x = H x := by
  rw [s.transport_inner H (hx.trans_lt s.lt), s.unpack_fixed hx, s.pack_fixed hy]

theorem transport_ray (hx : ∀ t : ℝ, 1 ≤ t → H (t • x) = t • x) : s.transport H x = x := by
  rcases lt_or_ge ‖x‖ s.R with hl | hl
  · have he : H (s.unpack x) = s.unpack x := hx _ (s.one_le_inv_weight hl)
    rw [s.transport_inner H hl, he, s.pack_unpack hl]
  · exact s.transport_outer H hl

theorem transport_left : LeftInverse (s.transport H.symm) (s.transport H) := by
  intro x
  rcases lt_or_ge ‖x‖ s.R with hx | hx
  · rw [s.transport_inner H hx, s.transport_inner H.symm (s.pack_lt _),
      s.unpack_pack, H.symm_apply_apply, s.pack_unpack hx]
  · rw [s.transport_outer H hx, s.transport_outer H.symm hx]

/-- A pointwise bound tending to zero at the boundary. -/
theorem transport_bound (hH : ∀ x, dist (H x) x ≤ M) (x : V) :
    dist (s.transport H x) x ≤ 2 * max (s.weight x) 0 * M := by
  rcases lt_or_ge ‖x‖ s.R with hx | hx
  · have he := s.pack_dist (H (s.unpack x)) (s.unpack x)
    rw [s.pack_unpack hx, s.factor_unpack hx] at he
    rw [s.transport_inner H hx, max_eq_left (s.weight_pos hx).le]
    exact he.trans (mul_le_mul_of_nonneg_left (hH _) (mul_nonneg zero_le_two (s.weight_pos hx).le))
  · rw [s.transport_outer H hx, dist_self, max_eq_right (s.weight_nonpos hx), mul_zero, zero_mul]

theorem transport_dist (hH : ∀ x, dist (H x) x ≤ M) (x : V) :
    dist (s.transport H x) x ≤ 2 * M := by
  have hm : 0 ≤ M := dist_nonneg.trans (hH x)
  have hl : max (s.weight x) 0 ≤ 1 := max_le (s.weight_le x) zero_le_one
  exact (s.transport_bound H hH x).trans
    (mul_le_mul_of_nonneg_right (mul_le_of_le_one_right zero_le_two hl) hm)

/-- Bounded displacement suffices for continuity even at the boundary. -/
theorem continuous_transport (hH : ∀ x, dist (H x) x ≤ M) : Continuous (s.transport H) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  rcases lt_or_ge ‖x‖ s.R with hx | hx
  · have hi := H.continuous.continuousAt.comp (s.continuousAt_unpack hx)
    refine (s.continuous_pack.continuousAt.comp hi).congr ?_
    filter_upwards [(isOpen_lt continuous_norm continuous_const).mem_nhds hx] with y hy
    exact (s.transport_inner H hy).symm
  · rw [ContinuousAt, s.transport_outer H hx, tendsto_iff_dist_tendsto_zero]
    let f (y : V) := 2 * max (s.weight y) 0 * M + dist y x
    have hc : Continuous f := by
      have hw : Continuous (s.weight : V → ℝ) := s.continuous_weight
      unfold f
      fun_prop
    have he : f x = 0 := by
      simp only [f, max_eq_right (s.weight_nonpos hx), mul_zero, zero_mul, dist_self, zero_add]
    have ht : Tendsto f (𝓝 x) (𝓝 0) := he ▸ hc.tendsto x
    exact tendsto_const_nhds.squeeze ht (fun _ ↦ dist_nonneg) (fun y ↦
      (dist_triangle _ y _).trans (add_le_add (s.transport_bound H hH y) le_rfl))

end TopologyByExample.FixedPointIndex.TorusTrick.Compactifier
