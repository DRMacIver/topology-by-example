/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.DiscreteCoversNetwork
public import TopologyByExample.Theorems.DiscreteCoversPerfect
import TopologyByExample.Theorems.DiscreteCoversSize
import TopologyByExample.Theorems.QuotientCoverProperties
import Mathlib.Tactic.TypeStar

/-!
# Networks in σ-discrete spaces

In a σ-discrete R₀ space, having a σ-locally finite network is equivalent to
having every closed set Gδ. Both conditions give a countable cover of the
Kolmogorov quotient by closed discrete sets. The network condition alone
also makes every Lindelöf subspace of a σ-discrete space countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SigmaDiscreteSpace

variable {X : Type*} [TopologicalSpace X] [SigmaDiscreteSpace X]

/-- A continuous section pulls a discrete cover back to the Kolmogorov quotient. -/
theorem kolmogorov : SigmaDiscreteSpace (SeparationQuotient X) :=
  of_injective KolmogorovQuotient.continuous_mkSection KolmogorovQuotient.mkSection_injective

/-- A σ-discrete Gδ space has a σ-locally finite network. -/
theorem network_of_gDeltaSpace [GDeltaSpace X] : SigmaLocallyFiniteNetwork X := by
  have := kolmogorov (X := X)
  have := (KolmogorovQuotient.gDeltaSpace_iff (X := X)).mpr inferInstance
  have := GDeltaSpace.r0 (X := SeparationQuotient X)
  have := sigmaClosedDiscrete (X := SeparationQuotient X)
  exact KolmogorovQuotient.sigmaLocallyFiniteNetwork_iff.mp SigmaClosedDiscreteSpace.network

/-- In a σ-discrete R₀ space with a σ-locally finite network every closed set is Gδ. -/
theorem gDeltaSpace_of_network [R0Space X] [SigmaLocallyFiniteNetwork X] : GDeltaSpace X := by
  have := kolmogorov (X := X)
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  have := (KolmogorovQuotient.sigmaLocallyFiniteNetwork_iff (X := X)).mpr inferInstance
  have := sigmaClosedDiscrete_of_network (X := SeparationQuotient X)
  exact KolmogorovQuotient.gDeltaSpace_iff.mp SigmaClosedDiscreteSpace.gDeltaSpace

/-- Lindelöf subspaces of a σ-discrete space with a σ-locally finite network are countable. -/
theorem countable_of_isLindelof [SigmaLocallyFiniteNetwork X] {K : Set X} (hk : IsLindelof K) :
    K.Countable := by
  have := isLindelof_iff_lindelofSpace.mp hk
  have : SigmaDiscreteSpace K := of_injective continuous_subtypeVal Subtype.val_injective
  have := SigmaLocallyFiniteNetwork.of_isInducing (IsInducing.subtypeVal (t := K))
  have := SigmaLocallyFiniteNetwork.countable_of_lindelof (X := K)
  have := CountableNetwork.hereditarilySeparable (X := K)
  have := countableSpread_of_hereditarilySeparable (X := K)
  exact countable_coe_iff.mp (countable (X := K))

/-- Compact subsets of a σ-discrete space with a σ-locally finite network are countable. -/
theorem compactSetsCountable_of_network [SigmaLocallyFiniteNetwork X] : CompactSetsCountable X :=
  fun _ hk ↦ countable_of_isLindelof hk.isLindelof

end TopologyByExample.SigmaDiscreteSpace
