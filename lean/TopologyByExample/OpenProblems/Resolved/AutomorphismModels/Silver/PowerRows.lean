/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialityPrinciple
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Examples.CichonInternal
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.OstaszewskiFull.Linked
import TopologyByExample.Forcing.PartitionPromise.SouslinFree
import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.OpenProblems.Resolved.AutomorphismModels.Silver.Iterand

/-!
# Trivial automorphisms with `non(ℳ) = ℵ₁` and `cov(ℳ) = ℵ₂`

Over a model of the diamond principle with `2^ℵ₁ > ℵ₂`, iterate Silver forcing and Cohen forcing
with countable supports, each at a reaching set of stages. In the last model
`𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `cov(ℳ) = 𝔡 = 𝔠 = ℵ₂ < 2^ℵ₁`, and each automorphism of the subsets of `ω`
modulo finite sets is induced by a relation with finite rows. If the poset destroying Souslin trees
is added at the odd stages, then there are no Souslin trees. Otherwise the Souslin trees of the
ground model remain. The collapse of the power set of `ω₁` to `ω₂` gives models of `2^ℵ₁ = 𝔠` with
the same other values.

* `exists_noTree_automorphismsInduced`: the model without Souslin trees.
* `exists_tree_automorphismsInduced`: the model with a Souslin tree.
* `exists_noTree_plain_automorphismsInduced`, `exists_tree_plain_automorphismsInduced`: the models
  of `2^ℵ₁ = 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel ProperIteration ProperPreservation PartitionPromise PartitionForcing.Different
open TrivialGluing Silver RowHitting

/-- The values in the last model, if the iterand `C` preserves rows. -/
private theorem givesValues {C : Iterands.{u}}
    (hC : ∀ M, Supplies (C M) fun N Q ↦ RowPreserving N.carrier Q) :
    GivesValues cohens cohens C true false true true false false false := by
  intro M T hT hCH hTr hAll G hG
  have hA := supplies_cohen_rowPreserving M aleph2In_mem isOrdinal_aleph2In
  have hn : MeagreUniformityEqAleph1In (M.extend _ hG).carrier :=
    csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2 (fun _ hγ _ hK ↦
      silverMix_stage (Φ := fun N Q ↦ RowPreserving N.carrier Q) hT hA
        supplies_silver_rowPreserving hA (hC M) hγ hK) (ZFSet.mem_insert _ _) hG
  have hcov := hAll.not_meagreCovering hCH hG
    (cofinally_silverMix_left hT hTr (supplies_cohen_addsCohen M _ _))
  exact .of_large
    (iff_of_true rfl (meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn))
    (iff_of_false Bool.false_ne_true
      (not_not_intro (meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn)))
    (iff_of_true rfl hcov) (iff_of_false Bool.false_ne_true (not_not_intro hn))
    (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
    (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)

/-- The models without Souslin trees, with either value of `2^ℵ₁`. -/
private theorem exists_noTree (power : Bool) : ∃ N : CTM.{u},
    (UniverseProfile.withoutTree power true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_noTree_of_iterand isCatcher_cohen
    (givesValues fun _ ↦ supplies_treePoset_rowPreserving _ _)
    isCatcher_cohen.isPicIn isCatcher_cohen.keepsEscape isCatcher_cohen.addsReal power

/-- The models with a Souslin tree, with either value of `2^ℵ₁`. -/
private theorem exists_tree (power : Bool) : ∃ N : CTM.{u},
    (UniverseProfile.withTree power true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_tree_of_iterand isCatcher_cohen
    (givesValues fun M ↦ supplies_cohen_rowPreserving M _ _)
    isCatcher_cohen.isPicIn isCatcher_cohen.keepsEscape isCatcher_cohen.preservesSouslin power

/-- **Trivial automorphisms without Souslin trees.** A model of `𝔠 = ℵ₂ < 2^ℵ₁` with
`𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `𝔡 = cov(ℳ) = ℵ₂`, without Souslin trees and without uncountable
`Q`-sets, in which each automorphism of the subsets of `ω` modulo finite sets is induced by a
relation with finite rows. -/
theorem exists_noTree_automorphismsInduced : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withoutTree true true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_noTree true

/-- **Trivial automorphisms with a Souslin tree.** A model of `𝔠 = ℵ₂ < 2^ℵ₁` with
`𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `𝔡 = cov(ℳ) = ℵ₂`, with a Souslin tree and without uncountable `Q`-sets,
in which each automorphism of the subsets of `ω` modulo finite sets is induced by a relation with
finite rows. -/
theorem exists_tree_automorphismsInduced : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withTree true true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_tree true

/-- A model of `2^ℵ₁ = 𝔠 = ℵ₂` with `𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `𝔡 = cov(ℳ) = ℵ₂`, without Souslin
trees and without uncountable `Q`-sets, in which each automorphism of the subsets of `ω` modulo
finite sets is induced by a relation with finite rows. -/
theorem exists_noTree_plain_automorphismsInduced : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withoutTree false true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_noTree false

/-- A model of `2^ℵ₁ = 𝔠 = ℵ₂` with `𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `𝔡 = cov(ℳ) = ℵ₂`, with a Souslin
tree and without uncountable `Q`-sets, in which each automorphism of the subsets of `ω` modulo
finite sets is induced by a relation with finite rows. -/
theorem exists_tree_plain_automorphismsInduced : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withTree false true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_tree false

assert_standard_axioms exists_noTree_plain_automorphismsInduced
assert_standard_axioms exists_tree_plain_automorphismsInduced

assert_standard_axioms exists_noTree_automorphismsInduced
assert_standard_axioms exists_tree_automorphismsInduced

end TopologyByExample.Forcing.TrivialInPowerRows
