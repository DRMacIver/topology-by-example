/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BorelGuesses.Steps
public import TopologyByExample.Forcing.DenseChains.Souslin
public import TopologyByExample.Forcing.HereditaryRows.Principle
public import TopologyByExample.Forcing.JointProfiles.FiniteSupport
public import TopologyByExample.Forcing.SequentialModels.FarRelationIn
public import TopologyByExample.Forcing.TreeNormality.Extension
import TopologyByExample.Forcing.CoherentNormality.Colouring
import TopologyByExample.Forcing.HereditaryRows.Martin
import TopologyByExample.Forcing.MillerModels.Grouping
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.SequentialModels.FreeModel

/-!
# Large cardinal characteristics, no Souslin tree, and free sequences

There is a model in which `𝔠 = 2^ℵ₁ = ℵ₂`, the numbers `𝔰`, `𝔟`, `𝔡`, `cov(ℳ)` and `non(ℳ)` are
greater than `ℵ₁`, there are no Souslin tree and no uncountable `Q`-set, and every splitting
relation of being far between sets of natural numbers has a free sequence of length `ω₁`. Under
these statements completely normal compact Hausdorff spaces are sequentially compact. Miller
grouping, the colouring principle, the separation and unpredictability principles and the
principle of free or bounded sets hold in the same model. The branch extension also misses
Borel guesses, keeps a large tower family and admits chains meeting dense families.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel CoherentNormality

/-- **All invariants large, no Souslin tree and no uncountable `Q`-set, with free sequences.** Force
with a coherent Souslin tree `S` over a model of Martin's axiom for the posets whose product with
`S` is ccc, in which the free sequences have been added by a countable-support iteration. -/
theorem exists_all_large_noTree_free :
    ∃ N : CTM.{u}, (withoutTree false false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
      MillerGroupingIn N.carrier ∧ ColouringPrincipleIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier ∧
      FreeOrBoundedIn N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      TowerFamily.LargeTowerFamilyIn N.carrier ∧ DenseChain.PrincipleIn N.carrier := by
  obtain ⟨V, S, hS, hT, hco, hMA, hCH, hc, hp, hfree⟩ :=
    NamedOrder.exists_ctm_martinAxiomFor_free.{u}
  have hMAs : MartinAxiomAleph1SigmaCentredIn V.carrier := fun Q hQ ↦
    hMA Q (prod_hasCCC_of_sigmaCentred Q _ hQ (souslinTreePoset_hasCCC S hS hT))
  have hSC := ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMAs hc
  have htc := TowerFamily.towerNumberEqContinuumIn_of_martin hSC
  have ht : ¬ TowerNumberEqAleph1In V.carrier := fun h ↦
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hCH h htc
  obtain ⟨G, hG, -⟩ := exists_generic V (souslinTreePoset S hS hT) (ForcingPoset.one_mem_P _)
  obtain ⟨hL, h⟩ := holds_withoutTree_souslinTree (s := false) hS hT hc hp
    (iff_of_false Bool.false_ne_true
      (mt splittingNumberEqAleph1In_implies_towerNumberEqAleph1In ht))
    (ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMAs)
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hSC hCH) hG
    (CoherentTree.not_existsBinarySouslinTreeIn V hS hT hco hMA hG)
  have hVN : TreeExtension V (V.extend _ hG) := .mk hS hT hG
  exact ⟨_, h, hL.continuumEqAleph2In hc, hfree G hG,
    hVN.treeStep.millerGroupingIn_iff.mpr (millerGroupingIn_of_not_towerNumberEqAleph1In ht),
    colouringPrincipleIn_extend hco hMA hG, hVN.separationPrincipleIn,
    hVN.unpredictabilityPrincipleIn, CoherentTree.freeOrBoundedIn_extend V hS hT hco hMA hG,
    hVN.borelGuessesMissedIn, DenseChain.of_treeExtension hVN htc hc⟩

end TopologyByExample.Forcing.UniverseProfile
