/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathAmenability.Slope
public import TopologyByExample.Theorems.PathAmenability.Arcs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Lipschitz arcs in orthogonal groups

The operators exchanging the two coefficients depend Lipschitz continuously on the
parameter. The lower bound on the norm of the input linear combination keeps the
Lipschitz constant proportional to the original displacement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Function Set Topology

namespace TopologyByExample.PathAmenability

noncomputable section

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

open unitInterval
open scoped NNReal

namespace Model

variable {K : Type} [Group K] [MetricSpace K] (P : Model K E) {g : K}

private theorem speed (hg : dist g 1 ≤ 1) (p : I → K)
    (hp : ∀ t : I, ∀ x, P.op (p t) (slope (P.op g) t x) = slope (P.op g) (-t.val) x)
    (s t : I) : dist (p s) (p t) ≤ 2 * dist g 1 * dist s t := by
  apply (P.dist_le (by positivity)).mpr
  intro y
  obtain ⟨x, rfl⟩ := (P.slope_bijective hg t.property).2 y
  rw [← dist_eq_norm]
  refine (dist_triangle _ (P.op (p s) (slope (P.op g) s x)) _).trans ?_
  rw [dist_eq_norm, ← map_sub, P.orth, slope_diff, hp, hp, dist_eq_norm, slope_diff,
    neg_sub_neg, abs_sub_comm (t : ℝ) s, ← Real.dist_eq, ← Subtype.dist_eq]
  have h := (P.displacement g x).trans
    (mul_le_mul_of_nonneg_left (P.slope_lower hg t.property x) dist_nonneg)
  exact (add_le_add (mul_le_mul_of_nonneg_left h dist_nonneg)
    (mul_le_mul_of_nonneg_left h dist_nonneg)).trans_eq (by ring)

include P

/-- An orthogonal transformation of operator distance at most one from the identity
is joined to it by an arc with Lipschitz constant at most twice that distance. -/
theorem arc (hg : dist g 1 ≤ 1) :
    ∃ p : I → K, p 0 = 1 ∧ p 1 = g ∧
      ∀ s t, dist (p s) (p t) ≤ 2 * dist g 1 * dist s t := by
  choose p hp using fun t : I ↦ P.exchange hg t.property
  refine ⟨p, ?_, ?_, P.speed hg p hp⟩
  · apply P.iso.injective
    apply ContinuousLinearMap.ext
    intro y
    obtain ⟨x, rfl⟩ := (P.slope_bijective hg (0 : I).property).2 y
    rw [P.one, hp]
    simp
  · apply P.iso.injective
    apply ContinuousLinearMap.ext
    intro y
    obtain ⟨x, rfl⟩ := (P.slope_bijective hg (1 : I).property).2 y
    rw [hp]
    simp [slope_apply, map_smul]

/-- The compact orthogonal group has arbitrarily small Lipschitz arcs. -/
theorem smallArcs : SmallArcs K := by
  intro d hd
  refine ⟨min 1 (d / 2), by positivity, fun x y hxy ↦ ?_⟩
  let g := x⁻¹ * y
  have he : dist g 1 = dist x y := by
    rw [← P.dist_left x g 1, mul_one, show x * g = y from mul_inv_cancel_left _ _, dist_comm]
  obtain ⟨p, h0, h1, hp⟩ := P.arc (g := g) (he.trans_le (hxy.le.trans (min_le_left _ _)))
  refine ⟨fun t ↦ x * p t, 2, LipschitzWith.of_dist_le_mul fun s t ↦ ?_, ?_, ?_, fun t ↦ ?_⟩
  · rw [P.dist_left, NNReal.coe_ofNat]
    exact (hp s t).trans (mul_le_mul_of_nonneg_right
      (mul_le_of_le_one_right (by norm_num) (he.trans_le (hxy.le.trans (min_le_left _ _))))
      dist_nonneg)
  · simp only [h0, mul_one]
  · simp only [h1, g, mul_inv_cancel_left]
  have ht : dist t 0 ≤ 1 := by
    rw [Subtype.dist_eq, Real.dist_eq, show ((0 : I) : ℝ) = 0 from rfl, sub_zero,
      abs_of_nonneg t.property.1]
    exact t.property.2
  have h := (hp t 0).trans (mul_le_of_le_one_right (by positivity) ht)
  rw [h0, he] at h
  rw [← P.dist_left x (p t) 1, mul_one] at h
  linarith [lt_min_iff.mp hxy]

end Model

end

end TopologyByExample.PathAmenability
