/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IdealChains.Iteration
public import TopologyByExample.Forcing.OmegaOneRandom.Common
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.BorelGuesses.Steps
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.DiamondModels.SouslinStep
import TopologyByExample.Forcing.OstaszewskiFull.RandomDiamond
import TopologyByExample.Forcing.PowerCollapse.GCH
import TopologyByExample.Forcing.Preservation.NiceNames
import TopologyByExample.Forcing.RankedSplitting.LastStep
import TopologyByExample.Forcing.RankedSplitting.Random
import TopologyByExample.Forcing.Unpredictable.LastStep

/-!
# GCH, no Souslin tree, and ranked splitting

Over the model of CH with the principle for directed ideals add ℵ₁ random reals.
The order has size at most ℵ₁ and satisfies the countable chain condition, so CH
persists. The principle for ideals rules out Souslin trees in the extension.
The random reals also supply ranked splitting, the splitting diamond,
separation and unpredictability. Restoring GCH adds no sequences of
length `ω₁`, so all these principles persist.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees.IdealChains

open TransitiveModel PPointLimit TreePoset



open UniverseProfile SplittingCompacta CoherentNormality

/-- Adding ℵ₁ random reals preserves CH. -/
theorem randomAleph1_chIn (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomAleph1 M) G) :
    CHIn (M.extend _ hG).carrier := by
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hf := hasInjectionIn_funsIn_omega_aleph1_of_ch hCH
  have he := funsIn_mem hW h1
  have ht := powersetIn_mem hB
  have hi := hasInjectionIn_trans ht (powersetIn_mem hW) h1
    (hasInjectionIn_powersetIn_of_hasInjectionIn hB hW isCountableIn_rndBinSeqs) hCH
  have hs : (randomAleph1 M).P ⊆ ZFSet.prod (funsIn M.carrier ZFSet.omega (aleph1In M.carrier))
      (powersetIn M.carrier rndBinSeqs) := by
    change rndPosetP M.carrier (aleph1In M.carrier) ⊆ _
    unfold rndPosetP
    exact ZFSet.sep_subset
  have hsize := hasInjectionIn_trans (randomAleph1 M).P_mem (prod_mem he ht) h1
    (hasInjectionIn_of_subset (randomAleph1 M).P_mem hs)
    (hasInjectionIn_trans (prod_mem he ht) (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map he ht h1 h1 hf hi)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In))
  have hc := randomPoset_hasCCC h1 omega_subset_aleph1In
  change HasInjectionIn _ (powersetIn _ ZFSet.omega) (aleph1In _)
  rw [ccc_aleph1In_eq M _ hc hG]
  exact ch_ccc_powerset_omega_bound M _ hc h1 omega_subset_aleph1In hf hsize hG

/-- GCH without Souslin trees, with ranked splitting and the simultaneous
principles obtained from the random reals. -/
theorem exists_gch_ranked :
    ∃ N : CTM.{u}, GCHIn N.carrier ∧ (continuumHypothesis true).Holds N.carrier ∧
      RankedSplittingIn N.carrier ∧ SplittingDiamondIn N.carrier ∧
      BorelGuessesMissedIn N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨W, hg, hW, hi⟩ := exists_model_eventual.{u}
  obtain ⟨G, hG, -⟩ := exists_generic W (randomAleph1 W) (randomAleph1 W).one_mem_P
  have hCH := randomAleph1_chIn W hW hG
  have h1 : aleph1In W.carrier ∈ W.carrier := aleph1In_mem
  have hs := randomPoset_not_existsBinarySouslinTreeIn_of_idealPrincipleIn W h1
    omega_subset_aleph1In hi hG
  obtain ⟨N, hN, ht⟩ := (hg.extend hG).exists_gch hCH
  have hch := gchIn_implies_chIn hN
  exact ⟨N, hN, holds_continuumHypothesis hch true
      (iff_of_true rfl (mt ht.existsBinarySouslinTreeIn_iff.mp hs)),
    ht.rankedSplittingIn (randomAleph1_rankedSplittingIn W hG),
    ht.splittingDiamondIn (randomAleph1_splittingDiamondIn W hG),
    borelGuessesMissedIn_of_not_powerAleph1EqContinuumIn (chIn_implies_not_powerAleph1EqContinuumIn
      hch), ht.separationPrincipleIn (randomPoset_separationPrincipleIn h1 omega_subset_aleph1In
        not_isCountableIn_aleph1In hG),
    ht.unpredictabilityPrincipleIn (randomPoset_unpredictabilityPrincipleIn h1
      omega_subset_aleph1In not_isCountableIn_aleph1In hG)⟩

/-- The CH profile without Souslin trees, with ranked splitting and the simultaneous
principles obtained from the random reals. -/
theorem exists_ch_ranked :
    ∃ N : CTM.{u}, (continuumHypothesis true).Holds N.carrier ∧
      RankedSplittingIn N.carrier ∧ SplittingDiamondIn N.carrier ∧
      BorelGuessesMissedIn N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier :=
  exists_gch_ranked.imp fun _ h ↦ h.2

end TopologyByExample.Forcing.RandomTrees.IdealChains

assert_standard_axioms TopologyByExample.Forcing.RandomTrees.IdealChains.exists_model
assert_standard_axioms TopologyByExample.Forcing.RandomTrees.IdealChains.exists_gch_ranked
assert_standard_axioms TopologyByExample.Forcing.RandomTrees.IdealChains.exists_ch_ranked
