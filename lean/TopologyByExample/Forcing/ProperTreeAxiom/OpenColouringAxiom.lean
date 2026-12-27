/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.OpenColouring.Statement
public import TopologyByExample.Forcing.ProperTreeAxiom.TwoStep
import TopologyByExample.Forcing.ProperForcingAxiom.OpenColouring
import TopologyByExample.Forcing.ProperTreeAxiom.Cardinals
import TopologyByExample.Forcing.ProperTreeAxiom.ThinKeeps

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
  obtain ⟨hW, hT, hF⟩ := h
  let P := collapsePoset N.carrier
  have hc : IsSigmaClosed N.carrier P := collapsePoset_isSigmaClosed
  have hs {G} (hG : IsGeneric P G) : N.carrier ⊆ (N.extend P hG).carrier :=
    subset_genericExtension P hG.one_mem
  obtain ⟨Q, E, hE, hEn, hQ⟩ := collapsePoset_exists_pointPoset (φ := souslinF) hX hXs hB hBs hσ hW
    fun G hG Q hQ H hH ↦ by
      have hT' : IsBinarySouslinTreeIn (N.extend P hG).carrier W :=
        (holds_souslinF_iff (N := (N.extend P hG).carrier) (hs hG hW)).mp
          (keeps_souslinF_of_isCountablyClosedIn N P W hW ((holds_souslinF_iff hW).mpr hT)
            ((isCountablyClosedIn_iff_isSigmaClosed _).mpr hc) G hG)
      exact (holds_souslinF_iff (N := ((N.extend P hG).extend Q hH).carrier)
        (subset_genericExtension Q hH.one_mem (hs hG hW))).mpr
          (hQ.isBinarySouslinTreeIn (hs hG hX) (hs hG hW) hT' hH)
  have hP := isProperIn_of_isSigmaClosed P hc
  have hQp G (hG : IsGeneric P G) := (hQ G hG).1.proper
  refine .inl (exists_homogeneous_of_hasFiltersIn N hX hE hEn Q (fun G hG ↦ (hQ G hG).1)
    (ProperTreeAxiomIn.hasFiltersIn ⟨hW, hT, hF⟩ _ (twoStep_isProper N _ Q hP hQp) fun H hH ↦
      twoStep_isBinarySouslinTreeIn hW hP hQp (fun G hG H hH ↦ ?_) hH))
  exact (holds_souslinF_iff (N := ((N.extend P hG).extend _ hH).carrier)
    (subset_genericExtension _ hH.one_mem (hs hG hW))).mp ((hQ G hG).2 H hH)

end TopologyByExample.Forcing
