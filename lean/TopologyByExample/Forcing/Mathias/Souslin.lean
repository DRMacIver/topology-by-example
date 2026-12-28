/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Mathias.Spec
public import TopologyByExample.Forcing.ProperPreservation.TreeSouslin
import TopologyByExample.Forcing.Mathias.CoidealSouslin
import TopologyByExample.Forcing.ProperIteration.Iterands

/-!
# Mathias forcing preserves Souslin trees

Mathias forcing relative to a selective coideal preserves Souslin trees. In particular this holds
for the coideal of all infinite sets, so Mathias forcing and its countable support iterations
preserve Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Mathias

/-- **Mathias forcing preserves Souslin trees.** -/
theorem PartitionForcing.preservesSouslin_mathias (N : CTM.{u}) :
    PartitionForcing.Different.PreservesSouslin N (mathiasPoset N.carrier) :=
  coidealPoset_parts (N := N.carrier) ▸ fun _ hG _ hT hTS ↦
    coidealPoset_preserves_souslin N coideal_parts hT hTS hG

/-- Souslin trees of the ground model remain Souslin after the iteration of Mathias forcing. -/
theorem mathiasIter_preserves_binarySouslinTree (M : CTM.{u}) {T : ZFSet.{u}}
    (hTM : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T)
    {G : Set ZFSet.{u}} (hG : IsGeneric (mathiasIterPoset M) G) :
    IsBinarySouslinTreeIn (M.extend (mathiasIterPoset M) hG).carrier T :=
  (ProperIteration.supplies_mathias.mono fun _ _ h ↦
    h ▸ PartitionForcing.preservesSouslin_mathias _).preserves_binarySouslinTree
      (mathiasIterSpec_allProper M) hTM hT hG

end TopologyByExample.Forcing
