/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ColumnModels.RandomContinuumRows
public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondInternal
public import TopologyByExample.Forcing.MillerModels.SplittingGrouping
public import TopologyByExample.Forcing.Principles.SmallHitting
public import TopologyByExample.Forcing.SmallSplitting.Power
public import TopologyByExample.Forcing.SupportSeparation.Random
import TopologyByExample.Forcing.MillerModels.RandomDifferent
import TopologyByExample.Forcing.OstaszewskiFull.RandomDiamond
import TopologyByExample.Forcing.SplittingCompacta.Random

/-!
# Consequences of adding ℵ₃ random reals with readings

The additional conclusions use only the final random step and the cardinal arithmetic
of its extension. In particular the ground need not satisfy Martin's axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentNormality Forcing.SplittingCompacta

/-- Principles obtained simultaneously in the model with random readings. -/
abbrev RandomAleph3PropertiesIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ¬ ContinuumEqAleph2In V ∧ PowerAleph2LeContinuumIn V ∧ ContinuumReadingsIn V ∧
  SupportedSplittingIn V ∧ NullCoveringEqContinuumIn V ∧ ¬ MillerGroupingIn V ∧
  ¬ SmallHittingIn V ∧ NullUniformityEqAleph1In V ∧ SplittingDiamondIn V ∧
  SeparationPrincipleIn V ∧ UnpredictabilityPrincipleIn V

/-- The random coordinates also witness supported splitting, the splitting diamond,
separation and unpredictability. -/
theorem SuccessorProfile.randomAleph3 {V : CTM.{u}} {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomAleph3 V) G) (h : SuccessorProfile (V.extend _ hG).carrier) :
    RandomAleph3PropertiesIn (V.extend _ hG).carrier := by
  have h3 := aleph3In_mem (M := V.carrier)
  have hs := aleph2In_subset_aleph3In V.carrier
  have hc := isCardinalIn_alephNatIn (M := V.carrier) 3
  have hω := omega_subset_alephNatIn (M := V.carrier) 3
  have h1 := hs (aleph1In_mem_aleph2In (M := V.carrier))
  have hu : ¬ IsCountableIn V.carrier (aleph3In V.carrier) := fun hu ↦
    not_isCountableIn_aleph1In (isCountableIn_of_subset aleph1In_mem h3
      (hc.1.isTransitive _ h1) hu)
  obtain ⟨π, hπ, hi, hw⟩ := exists_digits h3 hc hs
  have hC := h.continuum.2
  rw [show aleph3In (V.extend _ hG).carrier = aleph3In V.carrier from
    ccc_alephNatIn_eq V _ (randomPoset_hasCCC _ _) hG 3] at hC
  have hls := randomPoset_supportedSplittingIn V h3 hω hπ hi hw hG hC
  have hd := randomPoset_eventuallyDifferentIn V h3 hω hs
    (hasInjectionIn_infinite_ord_prod_omega h3 hc.1 hω) hG
  exact ⟨continuumGtAleph2In_implies_not_continuumEqAleph2In h.continuum.continuumGtAleph2In,
    h.power, h.readings, hls, h.nullCovering, hls.not_millerGroupingIn, hd.not_smallHittingIn,
    h.nullUniformity, randomPoset_splittingDiamondIn V h3 hω hc h1 hG,
    randomPoset_separationPrincipleIn h3 hω hu hG,
    randomPoset_unpredictabilityPrincipleIn h3 hω hu hG⟩

end TopologyByExample.Forcing
