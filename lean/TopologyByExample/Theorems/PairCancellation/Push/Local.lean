/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCrossing.Free
import TopologyByExample.Theorems.FixedPointAlexander
import TopologyByExample.Theorems.TorusTrick.Compactification

/-!
# Localising a bounded homeomorphism at the start of a fixed ray

Radial compactification preserves the entire ray. Alexander's trick
then gives an isotopy supported in a prescribed neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Filter Topology

namespace TopologyByExample.FixedPointIndex.Cancellation.Three.Push

open Crossing

local notation "V" => ℝ × ℝ × ℝ

theorem carry {E : Type} [MetricSpace E] {U : Set E} {K : E ≃ₜ E} {J : Isotopy E}
    (h : Supported J (K ⁻¹' U)) : Supported (J.conjugate K) U := by
  obtain ⟨A, ha, hs, hj⟩ := h
  refine ⟨K '' A, ha.image K.continuous, image_subset_iff.mpr hs, fun t x hx ↦ ?_⟩
  have hn : K.symm x ∉ A := fun hm ↦ hx ⟨_, hm, K.apply_symm_apply _⟩
  exact (congrArg K (hj t _ hn)).trans (K.apply_symm_apply _)

/-- Localise a bounded homeomorphism at zero without changing a ray
which it fixes pointwise. -/
theorem localize_zero {K : V ≃ₜ V} {M : ℝ} {U : Set V} (hu : U ∈ 𝓝 0)
    (hd : ∀ x, dist (K x) x ≤ M) (ha : ∀ t : ℝ, 0 ≤ t → K (t, 0) = (t, 0)) :
    ∃ J : Isotopy V, Supported J U ∧ (∀ᶠ x in 𝓝 0, J.map 1 x = K x) ∧
      ∀ t : ℝ, 0 ≤ t → J.map 1 (t, 0) = (t, 0) := by
  obtain ⟨R, hr, hs⟩ := nhds_basis_closedBall.mem_iff.mp hu
  obtain ⟨B, hb, he, hfix⟩ := TorusTrick.compactify (half_pos hr) (half_lt_self hr) K hd
  obtain ⟨J, hj, hi⟩ := Isotopy.alexander (p := 0) (φ := B) hr
    fun x hx ↦ hb _ (le_of_not_gt fun h ↦ hx (mem_ball_zero_iff.mpr h))
  refine ⟨J, ⟨_, isCompact_closedBall _ _, hs,
    fun t x hx ↦ hj t x fun h ↦ hx (ball_subset_closedBall h)⟩, ?_, ?_⟩
  · have ht : Tendsto K (𝓝 0) (𝓝 0) := by
      have h₀ : K 0 = 0 := ha 0 le_rfl
      simpa only [h₀] using K.continuous.tendsto 0
    have hm := closedBall_mem_nhds (0 : V) (half_pos hr)
    filter_upwards [hm, ht.eventually hm] with x hx hx'
    rw [hi]
    exact he _ (mem_closedBall_zero_iff.mp hx) (mem_closedBall_zero_iff.mp hx')
  intro t ht
  rw [hi]
  apply hfix
  intro s hs
  change K (s * t, s • (0 : ℝ × ℝ)) = (s * t, s • (0 : ℝ × ℝ))
  rw [smul_zero]
  exact ha _ (mul_nonneg (zero_le_one.trans hs) ht)

end TopologyByExample.FixedPointIndex.Cancellation.Three.Push
