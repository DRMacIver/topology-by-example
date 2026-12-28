/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSplitting.NoTree
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.RandomTrees.LaverNoTree

/-!
# Splitting reals with supports and Borel's conjecture without Souslin trees

Add `ℵ₂` random reals to a model obtained by alternating Laver forcing with the forcing which adds
uncountable sets for all directed ideals on `ω₁`. The extension has no Souslin tree, satisfies
Borel's conjecture and `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, and has `𝔠` splitting reals with countable supports.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel SplittingCompacta

/-- **Splitting reals with supports and Borel's conjecture without Souslin trees.** There is a model
without Souslin trees in which `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, `𝔠 = ℵ₂ = cov(𝒩)`, Borel's conjecture holds,
there are `𝔠` splitting reals with countable supports, the splitting diamond holds, the Miller
principles fail and Borel guesses are missed. The parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_random_laver_noTree_supportedSplitting (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier ∧
      SplittingDiamondIn N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NoMillerPrinciplesIn N.carrier ∧ BorelGuessesMissedIn N.carrier :=
  let ⟨W, hA, hI, hc, hb, hp⟩ := RandomTrees.exists_hitAvoidance_idealPrinciple.{u}
  exists_random_noTree_supportedSplitting_of_hitAvoidance W hA hI hc hb hp power

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's conjecture, without Souslin trees, with `2^ℵ₁ = 𝔠 = ℵ₂` and
`𝔠` splitting reals with countable supports. -/
theorem realised_random_laver_noTree_splitting :
    ∃ N : CTM.{u}, (withoutTree false true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier :=
  let ⟨N, h, hc, hs, _⟩ := exists_random_laver_noTree_supportedSplitting false
  ⟨N, h, hc, hs⟩

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's conjecture, without Souslin trees, with `2^ℵ₁ > 𝔠 = ℵ₂` and
`𝔠` splitting reals with countable supports. -/
theorem realised_random_laver_power_noTree_splitting :
    ∃ N : CTM.{u}, (withoutTree true true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier :=
  let ⟨N, h, hc, hs, _⟩ := exists_random_laver_noTree_supportedSplitting true
  ⟨N, h, hc, hs⟩

assert_standard_axioms exists_random_laver_noTree_supportedSplitting
assert_standard_axioms realised_random_laver_noTree_splitting
assert_standard_axioms realised_random_laver_power_noTree_splitting

end TopologyByExample.Forcing.UniverseProfile
