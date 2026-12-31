/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BorelGuesses.Steps
public import TopologyByExample.Forcing.FiniteSupportAlpha.NullUniformity
public import TopologyByExample.Forcing.GenericLSpace.Random
public import TopologyByExample.Forcing.MillerModels.RandomModels
public import TopologyByExample.Forcing.OstaszewskiFull.RandomDiamond
public import TopologyByExample.Forcing.SplittingCompacta.Random
public import TopologyByExample.Forcing.SupportSeparation.Random
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FiniteSupportAlpha.NullCoveringModels
import TopologyByExample.Forcing.Iteration.FiniteSupport.PowerBounds
import TopologyByExample.Forcing.JointProfiles.RandomValues
import TopologyByExample.Forcing.MillerModels.DifferentApproximation
import TopologyByExample.Forcing.MillerModels.RandomDifferent
import TopologyByExample.Forcing.MillerModels.SplittingGrouping
import TopologyByExample.Forcing.RandomSouslin.QSet

/-!
# A compact L-space and a small covering number without Souslin trees

Start with the restricted form of Martin's axiom for splitting nodes, and add many random
reals. The ground model has small bounding number and large covering number. Choosing the
number of random reals gives either value of the power of `ℵ₁` relative to the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel CoherentNormality Forcing.SplittingCompacta

/-- Choose the number of random reals to fix the power of `ℵ₁`, retaining the size bounds
needed for the statements about supports. -/
theorem exists_random_cardinal (M : CTM.{u}) (hc : ContinuumEqAleph2In M.carrier)
    (hp : PowerAleph1EqContinuumIn M.carrier) (power : Bool) :
    ∃ (κ : ZFSet.{u}) (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ),
      IsCardinalIn M.carrier κ ∧ aleph2In M.carrier ⊆ κ ∧
      HasInjectionIn M.carrier (funsIn M.carrier ZFSet.omega κ) κ ∧
      HasInjectionIn M.carrier (powersetIn M.carrier ZFSet.omega) κ ∧
      ∀ G (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G),
        (power ↔ ¬ PowerAleph1EqContinuumIn (M.extend _ hG).carrier) ∧
        (power ↔ ¬ ContinuumEqAleph2In (M.extend _ hG).carrier) := by
  have hi := (power_iff_of_continuum hc).mpr hp
  cases power with
  | false =>
    exact ⟨_, aleph2In_mem, omega_subset_alephNatIn 2, isCardinalIn_aleph2In, fun _ h ↦ h,
      hasInjectionIn_funsIn_omega_aleph2_of_pow1To2 hi, hc.2, fun _ hG ↦
        ⟨iff_of_false Bool.false_ne_true
          (not_not_intro ((randomAleph2_power_iff M hG hc.2).mpr hi)),
          iff_of_false Bool.false_ne_true (not_not_intro (randomAleph2_continuum M hG hc.2))⟩⟩
  | true =>
    obtain ⟨κ, hκ, hω, hcard, h2, hF, hC, H⟩ := exists_random_large M hi
    refine ⟨κ, hκ, hω, hcard, hcard.1.isTransitive _ h2, hF, hC, fun G hG ↦ ?_⟩
    obtain ⟨hgt, hpG, -⟩ := H G hG
    exact ⟨iff_of_true rfl hpG, iff_of_true rfl
      (continuumGtAleph2In_implies_not_continuumEqAleph2In hgt)⟩

/-- For either value of the power, there is a model with `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡, non(ℳ)`, a
compact L-space, no Souslin tree and no uncountable Q-set. -/
theorem realised_random_keeping_compactLSpace (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false true false true false false).Holds N.carrier ∧
      CompactLSpaceIn N.carrier ∧ SupportedSplittingIn N.carrier ∧
      NullCoveringEqContinuumIn N.carrier ∧ NullUniformityEqAleph1In N.carrier ∧
      SplittingDiamondIn N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier ∧ ¬ MillerGroupingIn N.carrier ∧
      ¬ SmallHittingIn N.carrier ∧
      (if power then ¬ ContinuumEqAleph2In N.carrier ∧ BorelGuessesMissedIn N.carrier
        else ContinuumEqAleph2In N.carrier ∧ ¬ MillerApproximationIn N.carrier) := by
  obtain ⟨M, S, hg, hM, -, hb, -, -, hcov, hc, hp⟩ := exists_ctm_nodeMartin.{u}
  obtain ⟨κ, hκ, hω, hcard, h2, hF, hC, H⟩ := exists_random_cardinal M hc hp power
  obtain ⟨G, hG, -⟩ := exists_generic M (randomPoset M.carrier κ hκ hω)
    (ForcingPoset.one_mem_P _)
  obtain ⟨hpG, hcG⟩ := H G hG
  obtain ⟨hL, hT⟩ := hM.random hg hκ hω hG
  have h1 := h2 (aleph1In_mem_aleph2In (M := M.carrier))
  have h1κ := hcard.1.isTransitive _ h1
  have hu : ¬ IsCountableIn M.carrier κ := fun h ↦ not_isCountableIn_aleph1In
    (isCountableIn_of_subset aleph1In_mem hκ h1κ h)
  have hv := randomPoset_values_of_not_covering M (b := false)
    (iff_of_false Bool.false_ne_true (not_not_intro hb)) hcov hκ hcard.1 hω h2 hG
  have h := hv.holds_withoutTree (mt chIn_implies_dominatingNumberEqAleph1In
    (hv.dominating.mp rfl)) hpG hT (randomPoset_not_existsQSetIn M hκ hω h1κ hG)
  have hd := hasInjectionIn_infinite_ord_prod_omega hκ hcard.1 hω
  have hs := randomPoset_cardinal_supportedSplittingIn M hκ hcard h2 hω hF hC hG
  have he := randomPoset_eventuallyDifferentIn M hκ hω h2 hd hG
  refine ⟨_, h, hL, hs,
    randomPoset_cardinal_nullCoveringEqContinuumIn M hκ hω hcard (h1κ omega_mem_aleph1In)
      hF hC hG,
    (randomPoset_existsSierpinskiSetIn M hκ hω h1κ hd hG).nullUniformityEqAleph1In,
    randomPoset_splittingDiamondIn M hκ hω hcard h1 hG,
    randomPoset_separationPrincipleIn hκ hω hu hG,
    randomPoset_unpredictabilityPrincipleIn hκ hω hu hG, hs.not_millerGroupingIn,
    he.not_smallHittingIn, ?_⟩
  split
  · rename_i hlarge
    exact ⟨hcG.mp hlarge, borelGuessesMissedIn_of_not_powerAleph1EqContinuumIn (hpG.mp hlarge)⟩
  · rename_i hlarge
    have hc' := not_not.mp (mt hcG.mpr hlarge)
    exact ⟨hc', he.not_millerApproximationIn hc'⟩

assert_standard_axioms realised_random_keeping_compactLSpace

end TopologyByExample.Forcing.UniverseProfile
