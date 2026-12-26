/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialityPrinciple
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.BranchingTower.RandomReal
import TopologyByExample.Forcing.TrivialMiller.Values
import TopologyByExample.OpenProblems.Resolved.AutomorphismModels.Silver.Iterand

/-!
# Trivial automorphisms with `𝔟 = cov(ℳ) = ℵ₁` and large `𝔡` and `non(ℳ)`

Over a model of the diamond principle with `2^ℵ₁ > ℵ₂`, iterate with countable supports Silver
forcing and random forcing, each at a reaching set of limit stages, and Miller forcing at the other
even stages. The random reals give `non(ℳ) > ℵ₁`, and the Miller reals give `𝔡 > ℵ₁`. The iterands
preserve the sets of intervals which are closed under shrinking, so `𝔰 = 𝔟 = ℵ₁`. Each element of
the last model belongs to a countable elementary submodel over which some point of the ground model
is random, so `cov(ℳ) = ℵ₁`. Each automorphism of the subsets of `ω` modulo finite sets is induced
by a relation with finite rows. If the poset destroying Souslin trees is used at the odd stages,
then there are no Souslin trees. If random forcing is used there, then the Souslin trees of the
ground model remain. The collapse of the power set of `ω₁` gives models of `2^ℵ₁ = 𝔠`.

* `exists_noTree_miller_random`: the models without Souslin trees.
* `exists_tree_miller_random`: the models with a Souslin tree.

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

/-- The values in the last model, if the iterand `C` has the one-step properties for points and for
sets of intervals. -/
private theorem givesValues {C : Iterands.{u}}
    (hCs : ∀ (M : CTM.{u}) {ι r O J : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ},
      RandomGuess.IsGround M.carrier ι r U → (∀ T ∈ pointSystems M.carrier U, T.Merges O J) →
        Supplies (C M) (PointSteps M.carrier U O J))
    (hCi : ∀ M, Supplies (C M) (PreservesIntervals M)) :
    GivesValues randomSpec (fun M ↦ millerIterSpec M) C true false true false true false false := by
  intro M T hT hCH h1 hAll G hG
  exact invariantValues_of_steps hCH hAll
    (fun h hm _ hγ _ hK ↦ silverMix_stage hT (supplies_random_pointSteps h hm)
      (supplies_silver_pointSteps h hm) (supplies_miller_pointSteps h hm) (hCs M h hm) hγ hK)
    (fun _ hγ _ hK ↦ silverMix_stage hT supplies_random_intervals supplies_silver_intervals
      supplies_miller_intervals (hCi M) hγ hK)
    (cofinally_silverMix_left hT h1 (supplies_random_makesMeagre M))
    supplies_miller_addsUnbounded.cofinally_nonlimit hG

/-- **Trivial automorphisms with `cov(ℳ) = 𝔟 = ℵ₁`, large `𝔡` and `non(ℳ)`, and without Souslin
trees.** A model of `𝔠 = ℵ₂` with `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡 = non(ℳ) = ℵ₂`, with either value of
`2^ℵ₁ > 𝔠`, without Souslin trees and without uncountable `Q`-sets, in which each automorphism of
the subsets of `ω` modulo finite sets is induced by a relation with finite rows. -/
theorem exists_noTree_miller_random (power : Bool) : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withoutTree power true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_noTree_of_iterand isCatcher_random
    (givesValues (fun _ _ _ _ _ _ h _ ↦ supplies_treePoset_pointSteps h _ _)
      fun _ ↦ supplies_treePoset_intervals _ _)
    (fun _ ↦ supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller)
    (fun _ ↦ supplies_miller.mono fun _ _ h ↦ h ▸ rowPreserving_miller.keepsEscape)
    (fun _ ↦ supplies_miller.mono fun N _ h ↦ h ▸ addsReal_miller N) power

/-- **Trivial automorphisms with `cov(ℳ) = 𝔟 = ℵ₁`, large `𝔡` and `non(ℳ)`, and with a Souslin
tree.** A model of `𝔠 = ℵ₂` with `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡 = non(ℳ) = ℵ₂`, with either value of
`2^ℵ₁ > 𝔠`, with a Souslin tree and without uncountable `Q`-sets, in which each automorphism of the
subsets of `ω` modulo finite sets is induced by a relation with finite rows. -/
theorem exists_tree_miller_random (power : Bool) : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withTree power true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_tree_of_iterand isCatcher_random
    (givesValues (fun _ _ _ _ _ _ ↦ supplies_random_pointSteps) fun _ ↦ supplies_random_intervals)
    (fun _ ↦ supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller)
    (fun _ ↦ supplies_miller.mono fun _ _ h ↦ h ▸ rowPreserving_miller.keepsEscape)
    (fun _ ↦ supplies_miller.mono fun N _ h ↦ h ▸ preservesSouslin_miller N) power

assert_standard_axioms exists_noTree_miller_random
assert_standard_axioms exists_tree_miller_random

end TopologyByExample.TrivialGluing
