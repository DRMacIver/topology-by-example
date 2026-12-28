/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OmegaOneRandom.Common
public import TopologyByExample.Forcing.OmegaOneRandom.Meagre
import TopologyByExample.Forcing.RandomSplitting.Partition
import TopologyByExample.Forcing.RandomTrees.GroundModels

/-!
# Models with `𝔡 = ℵ₁`, without Souslin trees, in which the splitting diamond holds

We add random reals to two models of the principle for directed ideals in which
`𝔡 = non(ℳ) = ℵ₁` and `𝔠 = ℵ₂ < 2^ℵ₁`. In the first model, obtained with Sacks forcing, Cantor space
is a union of `ℵ₁` disjoint nonempty closed sets, and in the second one, obtained with the forcing
with promises, it is not. Both statements survive any number of random reals.

* After adding `ℵ₁` random reals still `non(ℳ) = ℵ₁`, and the splitting diamond holds.
* After adding `ℵ₂` random reals `non(ℳ) > ℵ₁`, and there are also `𝔠` splitting reals with
  countable supports.

There are no Souslin trees in the extensions, and a last step gives both values of `2^ℵ₁ > 𝔠`. So we
obtain four pairs of models with their full profiles.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel SplittingCompacta RandomTrees

/-- **The splitting diamond with a partition and without Souslin trees.** There is a model of
`𝔡 = non(ℳ) = ℵ₁` and `𝔠 = ℵ₂` without Souslin trees in which Cantor space is a union of `ℵ₁`
disjoint nonempty closed sets, the splitting diamond holds and Borel guesses are missed. The
parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_random_sacks_noTree_splittingDiamond (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingDiamondIn N.carrier ∧
      BorelGuessesMissedIn N.carrier := by
  obtain ⟨W, hW, hv, hP⟩ := exists_sacks_idealGround.{u}
  exact exists_randomAleph1_noTree W hW.principle hW.continuum hW.power (fun G hG ↦
    OmegaOneRandom.invariantValues_of_dominating W _ _ hG
      (OmegaOneRandom.hasInjectionIn_aleph1_self W) (by simpa using hv.dominating)
      (by simpa using hv.uniformity)
      (iff_of_true rfl (hP _ _ _ G hG))) power

/-- **The splitting diamond without partitions and without Souslin trees.** There is a model of
`𝔡 = non(ℳ) = ℵ₁` and `𝔠 = ℵ₂` without Souslin trees in which Cantor space is not a union of `ℵ₁`
disjoint nonempty closed sets, the splitting diamond holds and Borel guesses are missed. The
parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_random_noPartition_noTree_splittingDiamond (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingDiamondIn N.carrier ∧
      BorelGuessesMissedIn N.carrier := by
  obtain ⟨W, hW, hv, hA⟩ := exists_promise_idealGround.{u}
  exact exists_randomAleph1_noTree W hW.principle hW.continuum hW.power (fun G hG ↦
    OmegaOneRandom.invariantValues_of_dominating W _ _ hG
      (OmegaOneRandom.hasInjectionIn_aleph1_self W) (by simpa using hv.dominating)
      (by simpa using hv.uniformity)
      (iff_of_false Bool.false_ne_true
        (randomPoset_not_closedPartitionIn_of_avoiding W _ _ hA hG))) power

/-- **Splitting reals with supports and a partition, without Souslin trees.** There is a model of
`𝔡 = ℵ₁ < non(ℳ)` and `𝔠 = ℵ₂ = cov(𝒩)` without Souslin trees in which Cantor space is a union of
`ℵ₁` disjoint nonempty closed sets, there are `𝔠` splitting reals with countable supports, the
splitting diamond holds, the Miller principles fail and Borel guesses are missed. The parameter says
whether `2^ℵ₁ > 𝔠`. -/
theorem exists_random_partition_noTree_supportedSplitting (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier ∧
      SplittingDiamondIn N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NoMillerPrinciplesIn N.carrier ∧ BorelGuessesMissedIn N.carrier := by
  obtain ⟨W, hW, hv, hP⟩ := exists_sacks_idealGround.{u}
  exact exists_randomAleph2_noTree W hW.principle hW.continuum hW.power (fun G hG ↦
    randomAleph2_values_of_dominating W (by simpa using hv.dominating) hG
      (iff_of_true rfl (hP _ _ _ G hG))) power

/-- **Splitting reals with supports, without partitions and without Souslin trees.** There is a
model of `𝔡 = ℵ₁ < non(ℳ)` and `𝔠 = ℵ₂ = cov(𝒩)` without Souslin trees in which Cantor space is not
a union of `ℵ₁` disjoint nonempty closed sets, there are `𝔠` splitting reals with countable
supports, the splitting diamond holds, the Miller principles fail and Borel guesses are missed. The
parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_random_noPartition_noTree_supportedSplitting (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier ∧
      SplittingDiamondIn N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NoMillerPrinciplesIn N.carrier ∧ BorelGuessesMissedIn N.carrier := by
  obtain ⟨W, hW, hv, hA⟩ := exists_promise_idealGround.{u}
  exact exists_randomAleph2_noTree W hW.principle hW.continuum hW.power (fun G hG ↦
    randomAleph2_values_of_dominating W (by simpa using hv.dominating) hG
      (iff_of_false Bool.false_ne_true
        (randomPoset_not_closedPartitionIn_of_avoiding W _ _ hA hG))) power

assert_standard_axioms exists_random_sacks_noTree_splittingDiamond
assert_standard_axioms exists_random_noPartition_noTree_splittingDiamond
assert_standard_axioms exists_random_partition_noTree_supportedSplitting
assert_standard_axioms exists_random_noPartition_noTree_supportedSplitting

end TopologyByExample.Forcing.UniverseProfile
