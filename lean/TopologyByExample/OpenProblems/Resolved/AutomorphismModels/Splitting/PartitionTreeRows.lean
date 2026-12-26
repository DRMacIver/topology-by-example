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
import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.PartitionTight.SouslinFree
import TopologyByExample.Forcing.Proper.LaverDecision
import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.SplittingTrees.Branch
import TopologyByExample.Forcing.SplittingTrees.Preserving
import TopologyByExample.Forcing.SplittingTrees.Lines
import TopologyByExample.Forcing.TrivialGluing.SilverLines
import TopologyByExample.OpenProblems.Resolved.AutomorphismModels.Silver.Iterand

/-!
# Trivial automorphisms, `𝔡 = non(ℳ) = ℵ₁` and a partition of Cantor space

Over a model of the diamond principle with `2^ℵ₁ > ℵ₂`, iterate with countable supports Silver
forcing and forcing with splitting trees at the even stages, with each of them at a reaching set of
limit stages. All these posets are bounding and row preserving, so `𝔡 = non(ℳ) = ℵ₁` in the last
model, and hence `𝔰 = 𝔟 = cov(ℳ) = ℵ₁`. All iterands have the one-step preservation property for the
lines of a partition of the Cantor space of the ground model into closed sets, so the Cantor space
of the last model is a union of `ℵ₁` pairwise disjoint nonempty closed sets. Each automorphism of
the subsets of `ω` modulo finite sets is induced by a relation with finite rows. If the poset
destroying Souslin trees is used at the odd stages, then there are no Souslin trees. If forcing with
splitting trees is used there, then the Souslin trees of the ground model remain. The collapse of
the power set of `ω₁` gives models of `2^ℵ₁ = 𝔠`.

* `exists_noTree_smallInvariants_partition`: the models without Souslin trees.
* `exists_tree_smallInvariants_partition`: the models with a Souslin tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.SplittingTrees

open Forcing Forcing.TransitiveModel Forcing.ProperIteration Forcing.PartitionPromise
open Forcing.TrivialInPowerRows Forcing.Silver Forcing.PartitionTight Forcing.PPointLimit
open Forcing.PartitionForcing Forcing.PartitionForcing.Different Forcing.RowHitting TrivialGluing

/-- There are a tower and a family of closed sets whose lines are preserved by Silver forcing and by
forcing with splitting trees. -/
private theorem exists_lines_mix {M : CTM.{u}} (hCH : CHIn M.carrier) : ∃ D B A e X : ZFSet.{u},
    PartitionQSet.Lines M.carrier D B A e X ∧
      Supplies (silverSpec M) (fun N Q ↦ PreservesLines N.carrier Q D (Index M.carrier) B X) ∧
      Supplies (splitSpec M) fun N Q ↦ PreservesLines N.carrier Q D (Index M.carrier) B X :=
  let ⟨D, B, A, e, X, hL, hs, hX⟩ := exists_lines_silver hCH lineParams_mem
  ⟨D, B, A, e, X, hL, supplies_silver.mono fun _ _ ⟨h, he⟩ ↦ he ▸ hs h,
    supplies_split.mono fun W _ ⟨h, he⟩ ↦ he ▸ preservesLines_split h (hX W.carrier)⟩

/-- The values in the last model, if the iterand `C` is bounding and preserves rows and the lines
which forcing with splitting trees preserves. -/
private theorem givesValues {C : Iterands.{u}} (hC : ∀ M, Supplies (C M) GivesBounding)
    (hCr : ∀ M, Supplies (C M) fun N Q ↦ RowPreserving N.carrier Q)
    (hCl : ∀ (M : CTM.{u}) (D B X : ZFSet.{u}), Supplies (splitSpec M)
      (fun N Q ↦ PreservesLines N.carrier Q D (Index M.carrier) B X) →
        Supplies (C M) fun N Q ↦ PreservesLines N.carrier Q D (Index M.carrier) B X) :
    GivesValues splitSpec splitSpec C true false false false false false true := by
  intro M T hT hCH _ hAll G hG
  obtain ⟨D, B, A, e, X, hL, hs, hr⟩ := exists_lines_mix hCH
  have hP := hL.closedPartitionIn hAll.proper (fun _ hγ _ hK ↦
    silverMix_stage hT hr hs hr (hCl M D B X hr) hγ hK) hG
  have hn : MeagreUniformityEqAleph1In (M.extend _ hG).carrier :=
    csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2 (fun _ hγ _ hK ↦
      silverMix_stage (Φ := fun N Q ↦ RowPreserving N.carrier Q) hT supplies_split_rowPreserving
        supplies_silver_rowPreserving supplies_split_rowPreserving (hCr M) hγ hK)
      (ZFSet.mem_insert _ _) hG
  exact .of_dominating (alternate_dominatingNumberEqAleph1In hCH hAll
      (supplies_limitMix (supplies_mix hT supplies_split_givesBounding
        supplies_silver_givesBounding) supplies_split_givesBounding) (hC M) hG)
    (iff_of_false Bool.false_ne_true (not_not_intro hn)) (iff_of_true rfl hP)

/-- **Trivial automorphisms with `𝔡 = non(ℳ) = ℵ₁`, a partition and no Souslin trees.** A model of
`𝔠 = ℵ₂` with `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = non(ℳ) = ℵ₁`, with either value of `2^ℵ₁ > 𝔠`,
without Souslin trees and without uncountable `Q`-sets, in which Cantor space
is a union of `ℵ₁` disjoint nonempty closed sets and each automorphism of the subsets of `ω` modulo
finite sets is induced by a relation with finite rows. -/
theorem exists_noTree_smallInvariants_partition (power : Bool) : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withoutTree power true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_noTree_of_iterand isCatcher_split (givesValues
      (fun _ ↦ supplies_treePoset_givesBounding _ _)
      (fun _ ↦ supplies_treePoset_rowPreserving _ _)
      fun _ _ _ _ _ ↦ supplies_treePoset_preservesLines _ _ _ _ _ _)
    isCatcher_split.isPicIn isCatcher_split.keepsEscape isCatcher_split.addsReal power

/-- **Trivial automorphisms with `𝔡 = non(ℳ) = ℵ₁`, a partition and a Souslin tree.** A model of
`𝔠 = ℵ₂` with `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = non(ℳ) = ℵ₁`, with either value of `2^ℵ₁ > 𝔠`,
with a Souslin tree and without uncountable `Q`-sets, in which Cantor space
is a union of `ℵ₁` disjoint nonempty closed sets and each automorphism of the subsets of `ω` modulo
finite sets is induced by a relation with finite rows. -/
theorem exists_tree_smallInvariants_partition (power : Bool) : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withTree power true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_tree_of_iterand isCatcher_split
    (givesValues (fun _ ↦ supplies_split_givesBounding) (fun _ ↦ supplies_split_rowPreserving)
      fun _ _ _ _ h ↦ h)
    isCatcher_split.isPicIn isCatcher_split.keepsEscape isCatcher_split.preservesSouslin power

assert_standard_axioms exists_noTree_smallInvariants_partition
assert_standard_axioms exists_tree_smallInvariants_partition

end TopologyByExample.SplittingTrees
