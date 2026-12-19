/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KolmogorovQuotient
public import TopologyByExample.Theorems.FibreRecognition
public import TopologyByExample.Theorems.ClosedPointCompactness
import all TopologyByExample.Theorems.NetworkMultiplicity
import Mathlib.Tactic.TypeStar

/-!
# Pseudonormality and the Kolmogorov quotient

The Kolmogorov quotient reflects pseudonormality, and preserves it when all fibres
are countable. This lets us apply the closed-point retraction theorems on the quotient,
where compact point closures have closed points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

open RadialMore

variable {X : Type*} [TopologicalSpace X]

namespace KolmogorovQuotient

/-- Closed fibres are unions of indistinguishability classes, so σ-connectedness
can be checked on the Kolmogorov quotient. -/
theorem sigmaConnected_iff : SigmaConnected (SeparationQuotient X) ↔ SigmaConnected X := by
  constructor
  · intro h
    refine ⟨fun f hf x y ↦ ?_⟩
    have same (z : X) : f (mkSection (SeparationQuotient.mk z)) = f z :=
      ((SeparationQuotient.mk_eq_mk.mp (mk_mkSection (SeparationQuotient.mk z))).mem_closed_iff
        (hf (f z))).mpr rfl
    exact (same x).symm.trans ((h.out (f ∘ mkSection)
      (fun n ↦ (hf n).preimage continuous_mkSection) _ _).trans (same y))
  intro h
  refine ⟨fun f hf x y ↦ ?_⟩
  obtain ⟨a, rfl⟩ := SeparationQuotient.surjective_mk x
  obtain ⟨b, rfl⟩ := SeparationQuotient.surjective_mk y
  exact h.out (f ∘ SeparationQuotient.mk)
    (fun n ↦ (hf n).preimage SeparationQuotient.continuous_mk) a b

/-- Pseudonormality of the quotient always gives pseudonormality of the original space. -/
theorem pseudonormal_reflected (h : PseudonormalSpace (SeparationQuotient X)) :
    PseudonormalSpace X := by
  refine ⟨fun s t hc hs ht hd ↦ ?_⟩
  have he : Disjoint (SeparationQuotient.mk '' s) (SeparationQuotient.mk '' t) := by
    apply disjoint_left.mpr
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, hyx⟩
    exact disjoint_left.mp hd (((SeparationQuotient.mk_eq_mk.mp hyx).mem_closed_iff hs).mpr hx) hy
  obtain ⟨U, V, hu, hv, hsu, htv, huv⟩ := h.out (hc.image _)
    (SeparationQuotient.isClosedMap_mk _ hs) (SeparationQuotient.isClosedMap_mk _ ht) he
  exact ⟨_, _, hu.preimage SeparationQuotient.continuous_mk,
    hv.preimage SeparationQuotient.continuous_mk, image_subset_iff.mp hsu,
    image_subset_iff.mp htv, huv.preimage _⟩

