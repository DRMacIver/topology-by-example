/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sacks.Spec
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperPreservation.TreeSouslin
import TopologyByExample.Forcing.Sacks.ThinTrees

/-!
# Souslin trees and the iteration of Sacks forcing

Sacks forcing is finitely decisive, so it preserves Souslin trees, and so does its countable support
iteration.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration PartitionForcing

/-- Sacks forcing preserves Souslin trees. -/
theorem preservesSouslin_sacks (N : CTM.{u}) :
    Different.PreservesSouslin N (sacksPoset N.carrier) :=
  Different.preservesSouslin_of_finitelyDecisive finitelyDecisive_sacksPoset

/-- **Souslin trees.** The countable support iteration of Sacks forcing of length `ω₂` preserves the
Souslin trees of the ground model. -/
theorem sacksIter_preserves_binarySouslinTree (M : CTM.{u}) {T : ZFSet.{u}}
    (hTM : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    IsBinarySouslinTreeIn (M.extend (sacksIterPoset M) hG).carrier T :=
  (supplies_sacks.mono fun N _ h ↦ h ▸ preservesSouslin_sacks N).preserves_binarySouslinTree
    (sacksIterSpec_allProper M) hTM hT hG

end TopologyByExample.Forcing
