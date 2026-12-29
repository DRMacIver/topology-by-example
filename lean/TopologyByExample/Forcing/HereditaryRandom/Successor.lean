/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ColumnModels.RandomContinuumRows
public import TopologyByExample.Forcing.HereditaryRandom.Rows
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.SuccessorRandom.Principles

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
  obtain ⟨hc, -, hr, hs, hn, hm, hh, -⟩ := hN.randomAleph3 hG
  exact ⟨_, h, hc, hr, hs, hn, hm, hh, randomPoset_martin_principles V
    aleph3In_mem (omega_subset_alephNatIn 3) (isCardinalIn_alephNatIn 3)
    (aleph2In_subset_aleph3In V.carrier) hMA hG⟩

assert_standard_axioms realised_random_martin_readings_freeOrBounded

end TopologyByExample.Forcing.UniverseProfile
