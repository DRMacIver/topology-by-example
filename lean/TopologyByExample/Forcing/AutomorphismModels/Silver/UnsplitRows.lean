/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Power
public import TopologyByExample.Forcing.Principles.TrivialAutomorphisms
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.AutomorphismModels.Silver.Iterand
import TopologyByExample.Forcing.AutomorphismModels.Silver.LaverRandomSteps
import TopologyByExample.Forcing.BranchingTower.RandomReal
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
import TopologyByExample.Forcing.FiniteNorm.AlternateBounding
import TopologyByExample.Forcing.FiniteNorm.PreservePoints
import TopologyByExample.Forcing.FiniteNorm.Rows
import TopologyByExample.Forcing.FiniteNorm.Schedule
import TopologyByExample.Forcing.FiniteNorm.Unbounded
import TopologyByExample.Forcing.JointProfiles.Category
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.PointKept.Iterate

/-!
# Trivial automorphisms with a large splitting number and small covering number

The random and Silver stages eliminate nontrivial automorphisms. At even successor
stages the forcing with good families adds unsplit sets. All the iterands are almost
bounding, and preserve avoidance of narrow tests at one common sequence of lengths.
These two facts keep the bounding and covering numbers small.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.TrivialGluing

open Forcing Forcing.TransitiveModel Forcing.ProperIteration Forcing.PartitionPromise
open Forcing.PartitionForcing.Different Forcing.TrivialInPowerRows Forcing.Silver
open Forcing.BranchingTower Forcing.RandomPoint Forcing.CreatureQSet

private noncomputable def goodFamilies : Iterands.{u} :=
  fun M ↦ (FiniteNorm.unsplitIteration M).T

private theorem supplies_unsplit {M : CTM.{u}} : Supplies (goodFamilies M) AddsUnsplit :=
  (FiniteNorm.unsplitIteration M).supplies.mono fun _ _ h ↦ h.unsplit.not_split

private theorem givesValues {C : Iterands.{u}}
    (hb : ∀ M, Supplies (C M) GivesBounding) (hc : ∀ M, Supplies (C M) StageSteps) :
    GivesValues randomSpec goodFamilies C false false true false true false false := by
  intro M T hT hCH _ hAll G hG
  have he (S : CSIterSpec M (aleph2In M.carrier)) (h : Supplies S GivesBounding) :
      Supplies S fun N Q ↦ FiniteNorm.AlmostBounding N.carrier Q :=
    h.mono fun _ _ ↦ FiniteNorm.AlmostBounding.of_givesBounding
  have hk (S : CSIterSpec M (aleph2In M.carrier)) (h : Supplies S StageSteps) :
      Supplies S (StepsFor Num.k) := h.mono fun _ _ h ↦ h Num.k
  have hu : Supplies (goodFamilies M) (StepsFor Num.k) :=
    FiniteNorm.supplies_fk fun _ _ hl hr h1 _ hy ↦
      @FiniteNorm.fkPoset_preservesPoints _ _ _ _ hy hl hr h1
  have ha : Supplies (goodFamilies M) fun N Q ↦ FiniteNorm.AlmostBounding N.carrier Q :=
    (FiniteNorm.unsplitIteration M).supplies.mono fun _ _ h ↦ h.almostBounding
  have hsmall := FiniteNorm.boundingNumberEqAleph1In_iteration hCH hAll.proper
    (fun _ hγ _ hK ↦ silverMix_stage hT (he _ (supplies_random_givesBounding M))
      (he _ supplies_silver_givesBounding) ha (he _ (hb M)) hγ hK) _ hG
  have hcover := PointKept.meagreCovering_of_steps hCH hAll.proper
    (fun _ hγ _ hK ↦ silverMix_stage hT (hk _ supplies_random_stageSteps)
      (hk _ supplies_silver_stageSteps) hu (hk _ (hc M)) hγ hK) hG
  exact .of_bounding (hAll.not_splitting hCH hG supplies_unsplit.cofinally_nonlimit)
    hsmall (iff_of_false Bool.false_ne_true (not_not_intro hcover))

/-- With either type of power set at `ℵ₁` and either truth value of Souslin's hypothesis,
trivial automorphisms are consistent with `𝔟 = cov(ℳ) = ℵ₁ < 𝔰 = 𝔠 = ℵ₂` and no
uncountable Q-set. -/
theorem exists_unsplit_random (power tree : Bool) : ∃ N : CTM.{u},
    (UniverseProfile.withoutQSet power tree false false true false true false false).Holds
      N.carrier ∧ ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier := by
  have hp (M : CTM.{u}) : Supplies (goodFamilies M) fun N Q ↦ IsPicIn N.carrier Q :=
    (FiniteNorm.unsplitIteration M).supplies.mono fun _ _ h ↦ h.isPicIn
  have hk (M : CTM.{u}) : Supplies (goodFamilies M) fun N Q ↦ KeepsEscape N.carrier Q :=
    FiniteNorm.supplies_fk fun _ ↦ FiniteNorm.keepsEscape_fkPoset
  cases tree
  · exact exists_noTree_of_iterand isCatcher_random
      (givesValues (fun _ ↦ supplies_treePoset_givesBounding _ _)
        fun _ ↦ supplies_treePoset_stageSteps _ _) hp hk
      (fun _ ↦ supplies_unsplit.mono fun _ _ h ↦ h.addsReal) power
  · exact exists_tree_of_iterand isCatcher_random
      (givesValues supplies_random_givesBounding fun _ ↦ supplies_random_stageSteps) hp hk
      (fun M ↦ (FiniteNorm.unsplitIteration M).supplies.mono fun _ _ h ↦ h.souslin) power

assert_standard_axioms exists_unsplit_random

end TopologyByExample.TrivialGluing
