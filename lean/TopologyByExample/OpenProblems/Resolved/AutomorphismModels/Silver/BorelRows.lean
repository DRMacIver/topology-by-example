/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialityPrinciple
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.BranchingTower.RandomReal
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.LaverAlternation.Souslin
import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.OpenProblems.Resolved.AutomorphismModels.Silver.LaverEscape
import TopologyByExample.OpenProblems.Resolved.AutomorphismModels.Silver.LaverRandomSteps
import TopologyByExample.Forcing.TrivialMiller.Values
import TopologyByExample.OpenProblems.Resolved.AutomorphismModels.Silver.Iterand

/-!
# Trivial automorphisms with Borel's conjecture and `𝔰 = ℵ₁ < 𝔟`

Over a model of the diamond principle with `2^ℵ₁ > ℵ₂`, iterate with countable supports Silver
forcing and random forcing, each at a reaching set of limit stages, and Laver forcing at the other
even stages. The Laver reals give `𝔟 > ℵ₁`. Each element of the last model belongs to a countable
elementary submodel over which some point of the ground model is random, so `𝔰 = ℵ₁`. All iterands
keep the points off narrow lists of strings, so Borel's conjecture holds in the last model, and
hence `cov(ℳ) = ℵ₁`. Each automorphism of the subsets of `ω` modulo finite sets is induced by a
relation with finite rows. If the poset destroying Souslin trees is used at the odd stages, then
there are no Souslin trees. If random forcing is used there, then the Souslin trees of the ground
model remain. The collapse of the power set of `ω₁` gives models of `2^ℵ₁ = 𝔠`.

* `exists_noTree_laver_random`: the models without Souslin trees.
* `exists_tree_laver_random`: the models with a Souslin tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.TrivialGluing

open Forcing Forcing.TransitiveModel Forcing.ProperIteration Forcing.PartitionPromise
open Forcing.PartitionForcing.Different Forcing.TrivialInPowerRows Forcing.Silver
open Forcing.CreatureModel Forcing.RowHitting Forcing.TrivialMiller
open TopologyByExample.Forcing.BranchingTower
open Forcing.RandomPoint Forcing.LaverHitting

/-- The values in the last model, if the iterand `C` has the one-step properties for the points of
the ground model and for all points. -/
private theorem givesValues {C : Iterands.{u}}
    (hCs : ∀ (M : CTM.{u}) {ι r O J : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ},
      RandomGuess.IsGround M.carrier ι r U → (∀ T ∈ pointSystems M.carrier U, T.Merges O J) →
        Supplies (C M) (TrivialMiller.PointSteps M.carrier U O J))
    (hCl : ∀ M, Supplies (C M) StageSteps) :
    GivesValues randomSpec (fun M ↦ laverIterSpec M) C true true true false true true false := by
  intro M T hT hCH _ hAll G hG
  obtain ⟨ι, r, U, h⟩ := RandomGuess.exists_isGround hCH
  obtain ⟨O, hO, J, hJ, hm⟩ := exists_merges_points M.carrier U
  obtain ⟨p, hp, hL⟩ := exists_groundSteps_laver h O J
  have hs := splittingNumber_of_steps h hO hJ hp hm hAll.proper (fun _ hγ _ hK ↦ silverMix_stage hT
    ((supplies_random_pointSteps h hm).mono fun _ _ ↦ groundSteps_of_pointSteps)
    ((supplies_silver_pointSteps h hm).mono fun _ _ ↦ groundSteps_of_pointSteps)
    (supplies_laver.mono fun N _ h ↦ h ▸ hL N)
    ((hCs M h hm).mono fun _ _ ↦ groundSteps_of_pointSteps) hγ hK) hG
  have hB := borelIn_of_steps hCH hAll supplies_laver.cofinally_nonlimit (fun _ hγ _ hK ↦
    silverMix_stage hT supplies_random_stageSteps supplies_silver_stageSteps
      supplies_laver_stageSteps (hCl M) hγ hK) hG
  exact .of_laver hs
    (hAll.not_bounding hCH hG supplies_laver_addsDominating.cofinally_nonlimit) hB

/-- **Trivial automorphisms with Borel's conjecture and `𝔰 = ℵ₁ < 𝔟`, without Souslin trees.** A
model of `𝔠 = ℵ₂` with `𝔰 = cov(ℳ) = ℵ₁` and `𝔟 = 𝔡 = non(ℳ) = ℵ₂`, with either value of
`2^ℵ₁ > 𝔠`, without Souslin trees and without uncountable `Q`-sets, in which Borel's conjecture
holds and each automorphism of the subsets of `ω` modulo finite sets is induced by a relation with
finite rows. -/
theorem exists_noTree_laver_random (power : Bool) : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withoutTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_noTree_of_iterand isCatcher_random
    (givesValues (fun _ _ _ _ _ _ h _ ↦ supplies_treePoset_pointSteps h _ _)
      fun _ ↦ supplies_treePoset_stageSteps _ _)
    (fun _ ↦ supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver)
    (fun _ ↦ supplies_laver.mono fun _ _ h ↦ h ▸ laverPoset_keepsEscape)
    (fun _ ↦ supplies_laver.mono fun N _ h ↦ h ▸ addsReal_laver N) power

/-- **Trivial automorphisms with Borel's conjecture and `𝔰 = ℵ₁ < 𝔟`, and with a Souslin tree.** A
model of `𝔠 = ℵ₂` with `𝔰 = cov(ℳ) = ℵ₁` and `𝔟 = 𝔡 = non(ℳ) = ℵ₂`, with either value of
`2^ℵ₁ > 𝔠`, with a Souslin tree and without uncountable `Q`-sets, in which Borel's conjecture
holds and each automorphism of the subsets of `ω` modulo finite sets is induced by a relation with
finite rows. -/
theorem exists_tree_laver_random (power : Bool) : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_tree_of_iterand isCatcher_random
    (givesValues (fun _ _ _ _ _ _ ↦ supplies_random_pointSteps) fun _ ↦ supplies_random_stageSteps)
    (fun _ ↦ supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver)
    (fun _ ↦ supplies_laver.mono fun _ _ h ↦ h ▸ laverPoset_keepsEscape)
    (fun _ ↦ supplies_laver.mono fun N _ h ↦ h ▸ LaverAlternation.preservesSouslin_laver N) power

assert_standard_axioms exists_noTree_laver_random
assert_standard_axioms exists_tree_laver_random

end TopologyByExample.TrivialGluing
