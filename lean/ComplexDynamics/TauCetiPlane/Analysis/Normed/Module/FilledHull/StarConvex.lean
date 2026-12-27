/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.Basic
public import TauCetiPlane.Analysis.Normed.Module.FilledHull

/-!
# Star-convex sets have no bounded complementary components

A ray in the complement of a set witnesses that its initial point lies outside the filled hull.
For a set star-convex about `x`, every point `y` in its complement admits such a ray. Continuing
from `y` in the direction `y - x` cannot return to the set, since the segment back to `x` would
then contain `y`.

This gives a geometric proof of the no-holes condition used to construct holomorphic primitives on
star-convex plane domains. Neither boundedness nor openness is needed for the geometric argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Metric Set

namespace TauCeti

/-- A ray disjoint from `K` places its initial point outside the filled hull of `K`.
The positive seminorm of the direction ensures the ray is unbounded. -/
theorem notMem_filledHull_of_ray {E : Type*} [SeminormedAddCommGroup E] [NormedSpace ℝ E]
    {K : Set E} {y v : E} (hv : 0 < ‖v‖) (hray : ∀ t : ℝ, 0 ≤ t → y + t • v ∉ K) :
    y ∉ filledHull K := by
  let f : ℝ → E := fun t => y + t • v
  have hf : Continuous f := by unfold f; fun_prop
  have hy : y ∈ f '' Ici 0 := ⟨0, self_mem_Ici, by simp [f]⟩
  have hsub : f '' Ici 0 ⊆ Kᶜ := image_subset_iff.2 fun t ht => hray t ht
  have hcomp := (isPreconnected_Ici.image f hf.continuousOn).subset_connectedComponentIn hy hsub
  intro h
  obtain ⟨R, hR⟩ := ((mem_filledHull_iff.mp h).subset hcomp).subset_closedBall y
  have ht : 0 < (|R| + 1) / ‖v‖ := by positivity
  have hle := mem_closedBall.mp (hR (mem_image_of_mem f (mem_Ici.mpr ht.le)))
  rw [show f _ = y + ((|R| + 1) / ‖v‖) • v from rfl, dist_eq_norm, add_sub_cancel_left,
    norm_smul, Real.norm_eq_abs, abs_of_pos ht, div_mul_cancel₀ _ hv.ne'] at hle
  linarith [le_abs_self R]

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [Nontrivial E] {K : Set E}

/-- Filling leaves every star-convex set in a nontrivial real normed space unchanged. -/
theorem filledHull_eq_self_of_starConvex {x : E} (hK : StarConvex ℝ x K) : filledHull K = K := by
  rcases K.eq_empty_or_nonempty with rfl | hne
  · exact filledHull_empty
  refine Subset.antisymm (fun y hy => ?_) subset_filledHull
  by_contra hyK
  have hyx : y ≠ x := fun h => hyK (h.symm ▸ hK.mem hne)
  refine notMem_filledHull_of_ray (norm_pos_iff.mpr (sub_ne_zero.mpr hyx)) ?_ hy
  intro t ht h
  have h' : x + (1 + t) • (y - x) ∈ K := by
    simpa [add_smul, ← add_assoc] using h
  have ht₁ : 1 ≤ 1 + t := le_add_of_nonneg_right ht
  have ht₀ := zero_lt_one.trans_le ht₁
  have hseg := hK.add_smul_mem h' (inv_nonneg.mpr ht₀.le) (inv_le_one_of_one_le₀ ht₁)
  exact hyK (by simpa [smul_smul, ht₀.ne'] using hseg)

/-- A convex set has no bounded complementary components, including in dimension one. -/
theorem filledHull_eq_self_of_convex (hK : Convex ℝ K) : filledHull K = K := by
  rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact filledHull_empty
  exact filledHull_eq_self_of_starConvex (hK.starConvex hx)

end TauCeti
