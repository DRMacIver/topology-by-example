/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OscillatoryGraph
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Rational translations of the oscillatory graph

At a pole, subtracting the continuous remainder from the vertical coordinate
recovers a single weighted sine. Rational translation preserves the sine argument
at the corresponding pole, changing only the weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.OscillatoryGraph

private theorem continuous_height : Continuous (fun p : Space ↦ oscillation (projection p)) := by
  have h : (fun p : Space ↦ oscillation (projection p)) = fun p ↦ p.val.2 := by
    funext p
    exact (Set.mem_graphOn.mp p.property).2
  rw [h]
  exact continuous_snd.comp continuous_subtypeVal

private theorem continuousAt_pole_term (n : ℕ) {p : Space} (hp : projection p = rational n) :
    ContinuousAt (fun z ↦ term n (projection z)) p := by
  have hr : ContinuousAt (remainder n) (projection p) := hp.symm ▸ continuousAt_remainder n
  have he : (fun z ↦ term n (projection z)) =
      fun z ↦ oscillation (projection z) - remainder n (projection z) := by
    funext z
    rw [oscillation_eq_term_add_remainder n, add_sub_cancel_right]
  rw [he]
  exact continuous_height.continuousAt.sub (hr.comp continuous_projection.continuousAt)

private theorem continuous_shift_height (r : ℚ) :
    Continuous (fun p : Space ↦ oscillation (projection p + r)) := by
  have hx : Continuous (fun p : Space ↦ projection p + r) :=
    continuous_projection.add continuous_const
  apply continuous_iff_continuousAt.mpr
  intro p
  by_cases h : ∀ m, projection p + r ≠ rational m
  · exact (continuousAt_oscillation h).comp (f := fun z ↦ projection z + r) hx.continuousAt
  push Not at h
  obtain ⟨m, hm⟩ := h
  obtain ⟨n, hn⟩ := rational_surjective ((Denumerable.eqv ℚ).symm m - r)
  have hp : projection p = rational n := by
    rw [hn, Rat.cast_sub]
    exact eq_sub_iff_add_eq.mpr hm
  have hr : ContinuousAt (remainder m) (projection p + r) := hm.symm ▸ continuousAt_remainder m
  have he : (fun z : Space ↦ oscillation (projection z + r)) =
      fun z ↦ weight m / weight n * term n (projection z) + remainder m (projection z + r) := by
    funext z
    rw [oscillation_eq_term_add_remainder m, term, term, ← hm, ← hp,
      add_sub_add_right_eq_sub, ← mul_assoc, div_mul_cancel₀ _ (weight_pos n).ne']
  rw [he]
  exact (continuousAt_const.mul (continuousAt_pole_term n hp)).add
    (hr.comp (f := fun z ↦ projection z + r) hx.continuousAt)

private theorem continuous_shift (r : ℚ) :
    Continuous (fun p : Space ↦ point (projection p + r)) :=
  ((continuous_projection.add continuous_const).prodMk (continuous_shift_height r)).subtype_mk _

/-- Translate the horizontal coordinate by a rational and follow the graph. -/
def translation (r : ℚ) : Space ≃ₜ Space where
  toFun p := point (projection p + r)
  invFun p := point (projection p + (-r : ℚ))
  left_inv := by intro p; simp [point_projection]
  right_inv := by intro p; simp [point_projection]
  continuous_toFun := continuous_shift r
  continuous_invFun := continuous_shift (-r)

/-- Translation by one on the graph has no fixed point. -/
theorem not_homeomorphismFixedPointProperty : ¬HomeomorphismFixedPointProperty Space := by
  intro h
  obtain ⟨p, hp⟩ := h.out (translation 1)
  have he : projection p + ((1 : ℚ) : ℝ) = projection p := congrArg projection hp
  simp at he

end TopologyByExample.OscillatoryGraph
