/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.ColouringStep
import TopologyByExample.Forcing.JointProfiles.Profiles
import TopologyByExample.Forcing.OpenColouringRow.ColourTrees
import TopologyByExample.Forcing.RandomExtension.Borel

/-!
# The joint colouring profile by two strict forcings

Derive the profile as in `OpenColouringRow` by Claude (Anthropic's AI model)
after composing the Cohen step with the iteration for the resulting pair.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open KeptPair UniverseProfile

theorem builds_largeTowerNumber_noTree_openColouring :
    CTM.Builds Ground.{u} fun N ↦ (largeTowerNumber true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OCAAleph1In N.carrier := by
  refine builds_colour_pair.step fun M h ↦ ?_
  obtain ⟨hg, D, hD⟩ := h
  obtain ⟨P, hP⟩ := colour_step M hg hD
  refine ⟨P, fun G hG ↦ ?_⟩
  obtain ⟨hs, hD, hsc, hST, hCH, hc, hO⟩ := hP G hG
  have ht : ¬ TowerNumberEqAleph1In (M.extend P hG).carrier := fun h ↦
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hCH h
      (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
        (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hsc))
  exact ⟨hs, holds_largeTowerNumber ht
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hsc hCH)
      hD.not_martinAxiomAleph1In true (iff_of_true rfl hST), hc, hO⟩

theorem realised_largeTowerNumber_noTree_openColouring :
    CTM.ByRecipe fun N : CTM.{u} ↦ (largeTowerNumber true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OCAAleph1In N.carrier :=
  byRecipe builds_largeTowerNumber_noTree_openColouring

end TopologyByExample.Forcing.Signed
