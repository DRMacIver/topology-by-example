/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AutomorphismModels.Silver.SlotSchedule
public import TopologyByExample.Forcing.MeasuredModel.Slots.Points.Result
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FiniteNorm.Alternate
import TopologyByExample.Forcing.FiniteNorm.PreservePoints
import TopologyByExample.Forcing.FiniteNorm.Rows
import TopologyByExample.Forcing.FiniteNorm.Schedule
import TopologyByExample.Forcing.JointProfiles.Category
import TopologyByExample.Forcing.MeasuredModel.Slots.Points.Partners
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding

/-!
# Induced automorphisms with a Q-set and large splitting

Forcing with good families adds unsplit reals at arbitrarily late stages and so
makes the splitting number large. The forcing is almost bounding. It preserves
the point tests at one fixed sequence of lengths, enough to validate every
measured splitting task. The Silver and measured tree stages used for the
automorphisms preserve the same tests.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel ProperIteration CreatureModel CreatureQSet MeasuredModel RandomPoint
open UniverseProfile PartitionForcing.Different Silver MeasuredTrees

private theorem slotPartner_unsplit (sh : Bool) (M : CTM.{u}) :
    SlotPartner sh (FiniteNorm.unsplitIteration M).T :=
  ⟨(FiniteNorm.unsplitIteration M).supplies.mono fun _ _ h ↦ h.isPicIn,
    (FiniteNorm.unsplitIteration M).small,
    FiniteNorm.supplies_fk fun _ ↦ FiniteNorm.keepsEscape_fkPoset,
    fun _ ↦ (FiniteNorm.unsplitIteration M).supplies.mono fun _ _ h ↦ h.souslin⟩

/-- When `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, an uncountable Q-set and induced automorphisms
can coexist with either truth value of Souslin's hypothesis. -/
theorem exists_qSet_unsplit_automorphismsInduced (sh : Bool) :
    ∃ N : CTM.{u}, (withQSet false false true false true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier ∧
      UnseparatedStepsIn N.carrier ∧ ¬ MillerReapingIn N.carrier ∧
      ¬ SmallHittingSubfamiliesIn N.carrier ∧
      (sh = true → ThinSetPrincipleIn N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
        SeqCompactPointsFullIn N.carrier) := by
  obtain ⟨M, ι, r, Y, D, F, b, hb, T, G, hG, hGCH, hY, hD, hF, hx, hw, hBk, run⟩ :=
    exists_slotRun (fun M ↦ (FiniteNorm.unsplitIteration M).T) sh (slotPartner_unsplit sh)
  have hv := (FiniteNorm.unsplitIteration M).supplies
  have ha : Supplies T fun N Q ↦ FiniteNorm.AlmostBounding N.carrier Q :=
    run.other (hv.mono fun _ _ h ↦ h.almostBounding)
      (supplies_silver_givesBounding.mono fun _ _ ↦ .of_givesBounding)
      (supplies_measured_givesBounding.mono fun _ _ ↦ .of_givesBounding)
      fun _ _ h ↦ .of_givesBounding (PartitionPromise.givesBounding_of_totallyProper h)
  have hR : Supplies T (StepsFor Num.k) :=
    run.other (FiniteNorm.supplies_fk fun _ _ hl hr h1 _ hy ↦
      @FiniteNorm.fkPoset_preservesPoints _ _ _ _ hy hl hr h1)
      (supplies_silver_stageSteps.mono fun _ _ h ↦ h _)
      (supplies_measured_stageSteps.mono fun _ _ h ↦ h _)
      fun _ _ h ↦ stageSteps_of_totallyProper h _
  obtain ⟨hbd, hs⟩ := FiniteNorm.bounding_and_not_splitting hb run.allPic ha
    (gchIn_implies_chIn hGCH) (run.cofinal (hv.mono fun _ _ h ↦ h.unsplit)) hG
  obtain ⟨hQ, hcov, hc, hn⟩ := last_model_of_point_steps run.allPic run.small hR hGCH hBk
    hY hD hF hx hw hG fun h ↦ hs (chIn_implies_splittingNumberEqAleph1In h)
  have h := InvariantValues.of_bounding hs hbd (iff_of_false Bool.false_ne_true
    (not_not_intro hcov))
  exact ⟨_, h.holds_withQSet hc hQ (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd)
    run.tree, hc, run.induced, run.steps, run.reaping, hn, run.points⟩

assert_standard_axioms exists_qSet_unsplit_automorphismsInduced

end TopologyByExample.Forcing.BranchingTower
