/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Cone.Pole
public import TopologyByExample.Theorems.FixedPointCancellation.Cone.Remove
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Linarith

/-!
# Fixed point removal by a meridian test on the boundary

For a pole with suitable incoming and outgoing exclusions, it
suffices to control returns between points of the boundary sphere.
A single linear height increasing on all such returns suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Cone

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [ProperSpace V]
  {X : Type} [MetricSpace X]
  {e : V → X} {f : X → X} {a : V}

/-- Removal follows when no boundary return moves down its meridian to the pole. -/
theorem remove_of_meridian (he : IsOpenEmbedding e) (hf : Continuous f) (ha : ‖a‖ = 1)
    (hi : ∀ x : V, ‖x‖ ≤ 1 → f (e x) ≠ e a)
    (ho : ∀ y : V, ‖y‖ ≤ 1 → f (e (-a)) ≠ e y)
    (hm : ∀ x y : V, ‖x‖ = 1 → ‖y‖ = 1 → f (e x) = e y →
      ∀ t ∈ Icc (0 : ℝ) 1, ∀ s ∈ Ioc (0 : ℝ) 1, t • x + (1 - t) • a ≠ s • y) :
    ∃ F ∈ Isotopy.supportedIn (e '' ball 0 1),
      (∀ z, F.map 1 (f z) = z ↔ f z = z ∧ z ∉ e '' closedBall 0 1) ∧
      ∀ z ∉ e '' closedBall 0 1, F.map 1 =ᶠ[𝓝 z] id :=
  remove he hf (continuous_tip a) (separates_tip ha hi ho hm) (approximable_tip ha)

/-- Two escape conditions at opposite poles and strict increase of a
linear height on boundary returns suffice for removal on a ball. -/
theorem remove_of_height (he : IsOpenEmbedding e) (hf : Continuous f) (ha : ‖a‖ = 1)
    (hi : ∀ x : V, ‖x‖ ≤ 1 → f (e x) ≠ e a)
    (ho : ∀ y : V, ‖y‖ ≤ 1 → f (e (-a)) ≠ e y)
    (L : V →ₗ[ℝ] ℝ) (hL : L a = -1) (hb : ∀ x, |L x| ≤ ‖x‖)
    (hu : ∀ x y : V, ‖x‖ = 1 → ‖y‖ = 1 → f (e x) = e y → L x < L y) :
    ∃ F ∈ Isotopy.supportedIn (e '' ball 0 1),
      (∀ z, F.map 1 (f z) = z ↔ f z = z ∧ z ∉ e '' closedBall 0 1) ∧
      ∀ z ∉ e '' closedBall 0 1, F.map 1 =ᶠ[𝓝 z] id := by
  apply remove_of_meridian he hf ha hi ho
  intro x y hx hy h t ht s hs heq
  have hst := abs_norm_sub_norm_le (s • y) (t • x)
  rw [norm_smul, Real.norm_of_nonneg hs.1.le, hy, mul_one, norm_smul,
    Real.norm_of_nonneg ht.1, hx, mul_one, ← heq, add_sub_cancel_left, norm_smul,
    Real.norm_of_nonneg (sub_nonneg.mpr ht.2), ha, mul_one, abs_sub_comm] at hst
  have hxy : (t - s) * L x ≤ 1 - t := by
    refine (le_abs_self _).trans ?_
    rw [abs_mul]
    exact (mul_le_of_le_one_right (abs_nonneg _) ((hb x).trans hx.le)).trans hst
  have hl := congrArg L heq
  simp only [map_add, map_smul, smul_eq_mul, hL] at hl
  nlinarith [mul_lt_mul_of_pos_left (hu x y hx hy h) hs.1]

assert_standard_axioms remove_of_meridian
assert_standard_axioms remove_of_height

end TopologyByExample.FixedPointIndex.Cancellation.Cone
