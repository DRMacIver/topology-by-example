/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Covariant.ShearTest
import TopologyByExample.Theorems.Banach.Covariant.LipschitzOrbit
import TopologyByExample.Theorems.Banach.Covariant.OrbitDerivative
import TopologyByExample.Theorems.Banach.Covariant.OrbitKernel
import TopologyByExample.Theorems.Banach.Covariant.HilbertMinimum

/-!
# Fixed translations for covariant orthogonal pairs

If all bounded additive intertwiners annihilate a direction, translation
in that direction fixes every invariant vector. This follows by smoothing
invariant vectors, differentiating their orbits weakly and using the
telescoping estimate. In particular, each family of shears gives a
translation whose displacement is bounded by twice the orbit radius
under the acting group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Banach.UniformlyBoundedAction

variable {G K V : Type*} [Group G] [TopologicalSpace G]
  [NormedAddCommGroup K] [InnerProductSpace ℝ K]
  [NormedAddCommGroup V] [InnerProductSpace ℝ V] [CompleteSpace V]
  {π : UniformlyBoundedAction G K} {U : IsometricRepresentation K V}
  {R : StrongLinearAction G V} {v : V}

omit [CompleteSpace V] [InnerProductSpace ℝ K] in
private theorem displacement_le {K' : Type*} [NormedAddCommGroup K']
    {T : IsometricRepresentation K' V} {x : K'} {z : V} (hz : T.act x z = z) :
    ‖T.act x v - v‖ ≤ 2 * ‖z - v‖ := by
  have h := norm_sub_le_norm_sub_add_norm_sub (T.act x v) (T.act x z) v
  rw [← map_sub, T.norm_act, hz, norm_sub_rev v z, ← two_mul] at h
  exact h

/-- Whenever bounded additive intertwiners vanish in a given direction,
translation in that direction fixes every invariant vector. -/
theorem Covariant.fixed_of_intertwiners (h : π.Covariant U R) (hv : ∀ g, R.act g v = v)
    {x : K} (hx : ∀ (d : K →+ V) (B : ℝ), 0 ≤ B → (∀ t, ‖d t‖ ≤ B * ‖t‖) →
      (∀ g t, d (π.act g t) = R.act g (d t)) → d x = 0) : U.act x v = v := by
  by_contra hn
  have hp : 0 < ‖U.act x v - v‖ := norm_sub_pos_iff.mpr hn
  obtain ⟨z, B, hB, hz, hf, hb⟩ := h.exists_lipschitz_fixed hv (half_pos (half_pos hp))
  obtain ⟨d, hd, he, hw⟩ := h.exists_additive hf hb
  have he' := hx d B hB hd he
  have hz' : U.act x z = z := by
    refine U.act_eq_of_difference (U.norm_difference_le hb x) fun w ↦ ?_
    simpa only [he', inner_zero_right] using hw x w
  linarith [displacement_le (v := v) hz']

/-- The shear direction fixes every invariant vector. -/
theorem Shears.fixed (s : π.Shears) (h : π.Covariant U R) (hv : ∀ g, R.act g v = v) :
    U.act s.x v = v := by
  refine h.fixed_of_intertwiners hv fun d _ hB hb he ↦ s.map_eq_zero d hB hb ?_
  intro g t
  rw [he, LinearIsometry.norm_map]

/-- A short orbit under the acting group bounds displacement under
translation in the shear direction. -/
theorem Shears.displacement_le (s : π.Shears) (h : π.Covariant U R)
    {ε : ℝ} (hε : ∀ g, ‖R.act g v - v‖ ≤ ε) : ‖U.act s.x v - v‖ ≤ 2 * ε := by
  obtain ⟨w, hw, hf⟩ := R.exists_fixed_of_small_orbit hε
  exact (UniformlyBoundedAction.displacement_le (s.fixed h hf)).trans
    (mul_le_mul_of_nonneg_left hw zero_le_two)

end TopologyByExample.Banach.UniformlyBoundedAction
