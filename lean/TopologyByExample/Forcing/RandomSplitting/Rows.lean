/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSplitting.Partition
public import TopologyByExample.Forcing.BorelGuesses.Steps
public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondInternal
public import TopologyByExample.Forcing.JointProfiles.NoPartition
public import TopologyByExample.Forcing.FiniteSupportAlpha.NullUniformity
public import TopologyByExample.Forcing.MillerModels.RandomModels
public import TopologyByExample.Forcing.SplittingCompacta.RandomModels
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.DiamondModels.SouslinStep
import TopologyByExample.Forcing.FiniteSupportAlpha.NullCoveringModels
import TopologyByExample.Forcing.OstaszewskiFull.RandomDiamond
import TopologyByExample.Forcing.PartitionForcing.Cardinals
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.PartitionForcing.SouslinLimit
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Random reals over the iteration of the forcing with promises

Add `ℵ₂` random reals to the extension by the countable support iteration of length `ω₂` of the
forcing with promises, over a model of the diamond principle and `2^ℵ₁ > ℵ₂`. The iteration keeps
a Souslin tree and `𝔡 = ℵ₁`, and random reals keep both. In the last model `𝔠 = ℵ₂ < 2^ℵ₁`, no set
of `ℵ₁` reals is nonmeagre, and there are `𝔠` splitting reals with countable supports. By the
theorem on random reals over models in which point-countable families of closed sets omit points,
Cantor space is not a union of `ℵ₁` disjoint nonempty closed sets. A collapse of the power set of
`ω₁` to `ω₂` adds no functions on `ω₁` and gives the same with `2^ℵ₁ = 𝔠`.

The construction of the iteration repeats the one in the file on iterations with a Souslin tree and
their profiles.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration PartitionForcing PartitionForcing.Different PartitionPromise
  UniverseProfile SplittingCompacta

/-- **The iteration of the forcing with promises** gives a model of `𝔠 = ℵ₂ < 2^ℵ₁` and `𝔡 = ℵ₁`
with a Souslin tree in which point-countable families of closed sets omit points. -/
theorem exists_avoiding_tree :
    ∃ W : CTM.{u}, Avoiding W.carrier ∧ ExistsBinarySouslinTreeIn W.carrier ∧
      ContinuumEqAleph2In W.carrier ∧ DominatingNumberEqAleph1In W.carrier ∧
      ¬ PowerAleph1EqContinuumIn W.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  have hκ := aleph2In_mem (M := M.carrier)
  have ho := isOrdinal_aleph2In (M := M.carrier)
  have hAll : AllPic (promiseSpec M hκ ho) := (supplies_promise_isPicIn M hκ ho).stage
  have hFD := (supplies_promise_finitelyDecisive M hκ ho).stage
  obtain ⟨T, hTM, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (promiseSpec M hκ ho)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hsub := subset_genericExtension _ hG.one_mem
  have h1 := ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG
  have hsl := slalom_iteration hFD _ (ZFSet.mem_insert _ _) G hG
  exact ⟨M.extend _ hG, (promiseStages_promiseSpec hκ ho).avoiding hCH hAll hG,
    ⟨T, hsub hTM, souslin_iteration hFD hTM hTS _ (ZFSet.mem_insert _ _) G hG⟩,
    hAll.continuumEqAleph2In hCH hG fun α hα ↦ ⟨α, hα, fun _ h ↦ h, fun hβ K hK ↦
      (supplies_promise_addsReal M hκ ho).stage α hβ K hK⟩,
    hsl.dominatingNumberEqAleph1In hsub hCH h1,
    hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl)⟩

namespace UniverseProfile

/-- **Splitting reals with supports and no partition into closed sets.** There is a model with a
Souslin tree, `𝔡 = ℵ₁ < non(ℳ)` and `𝔠 = ℵ₂ = cov(𝒩)`, in which Cantor space is not a union of `ℵ₁`
disjoint nonempty closed sets, there are `𝔠` splitting reals with countable supports, the splitting
diamond holds, the Miller principles fail and Borel guesses are missed. The parameter says whether
`2^ℵ₁ > 𝔠`. -/
theorem exists_random_noPartition_supportedSplitting (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier ∧
      SplittingDiamondIn N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NoMillerPrinciplesIn N.carrier ∧ BorelGuessesMissedIn N.carrier := by
  obtain ⟨W, hA, hS, hc, hd, hp⟩ := exists_avoiding_tree.{u}
  obtain ⟨G, hG, -⟩ := exists_generic W (randomAleph2 W) (randomAleph2 W).one_mem_P
  have hR := randomAleph2_profile W hG hc.2 hS
  have hd' := (randomPoset_dominatingNumberEqAleph1In_iff W _ _ hG).mpr hd
  have hpow : ¬ PowerAleph1EqContinuumIn (W.extend _ hG).carrier := fun h ↦
    hp (hc.power_iff.mp ((randomAleph2_power_iff W hG hc.2).mp h))
  have hP : ¬ ClosedPartitionIn (W.extend _ hG).carrier :=
    randomPoset_not_closedPartitionIn_of_avoiding W _ _ hA hG
  have hW : (withTree true true false false false true false false).Holds
      (W.extend _ hG).carrier :=
    holds_of_power (InvariantValues.cell_withTree
      (.of_dominating hd' (iff_of_true rfl hR.uniformity) (iff_of_false Bool.false_ne_true hP))
      true hR.continuum (iff_of_true rfl hpow)) hR.souslin
  obtain ⟨N, hN, hNN, h, hcN, hB⟩ :=
    exists_borelGuessesMissedIn_of_power power _ rfl hW hR.continuum
  exact ⟨N, h, hcN, hNN.supportedSplittingIn (randomPoset_aleph2_supportedSplittingIn W hG
      hR.continuum), hN.splittingDiamondIn (randomAleph2_splittingDiamondIn W hG),
    hN.nullCoveringEqContinuumIn_of_random hR.continuum, hN.noMillerPrinciplesIn hR.continuum
      (randomPoset_aleph2_noMillerPrinciplesIn W hG hR.continuum), hB⟩

/-- `𝔡 = ℵ₁ < non(ℳ)`, with a Souslin tree, `2^ℵ₁ = 𝔠 = ℵ₂ = cov(𝒩)`, no partition of Cantor space
into `ℵ₁` closed sets, and `𝔠` splitting reals with countable supports. -/
theorem realised_random_noPartition_supportedSplitting :
    ∃ N : CTM.{u}, (withTree false true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier ∧
      SplittingDiamondIn N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NoMillerPrinciplesIn N.carrier ∧ BorelGuessesMissedIn N.carrier :=
  exists_random_noPartition_supportedSplitting false

/-- `𝔡 = ℵ₁ < non(ℳ)`, with a Souslin tree, `2^ℵ₁ > 𝔠 = ℵ₂ = cov(𝒩)`, no partition of Cantor space
into `ℵ₁` closed sets, and `𝔠` splitting reals with countable supports. -/
theorem realised_random_noPartition_power_supportedSplitting :
    ∃ N : CTM.{u}, (withTree true true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier ∧
      SplittingDiamondIn N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NoMillerPrinciplesIn N.carrier ∧ BorelGuessesMissedIn N.carrier :=
  exists_random_noPartition_supportedSplitting true

end UniverseProfile

assert_standard_axioms randomPoset_not_closedPartitionIn_of_avoiding
assert_standard_axioms UniverseProfile.realised_random_noPartition_supportedSplitting
assert_standard_axioms UniverseProfile.realised_random_noPartition_power_supportedSplitting

end TopologyByExample.Forcing
