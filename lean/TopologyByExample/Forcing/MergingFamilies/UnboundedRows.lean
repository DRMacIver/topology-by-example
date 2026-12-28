/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MergingFamilies.Filling
public import TopologyByExample.Forcing.MergingFamilies.Schedule
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.BoundedQSet.Unbounded
import TopologyByExample.Forcing.Constructible.DiamondStat.Model
import TopologyByExample.Forcing.FilterLaver.StepFilled
import TopologyByExample.Forcing.FilterMiller.Souslin
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
import TopologyByExample.Forcing.JointProfiles.Category
import TopologyByExample.Forcing.JointProfiles.GroundChoice
import TopologyByExample.Forcing.OstaszewskiFull.Linked

/-!
# Filled pointed families, Cohen reals and an uncountable Q-set

Use merging trees at limit stages and Cohen forcing at even successor stages. On the remaining
free stages either add unsplit sets, or make the old reals meagre by a bounding forcing.
The old functions remain unbounded in both cases. This suffices to code all subsets of the
almost disjoint family, even though Cohen reals prevent the tower from remaining rapid.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation PartitionForcing.Different BoundedQSet

private theorem exists_splitting_stage (M : CTM.{u}) (s : Bool) :
    ∃ R : CSIterSpec M (aleph2In M.carrier), Supplies R (KeepsRows s) ∧
      Iterand.HasSmallNames R ∧ Supplies R PreservesSouslin ∧
      Supplies R (if s then MakesMeagre else AddsUnsplit) := by
  cases s
  · refine ⟨FilterMiller.iterSpec M, ?_, fun _ _ ↦ Iterand.small_niceName,
      ?_, FilterMiller.supplies_addsUnsplit⟩
    · exact FilterMiller.supplies_fmPoset.mono fun _ _ h ↦ h ▸
        ⟨FilterMiller.isPicIn_fmPoset,
          FilterMiller.fmPoset_rowPreservingOn directedRows lowerRight_mem,
          fun h ↦ (Bool.false_ne_true h).elim⟩
    · exact FilterMiller.supplies_fmPoset.mono fun N _ h ↦ h ▸ fun _ hH _ hT hTS ↦
        FilterMiller.fmPoset_souslin N hT hTS hH
  · refine ⟨wideSpec M aleph2In_mem isOrdinal_aleph2In, ?_,
      (wideBounded M (nodeCode_mem M)).spec_small, supplies_wide_preservesSouslin M _ _,
      supplies_wide_makesMeagre M _ _⟩
    exact ((supplies_wide_isPicIn M _ _).and (supplies_wide_givesBounding M _ _)).mono
      fun _ _ h ↦ .of_bounding h.1 h.2

/-- Filled pointed families and an uncountable Q-set with
`𝔟 = ℵ₁ < cov(ℳ) = non(ℳ) = 𝔠 = ℵ₂`, for either splitting number,
with or without a Souslin tree. -/
theorem UniverseProfile.exists_qSet_pointedFilled_largeCover (s sh : Bool) :
    ∃ N : CTM.{u}, (withQSet s false true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MergeTree.PointedFilledIn N.carrier := by
  obtain ⟨M, hL, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hM : IsGround M.carrier false :=
    ⟨hD, fun _ ↦ hGCH, fun h ↦ (Bool.false_ne_true h).elim⟩
  obtain ⟨c, hc, -, hguess⟩ := FilterLaver.Iteration.exists_stationary_book hGCH
    (diamondStatIn_of_satisfies_axL hL)
  obtain ⟨I, hI⟩ := MergeTree.exists_isMerger (hasDefinableChoice_of_axL hL) hc
  let A := I.spec aleph2In_mem isOrdinal_aleph2In
  let C := cohenSpec M aleph2In_mem isOrdinal_aleph2In
  have hA : Supplies A (KeepsRows s) :=
    (hI.pic.and (hI.supplies (Φ := fun N Q ↦ RowHitting.RowPreserving N.carrier Q)
      fun _ _ _ hH ↦ MergeTree.poset_rowPreserving hH)).mono fun _ _ h ↦ .of_rows h.1 h.2
  have hC : Supplies C (KeepsRows s) :=
    ((supplies_cohen_isPicIn M _ _).and (supplies_cohen_rowPreserving M _ _)).mono
      fun _ _ h ↦ .of_rows h.1 h.2
  have hAS : Supplies A PreservesSouslin := hI.supplies fun N _ _ hH _ hG _ hT hs ↦
    MergeTree.poset_souslin N hH hT hs hG
  obtain ⟨R, hR, hr, hrS, hr'⟩ := exists_splitting_stage M s
  obtain ⟨b, hb, hB, hf⟩ := exists_splitsFreeStages (M := M) hGCH
  let J := alternate (limitMix A C) R
  have hJ : Supplies J (KeepsRows s) := supplies_mix _ (supplies_limitMix hA hC) hR
  have hj : Iterand.HasSmallNames J :=
    .mix _ (.mix _ hI.small (cohenBounded M).spec_small) hr
  have hjS : Supplies J PreservesSouslin :=
    supplies_mix _ (supplies_limitMix hAS (supplies_cohen_preservesSouslin M _ _)) hrS
  obtain ⟨S, hu, hAll, hs, G, hG, htree, hQ, hbnd, hsplit⟩ :=
    exists_extension_of_unbounded hM hb hB hJ hj hjS sh
  have hcont := hAll.continuumEqAleph2In hM.ch hG
    (hf.nonlimit hu (supplies_cohen_addsReal M _ _))
  have hcov := hAll.not_meagreCovering hM.ch hG
    (hf.nonlimit hu (supplies_cohen_addsCohen M _ _))
  have hcof := (hf.cofinally hu).2 _ hr'
  have hvals : InvariantValues (M.extend _ hG).carrier s false true true true false false := by
    cases s
    · exact .of_canjar (hAll.not_splitting hM.ch hG hcof) hbnd hcov
    · exact .of_iteratedRandom (hsplit rfl) hbnd hcov (hAll.not_meagreUniformity hM.ch hG hcof)
  exact ⟨_, hvals.holds_withQSet hcont hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbnd) htree, hcont,
    hI.pointedFilledIn hguess hAll hM.ch hs (hf.limit hu) hG
      (continuumEqAleph2In_implies_not_chIn hcont)⟩

assert_standard_axioms UniverseProfile.exists_qSet_pointedFilled_largeCover

end TopologyByExample.Forcing
