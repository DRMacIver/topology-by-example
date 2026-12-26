/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.ColouringBase
public import TopologyByExample.Forcing.OpenColouringRow.OpenColouringRow

/-!
# The joint colouring profile by two strict forcings

A Cohen real adds a colour pair, and the iteration of
`UniverseProfile.exists_forces_noTree_openColouring` for this pair destroys CH, so it is strict.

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
  obtain ⟨P, hP⟩ := exists_forces_noTree_openColouring M hg hD
  exact .of_change M P (fun h ↦ (h.1.ch.not.mp Bool.false_ne_true) (gchIn_implies_chIn hg)) hP

end TopologyByExample.Forcing.Signed
