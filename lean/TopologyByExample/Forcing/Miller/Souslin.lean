/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Spec
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperPreservation.TreeSouslin

/-!
# Souslin trees survive the Miller iteration

Miller forcing preserves Souslin trees, and so does its countable support iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration

/-- The countable support iteration of Miller forcing keeps every normal binary Souslin tree
Souslin. -/
theorem millerIter_preserves_binarySouslinTree (M : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (millerIterPoset M) G) :
    IsBinarySouslinTreeIn (M.extend (millerIterPoset M) hG).carrier S :=
  (supplies_miller.mono fun N _ h ↦
    h ▸ CreatureModel.preservesSouslin_miller N).preserves_binarySouslinTree
      (millerIterSpec_allProper M) hS hT hG

end TopologyByExample.Forcing
