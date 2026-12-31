/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.ClassChoice
public import TopologyByExample.Forcing.FarRelationRows.JointRows
public import TopologyByExample.Forcing.PointFamilies.Internal
public import TopologyByExample.Forcing.ThinSets.Joint.Tests
public import TopologyByExample.Forcing.ThinSets.Rows
import TopologyByExample.Forcing.CompactPoints.Collapse
import TopologyByExample.Forcing.CompactPoints.JointPoints
import TopologyByExample.Forcing.FreePoints.Collapse
import TopologyByExample.Forcing.JointProfiles.GroundChoice
import TopologyByExample.Forcing.ThinSets.Joint.Collapse
import TopologyByExample.Forcing.ThinSets.Joint.Final
import TopologyByExample.Forcing.ThinSets.Joint.Formula

/-!
# Four simultaneous principles at the limit stages

Use the thin set forcing, followed by the steps for splitting relations
and for omitted points, then add free sets for all point families.
Each limit stage now takes care of all four requirements in its model.
All four principles persist through the final collapse in the models
without Souslin trees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ThinSets.Joint

open TransitiveModel ProperIteration FarRelationRows FarRelationRows.Joint CompactPoints

/-- The joint iterand for the four principles can start in a ground model
with definable choice, so that further orders can be interleaved. -/
theorem hasJointIterands_choice (h : omitted.{u}.HasStage) :
    ∃ M : CTM.{u}, IsGround M.carrier true ∧ HasDefinableChoice M.carrier ∧
      ∃ J, JointIterand M J fun N ↦ SplittingFarHasFreeSequenceIn N.carrier ∧
        SeqCompactPointsFullIn N.carrier ∧ ThinSetPrincipleIn N.carrier ∧
        PointFamiliesFreeIn N.carrier := by
  obtain ⟨M, hM, hc⟩ := exists_isGround_choice.{u}
  obtain ⟨X, hX, hs, hi⟩ := exists_index M.carrier
  obtain ⟨J, hJ⟩ := exists_spec (splitting_hasStage.either h) hc hX hs hi
  have hp := hJ.mono (Ψ := fun N Q ↦ IsPicIn N.carrier Q) fun _ _ h ↦ h.1
  have ht := hJ.mono (Ψ := fun N Q ↦ RowHitting.TotallyProper N.carrier Q) fun _ _ h ↦ h.2.1
  have hf : Supplies J (FreesSplittingFar M) :=
    hJ.mono fun _ _ h hc h1 _ R hR hr hf hs ↦ (h.2.2 hc h1).1 R hR hr (.inl ⟨hf, hs⟩)
  have ho : Supplies J (FreesOmitted M) :=
    hJ.mono fun _ _ h hc h1 _ R F z hr ha ↦
      (h.2.2 hc h1).1 R ha.rel_mem hr (.inr ⟨F, z, ha⟩)
  have h₁ := JointIterand.of_frees hM.ch hp ht hf
  have h₂ := jointIterand_of_freesOmitted hM.ch hp ht ho
  have h₃ := jointIterand_of_thin hM.ch hX hs hi hp ht
    (hJ.mono fun _ _ h hc h1 ↦ (h.2.2 hc h1).2.1)
  refine ⟨M, hM, hc, J, hp, ht, fun S hAll hSJ G hG ↦
    ⟨h₁.last S hAll hSJ G hG, h₂.last S hAll hSJ G hG, h₃.last S hAll hSJ G hG, ?_⟩⟩
  refine hAll.pointFamiliesFreeIn_of_atLimits hM.ch (fun α hα hl K hK hc ↦ ?_) hG
  exact (((hSJ α hα hl).stage hJ hα hK).2.2 hc
    (iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hα) hK)).2.2 hc

/-- Joint iterands for the four principles from a stage for omitted points. -/
theorem hasJointIterands (h : omitted.{u}.HasStage) :
    HasJointIterands fun N : CTM.{u} ↦ SplittingFarHasFreeSequenceIn N.carrier ∧
      SeqCompactPointsFullIn N.carrier ∧ ThinSetPrincipleIn N.carrier ∧
      PointFamiliesFreeIn N.carrier := by
  obtain ⟨M, hM, -, J, hJ⟩ := hasJointIterands_choice h
  exact ⟨M, hM, J, hJ⟩

/-- All four principles are kept by the last step in the joint iterations. -/
theorem keptByLastStep :
    KeptByLastStep fun N : CTM.{u} ↦ SplittingFarHasFreeSequenceIn N.carrier ∧
      SeqCompactPointsFullIn N.carrier ∧ ThinSetPrincipleIn N.carrier ∧
      PointFamiliesFreeIn N.carrier :=
  fun _ _ h hT hc hi ↦ ⟨keptByLastStep_splittingFar _ _ h hT hc hi.1,
    keptByLastStep_seqCompactPoints _ _ h hT hc hi.2.1, h.thinSetPrincipleIn hT hi.2.2.1,
    h.pointFamiliesFreeIn hT hc hi.2.2.2⟩

end TopologyByExample.Forcing.ThinSets.Joint
