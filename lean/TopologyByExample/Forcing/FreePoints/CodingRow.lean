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
  have hf := isFunction_of_isFunc hB.1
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
      (hT.small_conditions D.ground hb hCH) (fun β hβ c hc h0 K hK ↦ by
    have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hc).mp h).2 h0
    have ht : β ∈ tagged M b := (mem_tagged hf hβ hc).mpr h0
    refine (treeData M hk).eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
    · exact (csIterStageQ_QP _ hβ).trans (by
        simp only [RandomGuess.withCodes, withTrees, mix, ite_eq_right hs, ite_eq_left ht]
        rfl)
    · exact (csIterStageQ_Qle _ hβ).trans (by
        simp only [RandomGuess.withCodes, withTrees, mix, ite_eq_right hs, ite_eq_left ht]
        rfl)
    · exact (csIterStageQ_Qone _ hβ).trans (by
        simp only [RandomGuess.withCodes, withTrees, mix, ite_eq_right hs, ite_eq_left ht]
        rfl)) hB.1 hB.2 hG
  have hd := hAll.not_dominating hCH hG ((hfree.cofinally hcof).2 _ supplies_miller_addsUnbounded)
  obtain ⟨hQ, hcov, hn, hbd, hs, hc, hp⟩ := RandomGuess.CodingGround.last_model hb hT (hM.gch rfl)
    hB.1 hB.2 hG fun h ↦ hd (chIn_implies_dominatingNumberEqAleph1In h)
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hBo := not_borelIn_of_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨_, holds_withQSet ?_ (iff_of_true rfl hS) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd), hc,
    hJ.pointFamiliesFreeIn hAll hCH (hT.small_conditions D.ground hb hCH) hfree
      hcof hG⟩
  constructor <;> simp [withQSet, withTree, *]

assert_standard_axioms exists_qSet_coding_pointFamiliesFreeIn

end TopologyByExample.Forcing.UniverseProfile
