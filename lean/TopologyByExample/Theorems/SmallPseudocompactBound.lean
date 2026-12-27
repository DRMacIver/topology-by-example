/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallPseudocompactScattered
public import TopologyByExample.Theorems.SmallPseudocompactCompact
public import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
public import TopologyByExample.Operators.KolmogorovQuotient

/-!
# The countable chain condition below 𝔭

Below the pseudointersection number, a completely regular pseudocompact
space with the countable chain condition is compact. Passing to the
Kolmogorov quotient removes the need for a separation hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SmallPseudocompact

open Set Topology Cardinal CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X] [CompletelyRegularSpace X] [PseudocompactSpace X]

theorem compact_of_ccc (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable) (hs : #X < lift.{u} pseudoIntersectionNumber) :
    CompactSpace X := by
  have hc : CompletelyRegularSpace (SeparationQuotient X) :=
    KolmogorovQuotient.completelyRegularSpace_iff.mpr inferInstance
  have hp : PseudocompactSpace (SeparationQuotient X) :=
    KolmogorovQuotient.pseudocompactSpace_iff.mpr inferInstance
  have hq : #(SeparationQuotient X) < lift.{u} pseudoIntersectionNumber :=
    (mk_le_of_surjective SeparationQuotient.surjective_mk).trans_lt hs
  have ht := scattered (hq.trans_le (by
    simpa using lift_le.{u}.mpr pseudoIntersectionNumber_le_continuum))
  have := CompactHausdorff.scattered_ccc_separable
    (KolmogorovQuotient.countableChainCondition_iff.mpr h)
  have : CountablePiWeight (SeparationQuotient X) := .of_scattered
  exact KolmogorovQuotient.compactSpace_iff.mp (compact_of_small hq)

end TopologyByExample.SmallPseudocompact
