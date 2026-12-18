/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Operators
public import TopologyByExample.Theorems.CountablyCompactPerfectlyNormalWeight
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.OpenProblemTheorems
import TopologyByExample.Theorems.SparseTwin013

/-!
# Bounding weight by the size of the Kolmogorov quotient

Gryzlov's theorem bounds the quotient of a compact first-countable R₀ space.
For a sequential R₁ space, a small dense set in the Hausdorff quotient gives
the same bound. Under first countability the local bases in the quotient
together form a small basis, which pulls back to the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal TopologicalSpace

namespace TopologyByExample.QuotientWeight

variable {X : Type*} [TopologicalSpace X]

/-- A first-countable space has weight at most the continuum whenever its
Kolmogorov quotient has cardinality at most the continuum. -/
theorem weight_of_card [FirstCountableTopology X] (h : #(SeparationQuotient X) ≤ 𝔠) :
    WeightAtMostContinuum X := by
  have := firstCountable_cardAtMostContinuum_weightAtMostContinuum h
  exact SeparationQuotient.weightAtMostContinuum_of_weightAtMostContinuum

/-- The Kolmogorov quotient of a compact first-countable R₀ space satisfies
Gryzlov's cardinality bound. -/
theorem card_of_compact [CompactSpace X] [FirstCountableTopology X] [R0Space X] :
    #(SeparationQuotient X) ≤ 𝔠 := by
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  exact OpenProblemTheorems.gryzlov_compact_firstCountable_t1_card_le_continuum

/-- A compact first-countable R₀ space has weight at most the continuum. -/
theorem weight_of_compact [CompactSpace X] [FirstCountableTopology X] [R0Space X] :
    WeightAtMostContinuum X :=
  weight_of_card card_of_compact

/-- A sequential R₁ space of density at most the continuum has at most
continuum many topologically distinguishable points. -/
theorem card_of_sequential [SequentialSpace X] [R1Space X] (h : Cardinals.density X ≤ 𝔠) :
    #(SeparationQuotient X) ≤ 𝔠 := by
  have : SequentialSpace (SeparationQuotient X) :=
    SeparationQuotient.isQuotientMap_mk.sequentialSpace
  have : UniqueSequentialLimitsSpace (SeparationQuotient X) :=
    ⟨fun ha hb ↦ tendsto_nhds_unique ha hb⟩
  exact PiBounds.sequential ((Cardinals.density_le_of_continuous_surjective
    SeparationQuotient.continuous_mk SeparationQuotient.surjective_mk).trans h)

/-- The first-countable case of the cardinality bound for sequential R₁ spaces. -/
theorem card_of_firstCountable [FirstCountableTopology X] [R1Space X]
    (h : Cardinals.density X ≤ 𝔠) : #(SeparationQuotient X) ≤ 𝔠 :=
  card_of_sequential h

/-- A first-countable R₁ space of density at most the continuum has weight
at most the continuum. -/
theorem weight_of_firstCountable [FirstCountableTopology X] [R1Space X]
    (h : Cardinals.density X ≤ 𝔠) : WeightAtMostContinuum X :=
  weight_of_card (card_of_firstCountable h)

end TopologyByExample.QuotientWeight
