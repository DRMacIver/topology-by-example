/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BorelGuesses.Steps
public import TopologyByExample.Forcing.RandomBorel.HitIteration
public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondInternal
public import TopologyByExample.Forcing.FiniteSupportAlpha.NullUniformity
public import TopologyByExample.Forcing.MillerModels.RandomModels
public import TopologyByExample.Forcing.JointProfiles.NoPartition
public import TopologyByExample.Forcing.SplittingCompacta.RandomModels
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.DiamondModels.SouslinStep
import TopologyByExample.Forcing.FiniteSupportAlpha.NullCoveringModels
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.OstaszewskiFull.RandomDiamond
import TopologyByExample.Forcing.PartitionForcing.Cardinals
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.RandomBorel.RandomBorel

/-!
# Random reals over the Laver model

Add `ℵ₂` random reals to a model of `𝔟 > ℵ₁` which avoids sparse hit relations, such as the Laver
model. The extension satisfies Borel's conjecture, and there are `𝔠` splitting reals with countable
supports. The Laver iteration and the random reals keep a Souslin tree. If the ground model of the
iteration satisfies `2^ℵ₁ > ℵ₂` then the last model satisfies `2^ℵ₁ > 𝔠`, and a collapse of the
power set of `ω₁` to `ω₂` adds no functions on `ω₁` and gives the same with `2^ℵ₁ = 𝔠`.

`randomAleph2_values_of_hitAvoidance` gives the cardinal invariants after adding random reals to any
model of the two assumptions, whether there is a Souslin tree or not.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration PartitionForcing UniverseProfile SplittingCompacta LaverHits
  RandomTable

/-- The Laver model over a model of the diamond principle and `2^ℵ₁ > ℵ₂` has a Souslin tree, avoids
sparse hit relations, and satisfies `𝔟 > ℵ₁` and `𝔠 = ℵ₂ < 2^ℵ₁`. -/
theorem exists_laver_hitAvoidance :
    ∃ W : CTM.{u}, HitAvoidanceIn W.carrier ∧ ExistsBinarySouslinTreeIn W.carrier ∧
      ContinuumEqAleph2In W.carrier ∧ ¬ BoundingNumberEqAleph1In W.carrier ∧
      ¬ PowerAleph1EqContinuumIn W.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  obtain ⟨T, hTM, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  obtain ⟨G, hG, -⟩ := exists_generic M (laverIterPoset M) (laverIterPoset M).one_mem_P
  have hle := csIter_continuum_le _ hCH (laverIterSpec_allProper M) (laverIterSpec_isoFixed M) hG
  exact ⟨M.extend _ hG, hitAvoidanceIn_laver hCH hG,
    ⟨T, subset_genericExtension _ hG.one_mem hTM,
      laverIter_preserves_binarySouslinTree M hTM hTS hG⟩,
    ⟨laverIter_aleph2_injects_powerset_omega M hCH hG, hle⟩,
    not_boundingNumberEqAleph1In_laver M hCH hG,
    not_powerAleph1EqContinuumIn_of_extension M _ hG (csIter_alephNatIn_eq _ hCH
      (laverIterSpec_allProper M) (laverIterSpec_isoFixed M) hG) hle (hM.large rfl)⟩

/-- **Random reals over models which avoid hit relations.** Let `W` avoid sparse hit relations, and
satisfy `𝔟 > ℵ₁` and `𝔠 = ℵ₂`. Adding `ℵ₂` random reals gives a model of Borel's conjecture with
`𝔰 = cov(ℳ) = ℵ₁ < 𝔟`. -/
theorem randomAleph2_values_of_hitAvoidance (W : CTM.{u}) (hA : HitAvoidanceIn W.carrier)
    (hb : ¬ BoundingNumberEqAleph1In W.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomAleph2 W) G) (hs : SplittingNumberEqAleph1In (W.extend _ hG).carrier) :
    InvariantValues (W.extend _ hG).carrier true true true false true true false := by
  exact .of_laver hs (mt (randomPoset_boundingNumberEqAleph1In_iff W _ _ hG).mp hb)
    (borelIn_randomPoset hA hb hG)

namespace UniverseProfile

/-- **Splitting reals with supports and Borel's conjecture.** There is a model with a Souslin tree,
`𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and `𝔠 = ℵ₂ = cov(𝒩)`, in which Borel's conjecture holds, there are `𝔠`
splitting reals with countable supports, the splitting diamond holds, the Miller principles fail
and Borel guesses are missed. The parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_random_laver_supportedSplitting (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier ∧
      SplittingDiamondIn N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NoMillerPrinciplesIn N.carrier ∧ BorelGuessesMissedIn N.carrier := by
  obtain ⟨W, hA, hS, hc, hb, hp⟩ := exists_laver_hitAvoidance.{u}
  obtain ⟨G, hG, -⟩ := exists_generic W (randomAleph2 W) (randomAleph2 W).one_mem_P
  have hR := randomAleph2_profile W hG hc.2 hS
  have hpow : ¬ PowerAleph1EqContinuumIn (W.extend _ hG).carrier := fun h ↦
    hp (hc.power_iff.mp ((randomAleph2_power_iff W hG hc.2).mp h))
  have hW : (withTree true true true true false true true false).Holds
      (W.extend _ hG).carrier :=
    holds_of_power ((randomAleph2_values_of_hitAvoidance W hA hb hG hR.splitting).cell_withTree
      true hR.continuum (iff_of_true rfl hpow)) hR.souslin
  obtain ⟨N, hN, hNN, h, hcN, hB⟩ :=
    exists_borelGuessesMissedIn_of_power power _ rfl hW hR.continuum
  exact ⟨N, h, hcN, hNN.supportedSplittingIn (randomPoset_aleph2_supportedSplittingIn W hG
      hR.continuum), hN.splittingDiamondIn (randomAleph2_splittingDiamondIn W hG),
    hN.nullCoveringEqContinuumIn_of_random hR.continuum, hN.noMillerPrinciplesIn hR.continuum
      (randomPoset_aleph2_noMillerPrinciplesIn W hG hR.continuum), hB⟩

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's conjecture, with a Souslin tree, `2^ℵ₁ = 𝔠 = ℵ₂ = cov(𝒩)` and
`𝔠` splitting reals with countable supports. -/
theorem realised_random_laver_supportedSplitting :
    ∃ N : CTM.{u}, (withTree false true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier ∧
      SplittingDiamondIn N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NoMillerPrinciplesIn N.carrier ∧ BorelGuessesMissedIn N.carrier :=
  exists_random_laver_supportedSplitting false

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's conjecture, with a Souslin tree, `2^ℵ₁ > 𝔠 = ℵ₂ = cov(𝒩)` and
`𝔠` splitting reals with countable supports. -/
theorem realised_random_laver_power_supportedSplitting :
    ∃ N : CTM.{u}, (withTree true true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier ∧
      SplittingDiamondIn N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NoMillerPrinciplesIn N.carrier ∧ BorelGuessesMissedIn N.carrier :=
  exists_random_laver_supportedSplitting true

end UniverseProfile

assert_standard_axioms randomAleph2_values_of_hitAvoidance
assert_standard_axioms UniverseProfile.realised_random_laver_supportedSplitting
assert_standard_axioms UniverseProfile.realised_random_laver_power_supportedSplitting

end TopologyByExample.Forcing
