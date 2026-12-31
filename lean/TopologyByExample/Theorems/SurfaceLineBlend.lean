/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-!
# Blending an increasing real homeomorphism with the identity

Linear interpolation remains a homeomorphism, and preimages of a
bounded interval stay in a fixed bounded interval throughout the motion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Surface

/-- Interpolation with the identity. -/
def lineBlend (f : ℝ → ℝ) (t : I) (x : ℝ) := (1 - (t : ℝ)) * f x + (t : ℝ) * x

variable {f : ℝ → ℝ}

theorem continuous_lineBlend (hc : Continuous f) :
    Continuous (fun p : I × ℝ ↦ lineBlend f p.1 p.2) := by
  unfold lineBlend
  fun_prop

theorem monotone_lineBlend (hi : StrictMono f) (t : I) : StrictMono (lineBlend f t) := by
  intro x y h
  unfold lineBlend
  have ha := mul_le_mul_of_nonneg_left (hi h).le (sub_nonneg.mpr t.property.2)
  rcases t.property.1.eq_or_lt with he | ht
  · simpa [← he] using hi h
  exact add_lt_add_of_le_of_lt ha (mul_lt_mul_of_pos_left h ht)

theorem lineBlend_bounds (hi : StrictMono f) (hs : Surjective f) (a b : ℝ) :
    ∃ u v : ℝ, (∀ t, lineBlend f t u ≤ a) ∧ ∀ t, b ≤ lineBlend f t v := by
  obtain ⟨x, rfl⟩ := hs a
  obtain ⟨y, rfl⟩ := hs b
  refine ⟨min x (f x), max y (f y), fun t ↦ ?_, fun t ↦ ?_⟩
  · have h₁ := mul_le_mul_of_nonneg_left (hi.monotone (min_le_left x (f x)))
      (sub_nonneg.mpr t.property.2)
    have h₂ := mul_le_mul_of_nonneg_left (min_le_right x (f x)) t.property.1
    unfold lineBlend
    linarith only [h₁, h₂]
  · have h₁ := mul_le_mul_of_nonneg_left (hi.monotone (le_max_left y (f y)))
      (sub_nonneg.mpr t.property.2)
    have h₂ := mul_le_mul_of_nonneg_left (le_max_right y (f y)) t.property.1
    unfold lineBlend
    linarith only [h₁, h₂]

theorem bijective_lineBlend (hc : Continuous f) (hi : StrictMono f) (hs : Surjective f)
    (t : I) : Bijective (lineBlend f t) := by
  refine ⟨(monotone_lineBlend hi t).injective, fun y ↦ ?_⟩
  obtain ⟨u, v, hu, hv⟩ := lineBlend_bounds hi hs y y
  have h : y ∈ Icc (lineBlend f t u) (lineBlend f t v) := ⟨hu t, hv t⟩
  have huv := (monotone_lineBlend hi t).le_iff_le.mp ((hu t).trans (hv t))
  have hf : Continuous (lineBlend f t) := by unfold lineBlend; fun_prop
  obtain ⟨x, -, hx⟩ := intermediate_value_Icc huv hf.continuousOn h
  exact ⟨x, hx⟩

end TopologyByExample.FixedPointIndex.Surface
