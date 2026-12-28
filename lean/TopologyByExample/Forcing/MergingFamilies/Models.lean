/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.OneBoundInternal
public import TopologyByExample.Forcing.MergingFamilies.Filling
public import TopologyByExample.Forcing.MergingFamilies.Schedule
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Constructible.DiamondStat.Model
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.FilterLaver.StepFilled
import TopologyByExample.Forcing.FiniteNorm.Instance
import TopologyByExample.Forcing.JointProfiles.GroundChoice
import TopologyByExample.Forcing.JointProfiles.QSetLocalization
import TopologyByExample.Forcing.ProperModels.TreeReals

/-!
# Filled pointed families with an uncountable Q-set

The merging iterand is used at the limit stages, and Silver forcing at
the even successor stages. On the other stages we can choose either
Miller forcing or forcing adding unsplit reals,
interleaved with the tasks of the splitting iteration. Every iterand
used so far preserves Souslin trees. A further option to force with
Souslin trees as they arise gives the same filling conclusion with no
Souslin trees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different
open CreatureModel ProperPreservation
open PartitionForcing hiding stagePoset
open CreatureQSet hiding Avoiding
open Silver

namespace UniverseProfile

/-- Filled pointed families and localisation below one bound with an uncountable
`Q`-set, `𝔟 = cov(ℳ) = ℵ₁` and `𝔡 = 𝔯 = non(ℳ) = ℵ₂`. The splitting number can take either
value, and both cases are possible with or without a Souslin tree. -/
theorem exists_qSet_pointedFilledIn (s sh : Bool) :
    ∃ N : CTM.{u}, (withQSet s false true false true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier ∧
        ¬ MillerReapingIn N.carrier ∧ MergeTree.PointedFilledIn N.carrier := by
  obtain ⟨M, hL, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hM : IsGround M.carrier false :=
    ⟨hD, fun _ ↦ hGCH, fun h ↦ (Bool.false_ne_true h).elim⟩
  obtain ⟨c, hc, -, hguess⟩ := FilterLaver.Iteration.exists_stationary_book hGCH
    (diamondStatIn_of_satisfies_axL hL)
  obtain ⟨I, hI⟩ := MergeTree.exists_isMerger (hasDefinableChoice_of_axL hL) hc
  let A := I.spec aleph2In_mem isOrdinal_aleph2In
  let J := limitMix A (silverSpec M)
  have hA : Supplies A PreservesSouslin := hI.supplies fun N _ _ hH _ hG _ hT hs ↦
    MergeTree.poset_souslin N hH hT hs hG
  have hJ : Supplies J PreservesSouslin := supplies_limitMix hA supplies_silver_preservesSouslin
  obtain ⟨D⟩ := exists_params hM.ch
  obtain ⟨F, hw, hb⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts D)
  have hpJ : F.IsPartner J := {
    toIsLocalizing := .mix (limits_mem A.κ_mem)
      (hI.isPartner F).toIsLocalizing (isPartner_silver F).toIsLocalizing
    rows := fun p hm h ↦ supplies_limitMix ((hI.isPartner F).rows p hm h)
      ((isPartner_silver F).rows p hm h) }
  obtain ⟨b, hbm, hB, hfree⟩ := exists_splitsFreeStages (M := M) hGCH
  suffices ∃ T R, F.IsLocalizing T ∧ UsesAtEmpty b (F.withSplitting hbm T) (alternate J R) ∧
      ∃ G, ∃ hG : IsGeneric (csIterPoset M (F.withSplitting hbm T) (ZFSet.mem_insert _ _)) G,
        ContinuumEqAleph2In (M.extend _ hG).carrier ∧
        (withQSet s false true false true false false sh).Holds (M.extend _ hG).carrier by
    obtain ⟨T, R, ht, huse, G, hG, hcont, hp⟩ := this
    refine ⟨_, hp, hcont, ht.oneBoundLocalizationIn hw hb hM.ch hbm hG,
      (ht.allPic hbm).not_millerReaping hM.ch hG
        (hfree.nonlimit huse supplies_silver_addsSplitting),
      hI.pointedFilledIn hguess (ht.allPic hbm) hM.ch
      (ht.small_conditions hbm hM.ch) (fun α hα hl _ ↦ hfree.limit huse α hα hl) hG
      (continuumEqAleph2In_implies_not_chIn hcont)⟩
  cases s
  · obtain ⟨U⟩ : Nonempty (FiniteNorm.UnsplitIteration M F.𝒲 F.𝓑) :=
      hw ▸ hb ▸ FiniteNorm.nonempty_unsplitIteration M
    have hcJ : FiniteNorm.IsCompanion F J := ⟨hpJ.toIsLocalizing,
      supplies_limitMix (hI.isCompanion F).almostBounding (isCompanion_silver F).almostBounding⟩
    have h := isCompanion_alternate hcJ (FiniteNorm.isCompanion_unsplit U)
    obtain ⟨T, ht, hu, G, hG, hs⟩ := F.exists_filler hbm hM hB (fun _ h ↦ h.toIsLocalizing) h
      (fun _ hk ↦ isCompanion_withTrees hbm hk h)
      (supplies_mix _ hJ (U.supplies.mono fun _ _ h ↦ h.souslin)) sh
    exact ⟨T, U.T, ht.toIsLocalizing, hu, G, hG, ht.holds hbm hGCH hB hG
      ((hfree.cofinally hu).2 _ (U.supplies.mono fun _ _ h ↦ h.unsplit)) hs⟩
  · have h := isPartner_alternate hpJ (isPartner_miller F)
    obtain ⟨T, ht, hu, G, hG, hs⟩ := F.exists_filler hbm hM hB (fun _ h ↦ h.toIsLocalizing) h
      (fun _ hk ↦ isPartner_withTrees hbm hk h)
      (supplies_mix _ hJ supplies_miller_preservesSouslin) sh
    exact ⟨T, millerIterSpec M, ht.toIsLocalizing, hu, G, hG, ht.holds hbm hGCH hB hG
      ((hfree.cofinally hu).2 _ supplies_miller_addsUnbounded) hs⟩

assert_standard_axioms exists_qSet_pointedFilledIn

end UniverseProfile

end TopologyByExample.Forcing
