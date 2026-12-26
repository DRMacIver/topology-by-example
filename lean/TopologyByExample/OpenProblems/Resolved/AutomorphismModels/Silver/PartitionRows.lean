/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialityPrinciple
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.PartitionPromise.Uniformity
import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.PartitionTight.SouslinFree
import TopologyByExample.Forcing.Proper.LaverDecision
import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.BranchingTower.RandomReal
import TopologyByExample.Forcing.TrivialGluing.RandomLines
import TopologyByExample.Forcing.TrivialGluing.SilverLines
import TopologyByExample.OpenProblems.Resolved.AutomorphismModels.Silver.Iterand

/-!
# Trivial automorphisms, `𝔡 = ℵ₁ < non(ℳ)` and a partition of Cantor space

Over a model of the diamond principle with `2^ℵ₁ > ℵ₂`, iterate with countable supports Silver
forcing and random forcing at the even stages, with each of them at a reaching set of limit stages.
All these posets are bounding, so `𝔡 = ℵ₁` in the last model, and hence `𝔰 = 𝔟 = cov(ℳ) = ℵ₁`. The
random reals give `non(ℳ) > ℵ₁`. All iterands have the one-step preservation property for the
lines of a partition of the Cantor space of the ground model into closed sets, so the Cantor space
of the last model is a union of `ℵ₁` pairwise disjoint nonempty closed sets. Each automorphism of
the subsets of `ω` modulo finite sets is induced by a relation with finite rows. If the poset
destroying Souslin trees is used at the odd stages, then there are no Souslin trees. If random
forcing is used there, then the Souslin trees of the ground model remain. The collapse of the
power set of `ω₁` gives models of `2^ℵ₁ = 𝔠`.

* `exists_noTree_partition`: the models without Souslin trees.
* `exists_tree_partition`: the models with a Souslin tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.TrivialGluing

open Forcing Forcing.TransitiveModel Forcing.ProperIteration Forcing.PartitionPromise
open Forcing.TrivialInPowerRows Forcing.Silver Forcing.PartitionTight Forcing.PPointLimit
open Forcing.PartitionForcing Forcing.PartitionForcing.Different Forcing.RowHitting
open TopologyByExample.Forcing.BranchingTower

/-- There are a tower and a family of closed sets whose lines are preserved by Silver forcing and by
random forcing. -/
private theorem exists_lines_mix {M : CTM.{u}} (hCH : CHIn M.carrier) : ∃ D B A e X : ZFSet.{u},
    PartitionQSet.Lines M.carrier D B A e X ∧
      Supplies (silverSpec M) (fun N Q ↦ PreservesLines N.carrier Q D (Index M.carrier) B X) ∧
      Supplies (randomSpec M) fun N Q ↦ PreservesLines N.carrier Q D (Index M.carrier) B X :=
  let ⟨D, B, A, e, X, hL, hs, hX⟩ := exists_lines_silver hCH measureParams_mem
  ⟨D, B, A, e, X, hL, supplies_silver.mono fun _ _ ⟨h, he⟩ ↦ he ▸ hs h,
    (supplies_random M).mono fun W _ he ↦ he ▸ preservesLines_randomTrees (hX W.carrier)⟩

/-- The values in the last model, if the iterand `C` is bounding and preserves lines which random
forcing preserves. -/
private theorem givesValues {C : Iterands.{u}} (hC : ∀ M, Supplies (C M) GivesBounding)
    (hCl : ∀ (M : CTM.{u}) (D B X : ZFSet.{u}), Supplies (randomSpec M)
      (fun N Q ↦ PreservesLines N.carrier Q D (Index M.carrier) B X) →
        Supplies (C M) fun N Q ↦ PreservesLines N.carrier Q D (Index M.carrier) B X) :
    GivesValues randomSpec randomSpec C true false false false true false true := by
  intro M T hT hCH h1 hAll G hG
  obtain ⟨D, B, A, e, X, hL, hs, hr⟩ := exists_lines_mix hCH
  have hP := hL.closedPartitionIn hAll.proper (fun _ hγ _ hK ↦
    silverMix_stage hT hr hs hr (hCl M D B X hr) hγ hK) hG
  exact .of_dominating (alternate_dominatingNumberEqAleph1In hCH hAll
      (supplies_limitMix (supplies_mix hT (supplies_random_givesBounding M)
        supplies_silver_givesBounding) (supplies_random_givesBounding M)) (hC M) hG)
    (iff_of_true rfl (hAll.not_meagreUniformity hCH hG
      (cofinally_silverMix_left hT h1 (supplies_random_makesMeagre M)))) (iff_of_true rfl hP)

/-- **Trivial automorphisms with `𝔡 = ℵ₁ < non(ℳ)`, a partition and no Souslin trees.** A model of
`𝔠 = ℵ₂` with `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = ℵ₁` and `non(ℳ) = ℵ₂`, with either value of `2^ℵ₁ > 𝔠`,
without Souslin trees and without uncountable `Q`-sets, in which Cantor space
is a union of `ℵ₁` disjoint nonempty closed sets and each automorphism of the subsets of `ω` modulo
finite sets is induced by a relation with finite rows. -/
theorem exists_noTree_partition (power : Bool) : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withoutTree power true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_noTree_of_iterand isCatcher_random (givesValues
      (fun _ ↦ supplies_treePoset_givesBounding _ _)
      fun _ _ _ _ _ ↦ supplies_treePoset_preservesLines _ _ _ _ _ _)
    isCatcher_random.isPicIn isCatcher_random.keepsEscape isCatcher_random.addsReal power

/-- **Trivial automorphisms with `𝔡 = ℵ₁ < non(ℳ)`, a partition and a Souslin tree.** A model of
`𝔠 = ℵ₂` with `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = ℵ₁` and `non(ℳ) = ℵ₂`, with either value of `2^ℵ₁ > 𝔠`,
with a Souslin tree and without uncountable `Q`-sets, in which Cantor space
is a union of `ℵ₁` disjoint nonempty closed sets and each automorphism of the subsets of `ω` modulo
finite sets is induced by a relation with finite rows. -/
theorem exists_tree_partition (power : Bool) : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withTree power true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_tree_of_iterand isCatcher_random
    (givesValues supplies_random_givesBounding fun _ _ _ _ h ↦ h)
    isCatcher_random.isPicIn isCatcher_random.keepsEscape isCatcher_random.preservesSouslin power

assert_standard_axioms exists_noTree_partition
assert_standard_axioms exists_tree_partition

end TopologyByExample.TrivialGluing
