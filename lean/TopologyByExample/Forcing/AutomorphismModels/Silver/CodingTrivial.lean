/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AutomorphismModels.Silver.Prepared
public import TopologyByExample.Forcing.CompactPoints.CodingExtension
public import TopologyByExample.Forcing.MeasuredTrees.OneStep
public import TopologyByExample.Forcing.SilverModels.CodingQSets
import TopologyByExample.Forcing.CompactPoints.Disjoint
import TopologyByExample.Forcing.RandomGuess.Model
import TopologyByExample.Forcing.UnseparatedSteps.Fillers

/-!
# Trivial automorphisms with coding and small uniformity

Silver forcing destroys small unsplit families. Measured trees supply the
catching stages and preserve all the tests of the coding construction.
They can therefore occupy a second reaching set without raising uniformity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation PartitionForcing.Different
open MeasuredTrees FarQSetRows TrivialGluing TrivialInPowerRows Silver UniverseProfile

/-- Measured trees can serve as a companion of the coding posets. -/
theorem RandomGuess.companion_measured {M : CTM.{u}} (D : RandomGuess.CodingGround M) :
    D.Companion (measuredSpec M) :=
  ⟨supplies_measured_isPicIn, supplies_measured_systemSteps D.ground D.merges,
    measuredSpec_small⟩

namespace BranchingTower

/-- With an uncountable Q-set, small uniformity and large domination, automorphisms
are induced, every small family is split, and steps are inseparable. In the absence
of Souslin trees the model also has free sequences and compact points. -/
theorem exists_qSet_coding_automorphismsInduced (sh : Bool) :
    ∃ N : CTM.{u}, (withQSet true false true false false false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier ∧
      UnseparatedStepsIn N.carrier ∧ ¬ MillerReapingIn N.carrier ∧
      (sh = true → SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier) := by
  obtain ⟨M, hM, -, U, disj, hu, B, hg⟩ := FarRelationRows.exists_disjoint_book.{u} 2
  obtain ⟨D⟩ := exists_codingGround M (hM.gch rfl)
  have hc := companion_mix (hu 0).1 (RandomGuess.companion_silver D)
    (RandomGuess.companion_measured D)
  obtain ⟨S, hAll, hl, he, G, hG, hp, hc, hpoints⟩ :=
    exists_coding_points_extension hM (hu 2).1 B hg hc
      ((supplies_mix _ supplies_silver_rowPreserving supplies_measured_rowPreserving).mono
        fun _ _ h ↦ h.keepsEscape)
      (supplies_mix _ supplies_silver_preservesSouslin supplies_measured_preservesSouslin) sh
  have hs : SameAtLimits S (silverSpec M) (U 0) := fun ξ hξ h ht ↦
    (hl ξ hξ h (disj 0 2 (by decide) ξ ht)).trans (.mix_left _ ht)
  have hm : SameAtLimits S (measuredSpec M) (U 1) := fun ξ hξ h ht ↦
    (hl ξ hξ h (disj 1 2 (by decide) ξ ht)).trans (.mix_right _ (disj 1 0 (by decide) ξ ht))
  have hprep := Prepared.of_reaching hAll hM.ch he.stage hG
    (hu 0).2.1 (hu 1).2.1 hs hm supplies_measured_catching
  exact ⟨_, hp, hc, hprep.automorphismsInducedIn,
    unseparatedStepsIn_of_keepsEscape hAll hM.ch he hG,
    hAll.not_millerReaping hM.ch hG (hs.cofinally (hu 0).2.1 supplies_silver_addsSplitting),
    hpoints⟩

assert_standard_axioms exists_qSet_coding_automorphismsInduced

end BranchingTower

end TopologyByExample.Forcing