/-- Countable fibres ensure the countable side of a separation problem remains
countable on pulling back to the original space. -/
theorem pseudonormal_of_countable_fibres [PseudonormalSpace X]
    (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) :
    PseudonormalSpace (SeparationQuotient X) := by
  refine ⟨fun s t hc hs ht hd ↦ ?_⟩
  have hf' (z : SeparationQuotient X) :
      (SeparationQuotient.mk ⁻¹' {z}).Countable := by
    obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
    exact (hf x).mono fun _ hy ↦ SeparationQuotient.mk_eq_mk.mp hy
  have hsc : (SeparationQuotient.mk ⁻¹' s).Countable := by
    refine (hc.biUnion fun z _ ↦ hf' z).mono fun x hx ↦ ?_
    exact mem_iUnion₂.mpr ⟨SeparationQuotient.mk x, hx, rfl⟩
  obtain ⟨U, V, hu, hv, hsu, htv, huv⟩ := PseudonormalSpace.out hsc
    (hs.preimage SeparationQuotient.continuous_mk) (ht.preimage SeparationQuotient.continuous_mk)
    (hd.preimage _)
  refine ⟨_, _, hu.preimage continuous_mkSection, hv.preimage continuous_mkSection,
    fun z hz ↦ hsu ?_, fun z hz ↦ htv ?_, huv.preimage _⟩
  · exact show SeparationQuotient.mk (mkSection z) ∈ s by rwa [mk_mkSection]
  · exact show SeparationQuotient.mk (mkSection z) ∈ t by rwa [mk_mkSection]

/-- Reflection and six sufficient conditions for passing pseudonormality to the quotient. -/
theorem pseudonormal_clauses :
    (PseudonormalSpace (SeparationQuotient X) → PseudonormalSpace X) ∧
    (PseudonormalSpace X → CountableHomeomorphismGroup X →
      PseudonormalSpace (SeparationQuotient X)) ∧
    (PseudonormalSpace X → AbelianHomeomorphismGroup X →
      PseudonormalSpace (SeparationQuotient X)) ∧
    (PseudonormalSpace X → TorsionHomeomorphismGroup X →
      PseudonormalSpace (SeparationQuotient X)) ∧
    (PseudonormalSpace X → LocallyCountableSpace X → PseudonormalSpace (SeparationQuotient X)) ∧
    (PseudonormalSpace X → HasCountableDispersionSet X →
      PseudonormalSpace (SeparationQuotient X)) ∧
    (PseudonormalSpace X → HasNontrivialConvergentSequence X ∨
      PseudonormalSpace (SeparationQuotient X)) :=
  ⟨pseudonormal_reflected,
    fun _ _ ↦ pseudonormal_of_countable_fibres NetworkMultiplicity.countable,
    fun _ _ ↦ pseudonormal_of_countable_fibres NetworkMultiplicity.abelian,
    fun _ _ ↦ pseudonormal_of_countable_fibres NetworkMultiplicity.torsion,
    fun _ _ ↦ pseudonormal_of_countable_fibres FibreRecognition.countable_fibre,
    fun _ _ ↦ pseudonormal_of_countable_fibres NetworkMultiplicity.dispersion,
    fun _ ↦ or_iff_not_imp_left.mpr fun h ↦
      pseudonormal_of_countable_fibres (NetworkMultiplicity.sequence h)⟩

end KolmogorovQuotient

namespace QuotientPseudoNormal

open KolmogorovQuotient

variable [PseudonormalSpace X] [LocallyRelativelyCompactSpace X]

/-- Apply the compactness test to the T₀ quotient and reflect compactness. -/
theorem compact [PseudocompactSpace X] [MetacompactSpace X]
    (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) : CompactSpace X := by
  have := pseudonormal_of_countable_fibres hf
  have : LocallyRelativelyCompactSpace (SeparationQuotient X) :=
    KolmogorovQuotient.locallyRelativelyCompactSpace_iff.mpr inferInstance
  have : PseudocompactSpace (SeparationQuotient X) :=
    KolmogorovQuotient.pseudocompactSpace_iff.mpr inferInstance
  have : MetacompactSpace (SeparationQuotient X) :=
    KolmogorovQuotient.metacompactSpace_iff.mpr inferInstance
  exact KolmogorovQuotient.compactSpace_iff.mp ClosedPointRetraction.compact_of_t0_pseudonormal

/-- Apply the countable compactness test to the T₀ quotient. -/
theorem countablyCompact [PseudocompactSpace X] [CountablyParacompactSpace X]
    (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) : CountablyCompactSpace X := by
  have := pseudonormal_of_countable_fibres hf
  have : LocallyRelativelyCompactSpace (SeparationQuotient X) :=
    KolmogorovQuotient.locallyRelativelyCompactSpace_iff.mpr inferInstance
  have : PseudocompactSpace (SeparationQuotient X) :=
    KolmogorovQuotient.pseudocompactSpace_iff.mpr inferInstance
  have : CountablyParacompactSpace (SeparationQuotient X) :=
    KolmogorovQuotient.countablyParacompactSpace_iff.mpr inferInstance
  exact KolmogorovQuotient.countablyCompactSpace_iff.mp
    ClosedPointRetraction.countablyCompact_of_t0_pseudonormal

/-- Connectedness and local connectedness exclude nontrivial countable closed partitions. -/
theorem sigma [PreconnectedSpace X] [LocallyConnectedSpace X]
    (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) : SigmaConnected X := by
  have := pseudonormal_of_countable_fibres hf
  have : LocallyRelativelyCompactSpace (SeparationQuotient X) :=
    KolmogorovQuotient.locallyRelativelyCompactSpace_iff.mpr inferInstance
  have : PreconnectedSpace (SeparationQuotient X) :=
    KolmogorovQuotient.preconnectedSpace_iff.mpr inferInstance
  have : LocallyConnectedSpace (SeparationQuotient X) :=
    KolmogorovQuotient.locallyConnectedSpace_iff.mpr inferInstance
  exact sigmaConnected_iff.mp ClosedPointRetraction.sigma_of_t0_pseudonormal

section Compact

variable [PseudocompactSpace X] [MetacompactSpace X]

/-- Compactness for a countable homeomorphism group. -/
theorem compact_countable [CountableHomeomorphismGroup X] : CompactSpace X :=
  compact NetworkMultiplicity.countable

/-- Compactness for an abelian homeomorphism group. -/
theorem compact_abelian [AbelianHomeomorphismGroup X] : CompactSpace X :=
  compact NetworkMultiplicity.abelian

/-- Compactness for a torsion homeomorphism group. -/
theorem compact_torsion [TorsionHomeomorphismGroup X] : CompactSpace X :=
  compact NetworkMultiplicity.torsion

/-- Compactness under local countability. -/
theorem compact_local [LocallyCountableSpace X] : CompactSpace X :=
  compact FibreRecognition.countable_fibre

/-- Compactness with a countable dispersion set. -/
theorem compact_dispersion [HasCountableDispersionSet X] : CompactSpace X :=
  compact NetworkMultiplicity.dispersion

/-- Compactness without injective convergent sequences. -/
theorem compact_sequence (h : ¬HasNontrivialConvergentSequence X) : CompactSpace X :=
  compact (NetworkMultiplicity.sequence h)

end Compact

section CountablyCompact

variable [PseudocompactSpace X] [CountablyParacompactSpace X]

/-- Countable compactness for a countable homeomorphism group. -/
theorem countablyCompact_countable [CountableHomeomorphismGroup X] : CountablyCompactSpace X :=
  countablyCompact NetworkMultiplicity.countable

/-- Countable compactness for an abelian homeomorphism group. -/
theorem countablyCompact_abelian [AbelianHomeomorphismGroup X] : CountablyCompactSpace X :=
  countablyCompact NetworkMultiplicity.abelian

/-- Countable compactness for a torsion homeomorphism group. -/
theorem countablyCompact_torsion [TorsionHomeomorphismGroup X] : CountablyCompactSpace X :=
  countablyCompact NetworkMultiplicity.torsion

/-- Countable compactness under local countability. -/
theorem countablyCompact_local [LocallyCountableSpace X] : CountablyCompactSpace X :=
  countablyCompact FibreRecognition.countable_fibre

/-- Countable compactness with a countable dispersion set. -/
theorem countablyCompact_dispersion [HasCountableDispersionSet X] : CountablyCompactSpace X :=
  countablyCompact NetworkMultiplicity.dispersion

/-- Countable compactness without injective convergent sequences. -/
theorem countablyCompact_sequence (h : ¬HasNontrivialConvergentSequence X) :
    CountablyCompactSpace X :=
  countablyCompact (NetworkMultiplicity.sequence h)

end CountablyCompact

section SigmaConnected

variable [PreconnectedSpace X] [LocallyConnectedSpace X]

/-- σ-connectedness for a countable homeomorphism group. -/
theorem sigma_countable [CountableHomeomorphismGroup X] : SigmaConnected X :=
  sigma NetworkMultiplicity.countable

/-- σ-connectedness for an abelian homeomorphism group. -/
theorem sigma_abelian [AbelianHomeomorphismGroup X] : SigmaConnected X :=
  sigma NetworkMultiplicity.abelian

/-- σ-connectedness for a torsion homeomorphism group. -/
theorem sigma_torsion [TorsionHomeomorphismGroup X] : SigmaConnected X :=
  sigma NetworkMultiplicity.torsion

/-- σ-connectedness under local countability. -/
theorem sigma_local [LocallyCountableSpace X] : SigmaConnected X :=
  sigma FibreRecognition.countable_fibre

/-- σ-connectedness with a countable dispersion set. -/
theorem sigma_dispersion [HasCountableDispersionSet X] : SigmaConnected X :=
  sigma NetworkMultiplicity.dispersion

/-- σ-connectedness without injective convergent sequences. -/
theorem sigma_sequence (h : ¬HasNontrivialConvergentSequence X) : SigmaConnected X :=
  sigma (NetworkMultiplicity.sequence h)

end SigmaConnected

end QuotientPseudoNormal

end TopologyByExample
