/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Forcing.MergingFamilies.Filling
public import TopologyByExample.Forcing.MergingFamilies.Schedule
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Constructible.DiamondStat.Model
import TopologyByExample.Forcing.FilterLaver.StepFilled
import TopologyByExample.Forcing.OneSidedCoding.LargeCover

/-!
# Filled pointed families, Cohen reals and an uncountable Q-set

Use merging trees at limit stages and Cohen reals at the even successor stages.
All iterands at limit stages preserve arbitrary rows, so the choices of splitting
and uniformity available with one-sided codes are still possible.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u


namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration PartitionForcing.Different

private theorem UniverseProfile.exists_qSet_pointedFilled_of_cohen (s n sh : Bool)
    (h : n = false → s = true) :
    ∃ N : CTM.{u}, (withQSet s false true true n false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MergeTree.PointedFilledIn N.carrier := by
  obtain ⟨M, hL, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hM : IsGround M.carrier false :=
    ⟨hD, fun _ ↦ hGCH, fun h ↦ (Bool.false_ne_true h).elim⟩
  obtain ⟨c, hc, -, hguess⟩ := FilterLaver.Iteration.exists_stationary_book hGCH
    (diamondStatIn_of_satisfies_axL hL)
  obtain ⟨I, hI⟩ := MergeTree.exists_isMerger (hasDefinableChoice_of_axL hL) hc
  let A := I.spec aleph2In_mem isOrdinal_aleph2In
  have hAr : Supplies A (fun N Q ↦ RowHitting.RowPreserving N.carrier Q) :=
    hI.supplies fun _ _ _ hH ↦ MergeTree.poset_rowPreserving hH
  have hAS : Supplies A PreservesSouslin := hI.supplies fun N _ _ hH _ hG _ hT hs ↦
    MergeTree.poset_souslin N hH hT hs hG
  obtain ⟨S, hAll, hs, hlim, -, G, hG, hp, hc⟩ :=
    exists_qSet_largeCover_extension hM hI.pic hAr hI.small hAS s n sh h
  exact ⟨_, hp, hc, hI.pointedFilledIn hguess hAll hM.ch hs hlim hG
    (continuumEqAleph2In_implies_not_chIn hc)⟩

/-- Filled pointed families and an uncountable Q-set with
`𝔟 = ℵ₁ < cov(ℳ) = non(ℳ) = 𝔠 = ℵ₂`, for either splitting number,
with or without a Souslin tree. -/
theorem UniverseProfile.exists_qSet_pointedFilled_largeCover (s sh : Bool) :
    ∃ N : CTM.{u}, (withQSet s false true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MergeTree.PointedFilledIn N.carrier :=
  exists_qSet_pointedFilled_of_cohen s true sh fun h ↦ (Bool.false_ne_true h.symm).elim

/-- Filled pointed families and an uncountable Q-set with
`non(ℳ) = ℵ₁ < cov(ℳ) = 𝔠 = ℵ₂`, with or without a Souslin tree. -/
theorem UniverseProfile.exists_qSet_pointedFilled_smallUniformity (sh : Bool) :
    ∃ N : CTM.{u}, (withQSet true false true true false false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MergeTree.PointedFilledIn N.carrier :=
  exists_qSet_pointedFilled_of_cohen true false sh fun _ ↦ rfl

assert_standard_axioms UniverseProfile.exists_qSet_pointedFilled_largeCover
assert_standard_axioms UniverseProfile.exists_qSet_pointedFilled_smallUniformity

end TopologyByExample.Forcing
