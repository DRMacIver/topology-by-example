/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRandom.Rows
public import TopologyByExample.Forcing.ColumnModels.RandomContinuumRows
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.MillerModels.RandomDifferent
import TopologyByExample.Forcing.MillerModels.SplittingGrouping
import TopologyByExample.Forcing.SplittingCompacta.RandomOver

/-!
# Sampling in the random model with continuum ℵ₃

Retaining the last generic in the construction of the random model with readings
allows the sampling theorem to be applied in the very same extension. Here
the continuum is larger than `ℵ₂` but still equals the power of `ℵ₁`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel CoherentNormality Forcing.SplittingCompacta

/-- Random readings, supported splitting and the free or bounded principle all
hold when adding `ℵ₃` random reals to this model of Martin's axiom. -/
theorem realised_random_martin_readings_freeOrBounded :
    ∃ N : CTM.{u}, (withoutTree false true true true false true false false).Holds N.carrier ∧
      ¬ ContinuumEqAleph2In N.carrier ∧ ContinuumReadingsIn N.carrier ∧
      SupportedSplittingIn N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      ¬ MillerGroupingIn N.carrier ∧ ¬ SmallHittingIn N.carrier ∧
      NullUniformityEqAleph1In N.carrier ∧ SplittingDiamondIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier ∧
      FreeOrBoundedIn N.carrier := by
  obtain ⟨V, G, hG, hMA, h, hN⟩ := exists_random_martin_successor.{u}
  have h3 := aleph3In_mem (M := V.carrier)
  have hs := aleph2In_subset_aleph3In V.carrier
  have hc := isCardinalIn_alephNatIn (M := V.carrier) 3
  have hω := omega_subset_alephNatIn (M := V.carrier) 3
  obtain ⟨π, hπ, hi, hw⟩ := exists_digits h3 hc hs
  have hC := hN.continuum.2
  rw [show aleph3In (V.extend _ hG).carrier = aleph3In V.carrier from
    ccc_alephNatIn_eq V _ (randomPoset_hasCCC _ _) hG 3] at hC
  have hls := randomPoset_supportedSplittingIn V h3 hω hπ hi hw hG hC
  have hd := randomPoset_eventuallyDifferentIn V h3 hω hs
    (hasInjectionIn_infinite_ord_prod_omega h3 hc.1 hω) hG
  exact ⟨_, h, continuumGtAleph2In_implies_not_continuumEqAleph2In
    hN.continuum.continuumGtAleph2In, hN.readings, hls, hN.nullCovering, hls.not_millerGroupingIn,
    hd.not_smallHittingIn, randomPoset_martin_principles V h3 hω hc hs hMA hG⟩

assert_standard_axioms realised_random_martin_readings_freeOrBounded

end TopologyByExample.Forcing.UniverseProfile
