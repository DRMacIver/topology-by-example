/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AutomorphismModels.Silver.SlotSchedule
public import TopologyByExample.Forcing.MeasuredModel.Slots.Points.Result
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.AutomorphismModels.Silver.MathiasEscape
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.Mathias.Souslin
import TopologyByExample.Forcing.MeasuredModel.Slots.Points.Partners
import TopologyByExample.Forcing.PointKept.Keeps
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.Model

/-!
# Induced automorphisms with Borel's conjecture, a Q-set and large splitting

Between the splitting tasks, run both Mathias and Laver forcing cofinally.
The Mathias reals keep small families from splitting all infinite sets.
The Laver stages give Borel's conjecture because all the iterands preserve
point tests at arbitrary sequences of lengths. The same tests at the fixed
lengths for the forbidden digits ensure that every splitting task is valid.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel ProperIteration ProperPreservation CreatureModel MeasuredModel RandomPoint
open UniverseProfile PartitionForcing.Different TrivialInPowerRows

private theorem slotPartner_mathias {M : CTM.{u}} {sh : Bool} :
    SlotPartner sh (mathiasIterSpec M) :=
  ⟨supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias,
    fun _ _ hcc hs _ hτ ↦ Iterand.small_niceName hcc hs hτ,
    supplies_mathias.mono fun _ _ h ↦ h ▸ mathiasPoset_keepsEscape,
    fun _ ↦ supplies_mathias.mono fun N _ h ↦ h ▸ PartitionForcing.preservesSouslin_mathias N⟩

/-- Borel's conjecture, an uncountable Q-set and induced automorphisms can hold
with large splitting number and either truth value of Souslin's hypothesis. -/
theorem exists_qSet_borel_automorphismsInduced (sh : Bool) :
    ∃ N : CTM.{u}, (withQSet false true true false true true false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier ∧
      UnseparatedStepsIn N.carrier ∧ ¬ MillerReapingIn N.carrier ∧
      ¬ SmallHittingSubfamiliesIn N.carrier ∧
      (sh = true → ThinSetPrincipleIn N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
        SeqCompactPointsFullIn N.carrier) := by
  obtain ⟨M, ι, r, Y, D, F, b, hb, T, G, hG, hGCH, hY, hD, hF, hx, hw, hBk, run⟩ :=
    exists_slotRun_pair mathiasIterSpec laverIterSpec sh (fun _ ↦ slotPartner_mathias)
      (fun _ ↦ slotPartner_laver)
  have hCH := gchIn_implies_chIn hGCH
  have ht : Supplies T StageSteps := run.other_pair
    (supplies_mathias.mono fun _ _ h ↦ h ▸
      stageSteps_of_hasLaverProperty hasLaverProperty_mathias isPicIn_mathias.proper)
    supplies_laver_stageSteps supplies_silver_stageSteps supplies_measured_stageSteps
    fun _ _ h ↦ stageSteps_of_totallyProper h
  have hL : LaverStages (F.withSplitting hb T) := by
    intro α hα
    obtain ⟨β, hβ, hαβ, h⟩ := run.cofinal_empty supplies_laver α hα
    exact ⟨β, hβ, hαβ, h hβ⟩
  have hbo := borelIn_of_point_stages (stages_withSplitting F hb ht) run.allPic hL hCH
    (PointKept.keepsPoints hD) hF hG
  have hbd := run.allPic.not_bounding hCH hG (run.cofinal_empty supplies_laver_addsDominating)
  have hs := run.allPic.not_splitting hCH hG (run.cofinal supplies_mathias_addsUnsplit)
  obtain ⟨hQ, hcov, hc, hn⟩ := last_model_of_point_steps run.allPic run.small
    (ht.mono fun _ _ h ↦ h _) hGCH hBk hY hD hF hx hw hG
    (fun h ↦ hbd (chIn_implies_boundingNumberEqAleph1In h))
  exact ⟨_, (InvariantValues.of_mathias hs hbd hbo).holds_withQSet hc hQ
    (CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov) run.tree, hc,
    run.induced, run.steps, run.reaping, hn, run.points⟩

assert_standard_axioms exists_qSet_borel_automorphismsInduced

end TopologyByExample.Forcing.BranchingTower
