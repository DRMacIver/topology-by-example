/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.QuotientCardinality
import all TopologyByExample.Theorems.NetworkMultiplicity
import TopologyByExample.Theorems.Consolidated.GeneralLayer013
import Mathlib.Tactic.TypeStar

/-!
# Cardinal bounds from countable spread and countable dimension

The Hausdorff bound of Hajnal and Juhász applies to one representative
of each indistinguishability class in an R₁ space. Apply it separately
on the zero-dimensional pieces of a countable-dimensional space and
bound the multiplicity of each class.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.SpreadDimension

variable {X : Type*} [TopologicalSpace X] [CountableSpread X]

/-- A Hausdorff space of countable spread has cardinality at most two to the continuum. -/
theorem hausdorff [T2Space X] : #X ≤ 2 ^ 𝔠 := by
  rw [← two_power_aleph0]
  exact CardinalFunctions.CountableSpread.mk_le_two_pow_two_pow_aleph0 CountableSpread.out

section R1

variable [R1Space X]

/-- Bound the cardinality of an R₁ space by counting representatives of its
indistinguishability classes and then the members of each class. -/
theorem r1_of_countable_classes (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) :
    #X ≤ 2 ^ 𝔠 := by
  have : CountableSpread (SeparationQuotient X) :=
    countableSpread_of_embedding KolmogorovQuotient.isEmbedding_mkSection
  exact QuotientCardinality.lift_bound (aleph0_le_continuum.trans (cantor 𝔠).le) hausdorff hf

/-- The R₁ bound under an abelian homeomorphism group. -/
theorem r1_abelian [AbelianHomeomorphismGroup X] : #X ≤ 2 ^ 𝔠 :=
  r1_of_countable_classes NetworkMultiplicity.abelian

/-- The R₁ bound under countably many homeomorphisms. -/
theorem r1_countable [CountableHomeomorphismGroup X] : #X ≤ 2 ^ 𝔠 :=
  r1_of_countable_classes NetworkMultiplicity.countable

/-- The R₁ bound under a torsion homeomorphism group. -/
theorem r1_torsion [TorsionHomeomorphismGroup X] : #X ≤ 2 ^ 𝔠 :=
  r1_of_countable_classes NetworkMultiplicity.torsion

/-- The R₁ bound in the absence of injective convergent sequences. -/
theorem r1_sequence (hs : ¬ HasNontrivialConvergentSequence X) : #X ≤ 2 ^ 𝔠 :=
  r1_of_countable_classes (NetworkMultiplicity.sequence hs)

/-- The R₁ bound under a countable dispersion set. -/
theorem r1_dispersion [HasCountableDispersionSet X] : #X ≤ 2 ^ 𝔠 :=
  r1_of_countable_classes NetworkMultiplicity.dispersion

end R1

variable [CountableDimensionalSpace X]

/-- A countable-dimensional space of countable spread with countable
indistinguishability classes has cardinality at most two to the continuum. -/
theorem dimensional_of_countable_classes (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) :
    #X ≤ 2 ^ 𝔠 := by
  obtain ⟨A, hA, hd⟩ := CountableDimensionalSpace.out (X := X)
  have hcard (n : ℕ) : #(A n) ≤ 2 ^ 𝔠 := by
    have := hd n
    have : CountableSpread (A n) := countableSpread_of_embedding IsEmbedding.subtypeVal
    refine r1_of_countable_classes fun x ↦ ((hf x.val).preimage Subtype.val_injective).mono ?_
    intro y hy
    exact (show Inseparable y x from hy).map continuous_subtypeVal
  have h := mk_iUnion_le_lift A
  simp only [hA, mk_univ, lift_uzero, mk_nat, lift_aleph0] at h
  have hle := aleph0_le_continuum.trans (cantor 𝔠).le
  exact h.trans (mul_le_of_le hle hle (ciSup_le' hcard))

/-- The countable-dimensional bound under T₀ separation. -/
theorem dimensional_t0 [T0Space X] : #X ≤ 2 ^ 𝔠 :=
  dimensional_of_countable_classes fun x ↦ (countable_singleton x).mono
    fun y hy ↦ (show Inseparable y x from hy).eq

/-- The countable-dimensional bound under an abelian homeomorphism group. -/
theorem dimensional_abelian [AbelianHomeomorphismGroup X] : #X ≤ 2 ^ 𝔠 :=
  dimensional_of_countable_classes NetworkMultiplicity.abelian

/-- The countable-dimensional bound under countably many homeomorphisms. -/
theorem dimensional_countable [CountableHomeomorphismGroup X] : #X ≤ 2 ^ 𝔠 :=
  dimensional_of_countable_classes NetworkMultiplicity.countable

/-- The countable-dimensional bound under a torsion homeomorphism group. -/
theorem dimensional_torsion [TorsionHomeomorphismGroup X] : #X ≤ 2 ^ 𝔠 :=
  dimensional_of_countable_classes NetworkMultiplicity.torsion

/-- The countable-dimensional bound in the absence of injective convergent sequences. -/
theorem dimensional_sequence (hs : ¬ HasNontrivialConvergentSequence X) : #X ≤ 2 ^ 𝔠 :=
  dimensional_of_countable_classes (NetworkMultiplicity.sequence hs)

/-- The countable-dimensional bound under a countable dispersion set. -/
theorem dimensional_dispersion [HasCountableDispersionSet X] : #X ≤ 2 ^ 𝔠 :=
  dimensional_of_countable_classes NetworkMultiplicity.dispersion

end TopologyByExample.SpreadDimension
