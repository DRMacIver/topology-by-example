/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OmegaOneRandom.Common
public import TopologyByExample.Forcing.OmegaOneRandom.Meagre
public import TopologyByExample.Forcing.RandomTrees.GroundModels

import TopologyByExample.Forcing.OmegaOneRandom.Separation

/-!
# Random reals over the Miller model, without Souslin trees

Let Miller forcing alternate with the poset which adds uncountable sets inside all good ideals, and
add `ℵ₁` random reals to the last model. Then there are no Souslin trees, the splitting diamond
holds, Borel guesses are missed, and `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡 = 𝔠 = ℵ₂`. We have
`2^ℵ₁ > 𝔠` in this model, and a last step gives a model with the same values and `2^ℵ₁ = 𝔠`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel RandomTrees

namespace UniverseProfile

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡 = 𝔠 = ℵ₂`, without Souslin trees, with the splitting diamond,
where Borel guesses are missed. The parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_random_miller_noTree_splittingDiamond (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingDiamondIn N.carrier ∧
      BorelGuessesMissedIn N.carrier := by
  obtain ⟨N, h, hc, hd, hb, _⟩ := exists_randomAleph1_miller_principles.{u} power
  exact ⟨N, h, hc, hd, hb⟩

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡 = 𝔠 = ℵ₂ = 2^ℵ₁`, without Souslin trees, with the splitting
diamond. -/
theorem realised_random_miller_noTree_splittingDiamond :
    ∃ N : CTM.{u}, (withoutTree false true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingDiamondIn N.carrier ∧
      BorelGuessesMissedIn N.carrier :=
  exists_random_miller_noTree_splittingDiamond false

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡 = 𝔠 = ℵ₂ < 2^ℵ₁`, without Souslin trees, with the splitting
diamond. -/
theorem realised_random_miller_power_noTree_splittingDiamond :
    ∃ N : CTM.{u}, (withoutTree true true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingDiamondIn N.carrier ∧
      BorelGuessesMissedIn N.carrier :=
  exists_random_miller_noTree_splittingDiamond true

assert_standard_axioms exists_random_miller_noTree_splittingDiamond

end UniverseProfile

end TopologyByExample.Forcing
