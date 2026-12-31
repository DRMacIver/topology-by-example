/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSpreadOnePoint
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactTests
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.LeafBundle022
import TopologyByExample.Theorems.MartinsAxiomSpread
import TopologyByExample.Theorems.QuotientCoverProperties
import TopologyByExample.Theorems.QuotientPointProperties
import TopologyByExample.Theorems.Separation
import TopologyByExample.Operators.KolmogorovQuotient

/-!
# Compact neighbourhoods and countable spread under Martin's axiom

A weakly locally compact Hausdorff space of countable spread has a
compactification of countable spread. Martin's axiom for ℵ₁ dense
sets makes that compactification hereditarily separable and perfectly
normal. Passing to a Hausdorff quotient gives the corresponding R₁
results, and compact subspaces supply tests for sequentiality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.AlphaSpread

open CompactHausdorff KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X]

/-- The compactification is hereditarily separable and perfectly normal.
Its subspaces inherit hereditary Lindelöfness and first countability. -/
private theorem compactify [T2Space X] [WeaklyLocallyCompactSpace X] [CountableSpread X]
    (h : SetTheory.MartinsAxiomKappa ℵ₁) :
    HereditarilyLindelofSpace X ∧ HereditarilySeparableSpace X ∧ FirstCountableTopology X := by
  have : CountableSpread (OnePoint X) := onePoint_countableSpread_iff.mpr inferInstance
  have : CountablyTightSpace (OnePoint X) := CountableSpread.tight
  have hs : HereditarilySeparableSpace (OnePoint X) :=
    maAlephOne_compact_t2_countableSpread_hereditarilySeparable h
  have : PerfectlyNormalSpace (OnePoint X) :=
    maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal h
  have : HereditarilyLindelofSpace (OnePoint X) :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  have : FirstCountableTopology (OnePoint X) :=
    firstCountable_of_weaklyLocallyCompact_of_gdeltaPoints gdeltaPoints_of_perfectlyNormal
  refine ⟨⟨fun _ _ ↦ ?_⟩, onePoint_hereditarilySeparable_iff.mp hs,
    OnePoint.isOpenEmbedding_coe.isEmbedding.isInducing.firstCountableTopology⟩
  exact (OnePoint.isOpenEmbedding_coe (X := X)).isInducing.isLindelof_iff.mpr
    (HereditarilyLindelofSpace.isLindelof _)

variable [R1Space X] [CountableSpread X]

/-- In an R₁ space the compactification argument applies after identifying
topologically indistinguishable points. -/
theorem local_spread [WeaklyLocallyCompactSpace X] (h : SetTheory.MartinsAxiomKappa ℵ₁) :
    HereditarilyLindelofSpace X ∧ HereditarilySeparableSpace X ∧ FirstCountableTopology X := by
  have := t2Space_iff_r1Space.mpr (inferInstance : R1Space X)
  have := weaklyLocallyCompactSpace_iff.mpr (inferInstance : WeaklyLocallyCompactSpace X)
  have := countableSpread_iff.mpr (inferInstance : CountableSpread X)
  obtain ⟨hl, hs, hf⟩ := compactify (X := SeparationQuotient X) h
  exact ⟨hereditarilyLindelofSpace_iff.mp hl, hereditarilySeparableSpace_iff.mp hs,
    firstCountableTopology_iff.mp hf⟩

omit [R1Space X] in
/-- Each compact subset is R₁ under either separation hypothesis. -/
theorem on_compact (hs : R1Space X ∨ CompactTests.KOneHausdorff X)
    (h : SetTheory.MartinsAxiomKappa ℵ₁) (K : Set X) (hk : IsCompact K) :
    HereditarilyLindelofSpace K ∧ HereditarilySeparableSpace K ∧ FirstCountableTopology K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : CountableSpread K := countableSpread_of_embedding IsEmbedding.subtypeVal
  have : R1Space K := by
    rcases hs with hr | hh
    · infer_instance
    have := CompactTests.KOneHausdorff.out K hk
    infer_instance
  exact local_spread h

omit [R1Space X] in
/-- Compact tests of countable spread are first countable under Martin's
axiom and therefore detect sequential closedness. -/
theorem sequential [CompactlyCoherentSpace X] (hs : R1Space X ∨ CompactTests.KOneHausdorff X)
    (h : SetTheory.MartinsAxiomKappa ℵ₁) :
    SequentialSpace X := by
  constructor
  intro A ha
  rw [CompactlyCoherentSpace.isClosed_iff]
  intro K hk
  have : FirstCountableTopology K := (on_compact hs h K hk).2.2
  exact (ha.preimage continuous_subtypeVal.seqContinuous).isClosed

end TopologyByExample.AlphaSpread
