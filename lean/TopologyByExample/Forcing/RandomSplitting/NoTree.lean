/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSplitting.LaverRows
public import TopologyByExample.Forcing.RandomTrees.Principle
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.DiamondModels.SouslinStep
import TopologyByExample.Forcing.FiniteSupportAlpha.NullCoveringModels
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.OstaszewskiFull.RandomDiamond
import TopologyByExample.Forcing.RandomExtension.Splitting
import TopologyByExample.Forcing.RandomTrees.NoTree

/-!
# Random reals over models which avoid hit relations, without Souslin trees

Let `W` be a model of `𝔟 > ℵ₁` and `𝔠 = ℵ₂ < 2^ℵ₁` which avoids sparse hit relations and satisfies
the principle for directed ideals on `ω₁`. Adding `ℵ₂` random reals gives a model of Borel's
conjecture without Souslin trees, with `𝔠` splitting reals with countable supports. We do not
construct such a model `W` here.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile SplittingCompacta LaverHits RandomTrees

/-- **Splitting reals with supports and Borel's conjecture without Souslin trees.** Suppose that a
model avoids sparse hit relations and satisfies `𝔟 > ℵ₁`, `𝔠 = ℵ₂ < 2^ℵ₁` and the principle for
directed ideals. Then there is a model without Souslin trees in which `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`,
Borel's conjecture holds and there are `𝔠` splitting reals with countable supports. The parameter
says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_random_noTree_supportedSplitting_of_hitAvoidance (W : CTM.{u})
    (hA : HitAvoidanceIn W.carrier) (hI : IdealPrincipleIn W.carrier)
    (hc : ContinuumEqAleph2In W.carrier) (hb : ¬ BoundingNumberEqAleph1In W.carrier)
    (hp : ¬ PowerAleph1EqContinuumIn W.carrier) (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier ∧
      SplittingDiamondIn N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NoMillerPrinciplesIn N.carrier ∧ BorelGuessesMissedIn N.carrier := by
  obtain ⟨G, hG, -⟩ := exists_generic W (randomAleph2 W) (randomAleph2 W).one_mem_P
  have hcN := randomAleph2_continuum W hG hc.2
  have hs := existsSierpinskiSetIn_implies_splittingNumberEqAleph1In
    (randomPoset_existsSierpinskiSetIn W aleph2In_mem (omega_subset_alephNatIn 2)
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)
      (hasInjectionIn_infinite_ord_prod_omega aleph2In_mem isOrdinal_aleph2In
        (omega_subset_alephNatIn 2)) hG)
  have hpow : ¬ PowerAleph1EqContinuumIn (W.extend _ hG).carrier := fun h ↦
    hp (hc.power_iff.mp ((randomAleph2_power_iff W hG hc.2).mp h))
  have hW : (withoutTree true true true true false true true false).Holds
      (W.extend _ hG).carrier :=
    (randomAleph2_values_of_hitAvoidance W hA hb hG hs).holds_withoutTree
      (continuumEqAleph2In_implies_not_chIn hcN) (iff_of_true rfl hpow)
      (randomPoset_not_existsBinarySouslinTreeIn_of_idealPrincipleIn W _ _ hI hG)
      (fun h ↦ hpow h.powerAleph1EqContinuumIn)
  obtain ⟨N, hN, hNN, h, hcN', hB⟩ := exists_borelGuessesMissedIn_of_power power _ rfl hW hcN
  exact ⟨N, h, hcN', hNN.supportedSplittingIn (randomPoset_aleph2_supportedSplittingIn W hG hcN),
    hN.splittingDiamondIn (randomAleph2_splittingDiamondIn W hG),
    hN.nullCoveringEqContinuumIn_of_random hcN, hN.noMillerPrinciplesIn hcN
      (randomPoset_aleph2_noMillerPrinciplesIn W hG hcN), hB⟩

assert_standard_axioms exists_random_noTree_supportedSplitting_of_hitAvoidance

end TopologyByExample.Forcing
