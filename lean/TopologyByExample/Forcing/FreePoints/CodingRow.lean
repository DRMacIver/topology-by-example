/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.FreePoints.Partners
import TopologyByExample.Forcing.JointProfiles.CreatureQSets
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.RandomGuess.MergeTests
import TopologyByExample.Forcing.SilverModels.CodingQSets
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.FreePoints.Iterand
import all TopologyByExample.Forcing.JointProfiles.CreatureQSets
import all TopologyByExample.Forcing.RandomGuess.Model

/-!
# Uncountable `Q`-sets and free sets of points with `non(ℳ) = ℵ₁ < 𝔡`

The iteration of coding posets with Miller forcing gives a model with an uncountable `Q`-set and
`𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`. Totally proper posets have the one-step property for the systems of
tests which are used in the proof. So we can alternate a freeing iterand with Miller forcing at the
stages without a task. The profile does not change, and every point family has an uncountable free
set of points.

The proof of the profile repeats the one in `Forcing/JointProfiles/CreatureQSets.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different
open CreatureModel ProperPreservation
open PartitionForcing hiding stagePoset

/-- **An uncountable `Q`-set and free sets of points with `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`.** Some
model without Souslin trees has this profile, and in this model every point family has an
uncountable free set of points. The model is an iteration of coding posets, of the freeing iterand
alternating with Miller forcing, and of Souslin trees. -/
theorem exists_qSet_coding_pointFamiliesFreeIn :
    ∃ N : CTM.{u}, (withQSet true false true false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨J, hJ⟩ := exists_isFreeing M
  obtain ⟨D⟩ := exists_codingGround M (hM.gch rfl)
  obtain ⟨b, hb, hB, hfree⟩ := exists_splitsFreeStages (hM.gch rfl)
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  have hJD : D.Companion J :=
    ⟨hJ.pic, hJ.total.mono fun _ _ ↦ RandomGuess.steps_totallyProper D.ground, hJ.small⟩
  have hT := RandomGuess.companion_withTrees hb hk
    (RandomGuess.companion_alternate hJD (RandomGuess.companion_miller D))
  have hcof (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (h : ZFSet.pair β ∅ ∈ b) :=
    (RandomGuess.sameStage_withCodes (D := D) hb hB hβ h).trans
      (sameStage_withTrees (R := alternate J (millerIterSpec M)) hb hk hB hβ h)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (D.spec hb _) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  have hAll := hT.allPic D.ground hb
  have hS := not_existsBinarySouslinTreeIn_of_trees hb hk hkf hAll hCH
      (hT.small_conditions D.ground hb hCH) (usesTrees_mix hb hk (isFunction_of_isFunc hB.1)) hB.1
      hB.2 hG
  obtain ⟨hc, h⟩ := RandomGuess.CodingGround.holds hb hT (hM.gch rfl) hB hG
    ((hfree.cofinally hcof).2 _ supplies_miller_addsUnbounded) (iff_of_true rfl hS)
  exact ⟨_, h, hc, hJ.pointFamiliesFreeIn hAll hCH (hT.small_conditions D.ground hb hCH) hfree
    hcof hG⟩

assert_standard_axioms exists_qSet_coding_pointFamiliesFreeIn

end TopologyByExample.Forcing.UniverseProfile
