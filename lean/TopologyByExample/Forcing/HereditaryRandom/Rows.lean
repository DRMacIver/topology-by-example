/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRandom.Principle
public import TopologyByExample.Forcing.BorelGuesses.Steps
public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondInternal
public import TopologyByExample.Forcing.ConvergenceModels.TowerFamilyModels
public import TopologyByExample.Forcing.FiniteSupportAlpha.NullUniformity
public import TopologyByExample.Forcing.MillerModels.RandomModels
public import TopologyByExample.Forcing.SupportSeparation.Random
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.DiamondModels.SouslinStep
import TopologyByExample.Forcing.FiniteSupportAlpha.NullCoveringModels
import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
import TopologyByExample.Forcing.OstaszewskiFull.RandomDiamond
import TopologyByExample.Forcing.SplittingCompacta.RandomOver

/-!
# Simultaneous conclusions over Martin's axiom

Two sizes of random forcing over a model of Martin's axiom give both choices of
the power of `ℵ₁`. The smaller extension has continuum `ℵ₂` and a large tower family.
In the larger one the continuum lies strictly between `ℵ₂` and the power of `ℵ₁`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel TowerFamily CoherentNormality Forcing.SplittingCompacta

/-- Simultaneous consequences of adding at least `ℵ₂` random reals to a model of
Martin's axiom at `ℵ₁`. -/
theorem randomPoset_martin_principles (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (hω : ZFSet.omega ⊆ κ) (hcard : IsCardinalIn M.carrier κ) (h2 : aleph2In M.carrier ⊆ κ)
    (hMA : MartinAxiomAleph1In M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) :
    NullUniformityEqAleph1In (M.extend _ hG).carrier ∧ SplittingDiamondIn (M.extend _ hG).carrier ∧
      SeparationPrincipleIn (M.extend _ hG).carrier ∧
      UnpredictabilityPrincipleIn (M.extend _ hG).carrier ∧
      FreeOrBoundedIn (M.extend _ hG).carrier := by
  have hu : ¬ Forcing.SmallIn M.carrier κ := fun h ↦ not_hasInjectionIn_aleph2In_aleph1In
    (smallIn_of_subset aleph2In_mem hκ h2 h)
  have hc : ¬ IsCountableIn M.carrier κ := fun h ↦ hu (smallIn_of_isCountableIn hκ h)
  have h1 := h2 (aleph1In_mem_aleph2In (M := M.carrier))
  exact ⟨(randomPoset_existsSierpinskiSetIn M hκ hω (hcard.1.isTransitive _ h1)
    (hasInjectionIn_infinite_ord_prod_omega hκ hcard.1 hω) hG).nullUniformityEqAleph1In,
    randomPoset_splittingDiamondIn M hκ hω hcard h1 hG,
    randomPoset_separationPrincipleIn hκ hω hc hG,
    randomPoset_unpredictabilityPrincipleIn hκ hω hc hG,
    randomPoset_freeOrBoundedIn hκ hω hu hMA hG⟩

namespace UniverseProfile

/-- With `2^ℵ₁ = 𝔠 = ℵ₂`, the random extension also has a large tower family. -/
theorem realised_random_martin_freeOrBounded :
    ∃ N : CTM.{u}, (withoutTree false true true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier ∧
      NullCoveringEqContinuumIn N.carrier ∧ ¬ MillerGroupingIn N.carrier ∧
      ¬ MillerApproximationIn N.carrier ∧ ¬ SmallHittingIn N.carrier ∧
      LargeTowerFamilyIn N.carrier ∧ NullUniformityEqAleph1In N.carrier ∧
      SplittingDiamondIn N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier ∧ FreeOrBoundedIn N.carrier := by
  obtain ⟨V, G, hG, hMA, hcV, hc, h⟩ := exists_random_martin.{u}
  have ht := towerNumberEqContinuumIn_of_martin
    (martinAxiomAleph1In_and_continuumEqAleph2In_implies_martinAxiomSigmaCentredIn hMA hcV)
  have hf := (keepsCardinals_of_ccc V _ (randomPoset_hasCCC _ _) hG).largeTowerFamilyIn ht
    (continuumEqAleph2In_implies_not_chIn hcV) hc.2
  have hm := randomPoset_aleph2_noMillerPrinciplesIn V hG hc
  exact ⟨_, h, hc, randomPoset_aleph2_supportedSplittingIn V hG hc,
    LastStep.refl.nullCoveringEqContinuumIn_of_random hc, hm.grouping, hm.approximation,
    hm.hitting, hf, randomPoset_martin_principles V aleph2In_mem (omega_subset_alephNatIn 2)
      isCardinalIn_aleph2In (fun _ h ↦ h) hMA hG⟩

/-- With `ℵ₂ < 𝔠 < 2^ℵ₁`, the random extension also misses Borel guesses. -/
theorem realised_random_martin_power_freeOrBounded :
    ∃ N : CTM.{u}, (withoutTree true true true true false true false false).Holds N.carrier ∧
      ¬ ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier ∧
      NullCoveringEqContinuumIn N.carrier ∧ ¬ MillerGroupingIn N.carrier ∧
      ¬ SmallHittingIn N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      NullUniformityEqAleph1In N.carrier ∧ SplittingDiamondIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier ∧
      FreeOrBoundedIn N.carrier := by
  obtain ⟨V, -, hc, -, -, -, hp, -, -, -, -, -, -, hMA⟩ := exists_ctm_ma_aleph1_profile.{u}
  obtain ⟨κ, hκ, hω, hcard, h2κ, hF, hC, H⟩ :=
    exists_random_large V ((power_iff_of_continuum hc).mpr hp)
  obtain ⟨G, hG, -⟩ := exists_generic V (randomPoset V.carrier κ hκ hω)
    (ForcingPoset.one_mem_P _)
  obtain ⟨hgt, hpG, hMG, hSH⟩ := H G hG
  have h2 := hcard.1.isTransitive _ h2κ
  have h := randomPoset_martinProfile V hκ hcard.1 hω h2 hMA hG
  exact ⟨_, (InvariantValues.of_randomMartin h).holds_withoutTree
    (fun hCH ↦ chIn_implies_not_continuumGtAleph2In hCH hgt) (iff_of_true rfl hpG)
    h.souslin h.qSet, continuumGtAleph2In_implies_not_continuumEqAleph2In hgt,
    randomPoset_cardinal_supportedSplittingIn V hκ hcard h2 hω hF hC hG,
    randomPoset_cardinal_nullCoveringEqContinuumIn V hκ hω hcard
      (hcard.1.isTransitive _ (h2 aleph1In_mem_aleph2In) omega_mem_aleph1In) hF hC hG,
    hMG, hSH, borelGuessesMissedIn_of_not_powerAleph1EqContinuumIn hpG,
    randomPoset_martin_principles V hκ hω hcard h2 hMA hG⟩

assert_standard_axioms realised_random_martin_freeOrBounded
assert_standard_axioms realised_random_martin_power_freeOrBounded

end UniverseProfile

end TopologyByExample.Forcing
