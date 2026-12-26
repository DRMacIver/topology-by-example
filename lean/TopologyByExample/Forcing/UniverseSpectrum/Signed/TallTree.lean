/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.TallSigma
import TopologyByExample.Forcing.SouslinExtension.Profile
import TopologyByExample.Forcing.FSRandom.Bounding
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.QSet

/-!
# Forcing with one of two trees after the σ-centred iteration

Diamond supplies a tree coding a suitable pair. Preservation lets us read
the pair in each extension at the first step. Force with one of them to
remove the uncountable Q-sets while retaining a Souslin tree. This is the
second construction in `Tall.Models`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel Tall CoherentNormality
  _root_.TopologyByExample.Forcing.SplittingColumns

theorem builds_pair_stage :
    CTM.Builds Ground.{u} fun N ↦ ColumnsStage N ∧ SouslinPairIn N.carrier := by
  refine CTM.Builds.single fun M hg ↦ ?_
  obtain ⟨W, hW, hWT, hcode⟩ := diamondIn_exists_souslinPair_code hg.2
  obtain ⟨P, hP⟩ := sigma_step M hg.powers
  refine ⟨P, fun G hG ↦ ?_⟩
  obtain ⟨h, hMK, h1, htree, -, hs⟩ := hP G hG
  exact ⟨h, hs, hcode _ hMK h1 (htree W hW hWT)⟩

theorem builds_tree_columns :
    CTM.Builds Ground.{u} fun N ↦
      (UniverseProfile.withTree false false true true true true false false).Holds N.carrier ∧
      ¬ ContinuumEqAleph2In N.carrier ∧ PowerAleph2LeContinuumIn N.carrier ∧
      SplittingNumberLeAleph2In N.carrier ∧ SplittingColumnsIn N.carrier ∧
      ReapingNumberEqContinuumIn N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  refine builds_pair_stage.step fun K hk ↦ ?_
  obtain ⟨hs, S, T, hS, hT, hSS, hTT, hccc⟩ := hk
  refine ⟨b3SouslinTreePoset S hS hSS, fun G hG ↦ ?_⟩
  let N := K.extend _ hG
  have hN := RemovesQSets.of_pair K hS hSS hG hT hTT hccc
  obtain ⟨hs', hb, hcov, hw, he, hu, hs2, hv, hc, hp, hr⟩ :=
    tree_values K hS hSS hG hs.tower hs.splits hs.continuum hs.power hs.small hs.tests
  have h0 := mt hN.ch.mp (mt chIn_implies_towerNumberEqAleph1In hs.tower)
  have hpow := hN.power.mpr
    (existsQSetIn_of_not_towerNumberEqAleph1In hs.tower).powerAleph1EqContinuumIn
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hcov
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have hcell : (UniverseProfile.withTree false false true true true true false false).Cell
      N.carrier := by
    constructor <;> simp [UniverseProfile.withTree, N, *]
  have ht : TowerNumberEqAleph1In N.carrier := by
    by_contra h
    exact hN.noQSet (existsQSetIn_of_not_towerNumberEqAleph1In h)
  exact ⟨hs.strict hG hN.noQSet, hcell.holds hN.souslin hN.noQSet ht rfl rfl rfl rfl,
    fun h ↦ hr.large h.2, hp, hs2, hv, hr.reaping hc, hw, he, hu⟩

/-- The model with splitting columns, a Souslin tree and `𝔱 = ℵ₁ < 𝔰 = ℵ₂`. -/
theorem _root_.TopologyByExample.Forcing.Tall.exists_tree_columns :
    ∃ N : CTM.{u}, (UniverseProfile.withTree false false true true true true false false).Holds
      N.carrier ∧
      ¬ ContinuumEqAleph2In N.carrier ∧ PowerAleph2LeContinuumIn N.carrier ∧
      SplittingNumberLeAleph2In N.carrier ∧ SplittingColumnsIn N.carrier ∧
      ReapingNumberEqContinuumIn N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier :=
  (byRecipe builds_tree_columns).exists_model

end TopologyByExample.Forcing.Signed
