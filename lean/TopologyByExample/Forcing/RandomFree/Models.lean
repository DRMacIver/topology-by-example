/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomFree.Ground
public import TopologyByExample.Forcing.RandomFree.Free
public import TopologyByExample.Forcing.GenericLSpace.RandomRows
public import TopologyByExample.Forcing.SuccessorRandom.Principles
import TopologyByExample.Forcing.FiniteSupportAlpha.NullCoveringModels
import TopologyByExample.Forcing.JointProfiles.RandomCohen
import TopologyByExample.Forcing.MillerModels.DifferentApproximation
import TopologyByExample.Forcing.MillerModels.RandomDifferent
import TopologyByExample.Forcing.MillerModels.SplittingGrouping
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Free or bounded with a small bounding number

The restricted axiom rules out Souslin trees in the extension.
The good sets in the same intermediate model suffice for the free or
bounded principle. Varying the number of random reals controls the
power of the first uncountable cardinal and gives a further example
with random readings below a continuum of size `ℵ₃`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel CoherentNormality Forcing.SplittingCompacta UniverseProfile

/-- Both powers of the first uncountable cardinal with the free or bounded
principle and `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡, non(ℳ)` in the absence of Souslin trees. -/
theorem exists_keeping_free (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false true false true false false).Holds N.carrier ∧
      FreeOrBoundedIn N.carrier ∧ SupportedSplittingIn N.carrier ∧
      NullCoveringEqContinuumIn N.carrier ∧ NullUniformityEqAleph1In N.carrier ∧
      SplittingDiamondIn N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier ∧ ¬ MillerGroupingIn N.carrier ∧
      ¬ SmallHittingIn N.carrier ∧
      (if power then ¬ ContinuumEqAleph2In N.carrier ∧ BorelGuessesMissedIn N.carrier
        else ContinuumEqAleph2In N.carrier ∧ ¬ MillerApproximationIn N.carrier) := by
  obtain ⟨M, hg, ⟨B, hB, hi, hun, hma⟩, hb, hcov, hc, hp⟩ := exists_ground.{u}
  obtain ⟨κ, hκ, hω, hcard, h2, hF, hC, H⟩ := exists_random_cardinal M hc.continuum hp power
  obtain ⟨G, hG, -⟩ := exists_generic M (randomPoset M.carrier κ hκ hω)
    (ForcingPoset.one_mem_P _)
  obtain ⟨hpG, hcG⟩ := H G hG
  have h1 := h2 (aleph1In_mem_aleph2In (M := M.carrier))
  have h1κ := hcard.1.isTransitive _ h1
  have hlarge : ¬ Forcing.SmallIn M.carrier κ := fun h ↦ not_hasInjectionIn_aleph2In_aleph1In
    (smallIn_of_subset aleph2In_mem hκ h2 h)
  have hu : ¬ IsCountableIn M.carrier κ := fun h ↦ hlarge (smallIn_of_isCountableIn hκ h)
  have h := randomPoset_keepingProfile M hκ hcard.1 hω h2 hB hi hun hma hb hcov hG
  have hv := (InvariantValues.of_randomKeeping h).holds_withoutTree
    (mt chIn_implies_dominatingNumberEqAleph1In h.dominating) hpG h.souslin h.qSet
  have hd := hasInjectionIn_infinite_ord_prod_omega hκ hcard.1 hω
  have hs := randomPoset_cardinal_supportedSplittingIn M hκ hcard h2 hω hF hC hG
  have he := randomPoset_eventuallyDifferentIn M hκ hω h2 hd hG
  refine ⟨_, hv, random_freeOrBounded hκ hω hlarge hg hG, hs,
    randomPoset_cardinal_nullCoveringEqContinuumIn M hκ hω hcard (h1κ omega_mem_aleph1In)
      hF hC hG,
    (randomPoset_existsSierpinskiSetIn M hκ hω h1κ hd hG).nullUniformityEqAleph1In,
    randomPoset_splittingDiamondIn M hκ hω hcard h1 hG,
    randomPoset_separationPrincipleIn hκ hω hu hG,
    randomPoset_unpredictabilityPrincipleIn hκ hω hu hG, hs.not_millerGroupingIn,
    he.not_smallHittingIn, ?_⟩
  split
  · rename_i hl
    exact ⟨hcG.mp hl, borelGuessesMissedIn_of_not_powerAleph1EqContinuumIn (hpG.mp hl)⟩
  · rename_i hl
    have hc' := not_not.mp (mt hcG.mpr hl)
    exact ⟨hc', he.not_millerApproximationIn hc'⟩

/-- The free or bounded principle and random readings both hold after
adding `ℵ₃` random reals to the same intermediate model. -/
theorem exists_keeping_readings_free :
    ∃ N : CTM.{u}, (withoutTree false true false true false true false false).Holds N.carrier ∧
      FreeOrBoundedIn N.carrier ∧ RandomAleph3PropertiesIn N.carrier := by
  obtain ⟨M, hg, ⟨B, hB, hi, hun, hma⟩, hb, hcov, hc, -⟩ := exists_ground.{u}
  obtain ⟨G, hG, hn⟩ := hc.exists_generic
  have h3 := aleph3In_mem (M := M.carrier)
  have hω := omega_subset_alephNatIn (M := M.carrier) 3
  have h2 := aleph2In_subset_aleph3In M.carrier
  have hlarge : ¬ Forcing.SmallIn M.carrier (aleph3In M.carrier) := fun h ↦
    not_hasInjectionIn_aleph2In_aleph1In (smallIn_of_subset aleph2In_mem h3 h2 h)
  have h := randomPoset_keepingProfile M h3 (isCardinalIn_alephNatIn 3).1 hω h2
    hB hi hun hma hb hcov hG
  exact ⟨_, (InvariantValues.of_randomKeeping h).holds_withoutTree hn.not_chIn
    (iff_of_false Bool.false_ne_true (not_not_intro hn.powerAleph1)) h.souslin h.qSet,
    random_freeOrBounded h3 hω hlarge hg hG, hn.randomAleph3 hG⟩

assert_standard_axioms exists_keeping_free
assert_standard_axioms exists_keeping_readings_free

end TopologyByExample.Forcing.RandomFree
