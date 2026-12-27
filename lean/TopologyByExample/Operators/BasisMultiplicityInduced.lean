/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicityDiscrete
public import TopologyByExample.Operators.IndiscreteBlowUps
import TopologyByExample.Operators.ProductTransfers

/-!
# Indistinguishable points and bounded bases

Surjective inducing maps preserve and reflect all the basis conditions.
In particular, all eight are properties of the Kolmogorov quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BasisMultiplicity

universe u v

variable {X : Type u} [TopologicalSpace X] {Y : Type v} [TopologicalSpace Y]

/-- The paired implications for each of the eight multiplicity conditions. -/
def Agree (X : Type u) [TopologicalSpace X] (Y : Type v) [TopologicalSpace Y] : Prop :=
  (HasPointCountableBase X → HasPointCountableBase Y) ∧
  (HasPointCountableBase Y → HasPointCountableBase X) ∧
  (HasPointFiniteBase X → HasPointFiniteBase Y) ∧
  (HasPointFiniteBase Y → HasPointFiniteBase X) ∧
  (HasLocallyCountableBase X → HasLocallyCountableBase Y) ∧
  (HasLocallyCountableBase Y → HasLocallyCountableBase X) ∧
  (HasLocallyFiniteBase X → HasLocallyFiniteBase Y) ∧
  (HasLocallyFiniteBase Y → HasLocallyFiniteBase X) ∧
  (SigmaDiscreteBase X → SigmaDiscreteBase Y) ∧
  (SigmaDiscreteBase Y → SigmaDiscreteBase X) ∧
  (HasSigmaDisjointBase X → HasSigmaDisjointBase Y) ∧
  (HasSigmaDisjointBase Y → HasSigmaDisjointBase X) ∧
  (HasSigmaPointFiniteBase X → HasSigmaPointFiniteBase Y) ∧
  (HasSigmaPointFiniteBase Y → HasSigmaPointFiniteBase X) ∧
  (HasSigmaLocallyCountableBase X → HasSigmaLocallyCountableBase Y) ∧
  (HasSigmaLocallyCountableBase Y → HasSigmaLocallyCountableBase X)

/-- All eight conditions are determined by an arbitrary surjective inducing image. -/
theorem agree {f : X → Y} (hf : Topology.IsInducing f) (hs : Function.Surjective f) :
    Agree X Y := by
  simp only [Agree, pointCountable, pointFinite, locallyCountable, locallyFinite, sigmaDiscrete,
    sigmaDisjoint, sigmaPointFinite, sigmaLocallyCountable, induced_iff hf hs, imp_self, and_self]

/-- Indiscrete products do not change the existence of bases of bounded multiplicity. -/
theorem indiscrete_prod {I : Type v} [TopologicalSpace I] [IndiscreteTopology I] [Nonempty I] :
    Agree (X × I) X :=
  agree isInducing_fst_of_indiscreteTopology Prod.fst_surjective

/-- Duplicating one point does not affect the existence of the bases. -/
theorem single : Agree (SinglePointBlowUp X) X :=
  agree SinglePointBlowUp.isInducing_retract SinglePointBlowUp.retract_surjective

/-- Inserting a family of duplicates does not affect these conditions. -/
theorem single_by {I : Type u} : Agree (SinglePointBlowUpBy X I) X :=
  agree SinglePointBlowUpBy.isInducing_retract SinglePointBlowUpBy.retract_surjective

/-- The universal comparison with the Kolmogorov quotient. -/
theorem quotient_iff {ι : Type*} {t : Test} {b : Bound} :
    HasBase ι t b (SeparationQuotient X) ↔ HasBase ι t b X :=
  (induced_iff SeparationQuotient.isInducing_mk SeparationQuotient.surjective_mk).symm

/-- Point-countable bases pass to and from the Kolmogorov quotient. -/
theorem quotient_pointCountable :
    HasPointCountableBase (SeparationQuotient X) ↔ HasPointCountableBase X := by
  simp only [pointCountable, quotient_iff]

/-- Point-finite bases pass to and from the Kolmogorov quotient. -/
theorem quotient_pointFinite :
    HasPointFiniteBase (SeparationQuotient X) ↔ HasPointFiniteBase X := by
  simp only [pointFinite, quotient_iff]

/-- Locally countable bases pass to and from the Kolmogorov quotient. -/
theorem quotient_locallyCountable :
    HasLocallyCountableBase (SeparationQuotient X) ↔ HasLocallyCountableBase X := by
  simp only [locallyCountable, quotient_iff]

/-- Locally finite bases pass to and from the Kolmogorov quotient. -/
theorem quotient_locallyFinite :
    HasLocallyFiniteBase (SeparationQuotient X) ↔ HasLocallyFiniteBase X := by
  simp only [locallyFinite, quotient_iff]

/-- σ-discrete bases pass to and from the Kolmogorov quotient. -/
theorem quotient_sigmaDiscrete :
    SigmaDiscreteBase (SeparationQuotient X) ↔ SigmaDiscreteBase X := by
  simp only [sigmaDiscrete, quotient_iff]

/-- σ-disjoint bases pass to and from the Kolmogorov quotient. -/
theorem quotient_sigmaDisjoint :
    HasSigmaDisjointBase (SeparationQuotient X) ↔ HasSigmaDisjointBase X := by
  simp only [sigmaDisjoint, quotient_iff]

/-- σ-point-finite bases pass to and from the Kolmogorov quotient. -/
theorem quotient_sigmaPointFinite :
    HasSigmaPointFiniteBase (SeparationQuotient X) ↔ HasSigmaPointFiniteBase X := by
  simp only [sigmaPointFinite, quotient_iff]

/-- σ-locally countable bases pass to and from the Kolmogorov quotient. -/
theorem quotient_sigmaLocallyCountable :
    HasSigmaLocallyCountableBase (SeparationQuotient X) ↔ HasSigmaLocallyCountableBase X := by
  simp only [sigmaLocallyCountable, quotient_iff]

end TopologyByExample.BasisMultiplicity
