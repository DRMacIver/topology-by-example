/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofSigmaBounds
public import TopologyByExample.Theorems.LindelofSigmaMaps
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.QuotientCardinality
public import TopologyByExample.Theorems.QuotientCoverProperties
public import TopologyByExample.Theorems.GDeltaProperties
import all TopologyByExample.Theorems.NetworkMultiplicity

/-!
# Counting Lindelöf Σ-spaces via the Kolmogorov quotient

Countable pseudocharacter suffices on the quotient. First countability then
bounds the weight, and control of the indistinguishability classes gives a
bound on the number of points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.LindelofSigma

variable {X : Type*} [TopologicalSpace X]

theorem compact_countable (h : LindelofSigma X) (hc : CompactSetsCountable X) : #X ≤ 𝔠 := by
  rw [← continuum_mul_aleph0]
  exact h.cardinality_of_compact_bound (fun K hk ↦ le_aleph0_iff_set_countable.mpr (hc K hk))

section First

variable [FirstCountableTopology X] [R0Space X]

theorem first_quotient (h : LindelofSigma X) : #(SeparationQuotient X) ≤ 𝔠 := by
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  exact (h.image SeparationQuotient.continuous_mk SeparationQuotient.surjective_mk
    ).cardinality_of_gdeltaPoints gdeltaPoints_of_firstCountable

theorem first_weight (h : LindelofSigma X) : WeightAtMostContinuum X :=
  QuotientWeight.weight_of_card h.first_quotient

theorem first_abelian [AbelianHomeomorphismGroup X] (h : LindelofSigma X) : #X ≤ 𝔠 :=
  QuotientCardinality.lift_bound aleph0_le_continuum h.first_quotient NetworkMultiplicity.abelian

theorem first_torsion [TorsionHomeomorphismGroup X] (h : LindelofSigma X) : #X ≤ 𝔠 :=
  QuotientCardinality.lift_bound aleph0_le_continuum h.first_quotient NetworkMultiplicity.torsion

theorem first_countable [CountableHomeomorphismGroup X] (h : LindelofSigma X) : #X ≤ 𝔠 :=
  QuotientCardinality.lift_bound aleph0_le_continuum h.first_quotient NetworkMultiplicity.countable

theorem first_dispersion [HasCountableDispersionSet X] (h : LindelofSigma X) : #X ≤ 𝔠 :=
  QuotientCardinality.lift_bound aleph0_le_continuum h.first_quotient NetworkMultiplicity.dispersion

end First

variable [GDeltaSpace X]

theorem gdelta_quotient (h : LindelofSigma X) : #(SeparationQuotient X) ≤ 𝔠 := by
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr GDeltaSpace.r0
  have := (KolmogorovQuotient.gDeltaSpace_iff (X := X)).mpr inferInstance
  exact (h.image SeparationQuotient.continuous_mk SeparationQuotient.surjective_mk
    ).cardinality_of_gdeltaPoints GDeltaSpace.points

theorem gdelta_abelian [AbelianHomeomorphismGroup X] (h : LindelofSigma X) : #X ≤ 𝔠 :=
  QuotientCardinality.lift_bound aleph0_le_continuum h.gdelta_quotient NetworkMultiplicity.abelian

theorem gdelta_torsion [TorsionHomeomorphismGroup X] (h : LindelofSigma X) : #X ≤ 𝔠 :=
  QuotientCardinality.lift_bound aleph0_le_continuum h.gdelta_quotient NetworkMultiplicity.torsion

theorem gdelta_countable [CountableHomeomorphismGroup X] (h : LindelofSigma X) : #X ≤ 𝔠 :=
  QuotientCardinality.lift_bound aleph0_le_continuum h.gdelta_quotient NetworkMultiplicity.countable

end TopologyByExample.LindelofSigma
