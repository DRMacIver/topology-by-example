/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Power
public import TopologyByExample.Forcing.Principles.TrivialAutomorphisms
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.AutomorphismModels.Silver.Iterand
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.ConvergenceModels.MoreIterationModels
import TopologyByExample.Forcing.JointProfiles.Category
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Trivial automorphisms with `non(ℳ) = ℵ₁` and `cov(ℳ) = ℵ₂`

Over a model of the diamond principle with `2^ℵ₁ > ℵ₂`, iterate Silver forcing and Cohen forcing
with countable supports, each at a reaching set of stages. In the last model
`𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `cov(ℳ) = 𝔡 = 𝔠 = ℵ₂ < 2^ℵ₁`, and each automorphism of the subsets of `ω`
modulo finite sets is induced by a relation with finite rows. If the poset destroying Souslin trees
is added at the odd stages, then there are no Souslin trees. Otherwise the Souslin trees of the
ground model remain. The collapse of the power set of `ω₁` to `ω₂` gives models of `2^ℵ₁ = 𝔠` with
the same other values.

Every model has small hitting subfamilies. In the models of `2^ℵ₁ = 𝔠`, small tests for filters
give the splitting columns principle.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel ProperIteration ProperPreservation PartitionPromise PartitionForcing.Different
open TrivialGluing Silver RowHitting

/-- A single indexed row hypothesis gives the category and convergence conclusions. -/
private theorem givesValues {C : Iterands.{u}}
    (hC : ∀ M, Supplies (C M) fun N Q ↦ IndexedRows.RowPreserving N.carrier Q) :
    GivesValuesWith cohens cohens C true false true true false false false
      SplittingColumns.Hitting := by
  intro M T hT hCH hTr hAll G hG
  have hA := SplittingColumns.supplies_cohen_rowPreserving (M := M) aleph2In_mem isOrdinal_aleph2In
  obtain ⟨hn, hcol⟩ := hAll.uniformity_and_columns hCH (fun _ hγ _ hK ↦ silverMix_stage
    (Φ := fun N Q ↦ IndexedRows.RowPreserving N.carrier Q) hT hA supplies_silver_indexedRows
    hA (hC M) hγ hK) hG
  have hcov := hAll.not_meagreCovering hCH hG
    (cofinally_silverMix_left hT hTr (supplies_cohen_addsCohen M _ _))
  exact ⟨.of_small_uniformity hn hcov, hcol⟩

/-- Cohen and Silver forcing together with the posets destroying Souslin trees. -/
theorem exists_noTree_automorphismsInduced (power : Bool) :
    ∃ N : CTM.{u},
      (UniverseProfile.withoutTree power true false true true false false false).Holds N.carrier ∧
        ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier ∧
        SplittingColumns.Hitting power N :=
  exists_noTree_of_iterand_with isCatcher_cohen
    (givesValues fun _ ↦ (supplies_treePoset_totallyProper _ _).mono
      fun _ _ ↦ IndexedRows.rowPreserving_of_totallyProper)
    isCatcher_cohen.isPicIn isCatcher_cohen.keepsEscape isCatcher_cohen.addsReal power

/-- Cohen and Silver forcing, preserving a Souslin tree of the ground model. -/
theorem exists_tree_automorphismsInduced (power : Bool) :
    ∃ N : CTM.{u},
      (UniverseProfile.withTree power true false true true false false false).Holds N.carrier ∧
        ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier ∧
        SplittingColumns.Hitting power N :=
  exists_tree_of_iterand_with isCatcher_cohen
    (givesValues fun _ ↦ SplittingColumns.supplies_cohen_rowPreserving _ _)
    isCatcher_cohen.isPicIn isCatcher_cohen.keepsEscape isCatcher_cohen.preservesSouslin power

assert_standard_axioms exists_noTree_automorphismsInduced
assert_standard_axioms exists_tree_automorphismsInduced

end TopologyByExample.Forcing.TrivialInPowerRows
