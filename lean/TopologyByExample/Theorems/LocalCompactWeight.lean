/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.QuotientFunctionSets
import TopologyByExample.Theorems.QuotientPointProperties
import TopologyByExample.Theorems.QuotientCoverProperties
import TopologyByExample.Theorems.TriageBatch10Theorems
import TopologyByExample.Operators.OnePoint
import all TopologyByExample.Operators.GapTransfers
import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems

/-!
# A local compactness version of the compact ccc weight bound

Pass to the Hausdorff quotient and add a point at infinity. A copy of
βℕ in that compactification would already be present before adding the
point, so the compact weight bound applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.LocalCompactTests

open KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X]

/-- Countable cellularity and the absence of a copy of βℕ suffice
for the continuum weight bound in the presence of compact neighbourhoods. -/
theorem weight [WeaklyLocallyCompactSpace X] [R1Space X]
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)
    (hn : ¬ ContainsBetaNat X) : WeightAtMostContinuum X := by
  have := t2Space_iff_r1Space.mpr (inferInstance : R1Space X)
  have := weaklyLocallyCompactSpace_iff.mpr (inferInstance : WeaklyLocallyCompactSpace X)
  have hm := ccc_onePoint_iff.mpr (countableChainCondition_iff.mpr hc)
  have hbeta : ¬ ContainsBetaNat (OnePoint (SeparationQuotient X)) :=
    fun h ↦ hn (containsBetaNat_iff.mp (onePoint_containsBetaNat_reflects h))
  have := CompactHausdorff.compact_t2_ccc_not_containsBetaNat_weightAtMostContinuum hm hbeta
  exact weightAtMostContinuum_iff.mp
    (GapTransfers.weightAtMostContinuum_of_isEmbedding OnePoint.isOpenEmbedding_coe.isEmbedding)

end TopologyByExample.LocalCompactTests
