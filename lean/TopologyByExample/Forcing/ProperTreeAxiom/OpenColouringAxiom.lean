/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.NamedPoset
public import TopologyByExample.Forcing.ProperTreeAxiom.TwoStep

/-!
# The proper forcing axiom for a Souslin tree implies the open colouring axiom

Todorčević derives the open colouring axiom from the proper forcing axiom by a two-step iteration:
collapse the continuum to `ω₁` by countable conditions, and then force with a ccc poset of finite
homogeneous sets. This iteration keeps every Souslin tree of the ground model. So the proper forcing
axiom for the posets which keep a Souslin tree `W` implies the open colouring axiom as well.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- **The proper forcing axiom for a Souslin tree implies the open colouring axiom.** -/
theorem ProperTreeAxiomIn.ocaIn {N : CTM.{u}} {W : ZFSet.{u}}
    (h : ProperTreeAxiomIn W N.carrier) : OCAIn N.carrier := by
  intro X hX hXs B hB _ hBs
  by_cases hσ : OCASigmaK1HomIn N.carrier X B
  · exact Or.inr hσ
  obtain ⟨Q, E, hE, hEn, hQ⟩ :=
    collapsePoset_exists_keeping_poset N hX hXs hB hBs hσ h.1 h.2.1
  have hP := isProperIn_of_isSigmaClosed (collapsePoset N.carrier) collapsePoset_isSigmaClosed
  exact Or.inl (exists_homogeneous_of_hasFiltersIn N hX hE hEn Q (fun G hG ↦ (hQ G hG).1)
    (h.hasFiltersIn _ (twoStep_isProper N _ Q hP fun G hG ↦ (hQ G hG).1.1) fun H hH ↦
      twoStep_isBinarySouslinTreeIn h.1 hP (fun G hG ↦ (hQ G hG).1.1)
        (fun G hG ↦ (hQ G hG).2) hH))

end TopologyByExample.Forcing
