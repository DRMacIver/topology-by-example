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
import TopologyByExample.Forcing.PartitionPromise.SouslinFree
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.SplittingTrees.Branch
import TopologyByExample.Forcing.SplittingTrees.Preserving
import TopologyByExample.Forcing.PartitionPromise.Uniformity
import TopologyByExample.OpenProblems.Resolved.AutomorphismModels.Silver.Iterand

/-!
# Trivial automorphisms with `𝔡 = non(ℳ) = ℵ₁`

Over a model of the diamond principle with `2^ℵ₁ > ℵ₂`, iterate with countable supports Silver
forcing and forcing with splitting trees, each at a reaching set of limit stages, and the forcing
with promises at the other even stages. All these posets are bounding and row preserving, so
`𝔡 = non(ℳ) = ℵ₁` in the last model, and hence `𝔰 = 𝔟 = cov(ℳ) = ℵ₁`. All promises are met, so
Cantor space has no partition into `ℵ₁` closed sets. Each automorphism of the subsets of `ω` modulo
finite sets is induced by a relation with finite rows. If the poset destroying Souslin trees is used
at the odd stages, then there are no Souslin trees. If forcing with splitting trees is used there,
then the Souslin trees of the ground model remain. The collapse of the power set of `ω₁` gives
models of `2^ℵ₁ = 𝔠`.

* `exists_noTree_smallInvariants`: the models without Souslin trees.
* `exists_tree_smallInvariants`: the models with a Souslin tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.SplittingTrees

open Forcing Forcing.TransitiveModel Forcing.ProperIteration Forcing.PartitionPromise
open Forcing.PartitionForcing.Different Forcing.TrivialInPowerRows Forcing.Silver
open Forcing.RowHitting TrivialGluing

/-- The values in the last model, if the iterand `C` is bounding and preserves rows. -/
private theorem givesValues {C : Iterands.{u}} (hC : ∀ M, Supplies (C M) GivesBounding)
    (hCr : ∀ M, Supplies (C M) fun N Q ↦ RowPreserving N.carrier Q) :
    GivesValues splitSpec (fun M ↦ promiseSpec M aleph2In_mem isOrdinal_aleph2In) C
      true false false false false false false := by
  intro M T hT hCH _ hAll G hG
  have hn : MeagreUniformityEqAleph1In (M.extend _ hG).carrier :=
    csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2 (fun _ hγ _ hK ↦
      silverMix_stage (Φ := fun N Q ↦ RowPreserving N.carrier Q) hT supplies_split_rowPreserving
        supplies_silver_rowPreserving (supplies_promise_rowPreserving M _ _) (hCr M) hγ hK)
      (ZFSet.mem_insert _ _) hG
  exact .of_dominating (alternate_dominatingNumberEqAleph1In hCH hAll
      (supplies_limitMix (supplies_mix hT supplies_split_givesBounding
        supplies_silver_givesBounding) (supplies_promise_givesBounding M _ _)) (hC M) hG)
    (iff_of_false Bool.false_ne_true (not_not_intro hn))
    (iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_avoiding
      ((promiseStages_nonlimit _ _ _ _).avoiding hCH hAll hG)))

/-- **Trivial automorphisms with `𝔡 = non(ℳ) = ℵ₁` and without Souslin trees.** A model of `𝔠 = ℵ₂`
with `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = non(ℳ) = ℵ₁`, with either value of `2^ℵ₁ > 𝔠`, without Souslin
trees and without uncountable `Q`-sets, in which Cantor space has no partition into `ℵ₁` closed sets
and each automorphism of the subsets of `ω` modulo finite sets is induced by a relation with finite
rows. -/
theorem exists_noTree_smallInvariants (power : Bool) : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withoutTree power true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_noTree_of_iterand isCatcher_split
    (givesValues (fun _ ↦ supplies_treePoset_givesBounding _ _)
      fun _ ↦ supplies_treePoset_rowPreserving _ _)
    (fun M ↦ supplies_promise_isPicIn M _ _)
    (fun M ↦ (supplies_promise_rowPreserving M _ _).mono fun _ _ h ↦ h.keepsEscape)
    (fun M ↦ supplies_promise_addsReal M _ _) power

/-- **Trivial automorphisms with `𝔡 = non(ℳ) = ℵ₁` and with a Souslin tree.** A model of `𝔠 = ℵ₂`
with `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = non(ℳ) = ℵ₁`, with either value of `2^ℵ₁ > 𝔠`, with a Souslin
tree and without uncountable `Q`-sets, in which Cantor space has no partition into `ℵ₁` closed sets
and each automorphism of the subsets of `ω` modulo finite sets is induced by a relation with finite
rows. -/
theorem exists_tree_smallInvariants (power : Bool) : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withTree power true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_tree_of_iterand isCatcher_split
    (givesValues (fun _ ↦ supplies_split_givesBounding) fun _ ↦ supplies_split_rowPreserving)
    (fun M ↦ supplies_promise_isPicIn M _ _)
    (fun M ↦ (supplies_promise_rowPreserving M _ _).mono fun _ _ h ↦ h.keepsEscape)
    (fun M ↦ (supplies_promise_finitelyDecisive M _ _).mono
      fun _ _ ↦ preservesSouslin_of_finitelyDecisive) power

assert_standard_axioms exists_noTree_smallInvariants
assert_standard_axioms exists_tree_smallInvariants

end TopologyByExample.SplittingTrees
