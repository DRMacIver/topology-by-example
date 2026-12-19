/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KolmogorovQuotient
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.PseudonormalR0
import TopologyByExample.Theorems.Category
import all TopologyByExample.Theorems.NetworkMultiplicity
import TopologyByExample.Theorems.SparseTwin047

/-!
# Separation in coherent and pseudonormal R₀ spaces

Well-filteredness and the Baire property are invariant under the Kolmogorov quotient.
This lets us apply Hausdorff separation results to the quotient of a coherent R₀ space.
For pseudonormality we bound the indistinguishability classes directly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace KolmogorovQuotient

/-- The Kolmogorov quotient preserves and reflects well-filteredness. -/
theorem wellFilteredSpace_iff : WellFilteredSpace (SeparationQuotient X) ↔ WellFilteredSpace X := by
  let q : X → SeparationQuotient X := SeparationQuotient.mk
  constructor
  · intro h
    constructor
    intro F hn hd hc U ho hs
    have hdir : DirectedOn (· ⊇ ·) (Set.image q '' F) := by
      rintro _ ⟨A, ha, rfl⟩ _ ⟨B, hb, rfl⟩
      obtain ⟨C, hm, hca, hcb⟩ := hd _ ha _ hb
      exact ⟨_, mem_image_of_mem _ hm, image_mono hca, image_mono hcb⟩
    have hcompact : ∀ K ∈ Set.image q '' F, IsCompact K ∧ IsSaturated K := by
      rintro _ ⟨K, hk, rfl⟩
      obtain ⟨hK, hS⟩ := hc K hk
      refine ⟨isCompact_image_mk_iff.mpr hK, isSaturated_preimage_mk_iff.mp ?_⟩
      rwa [preimage_image_mk_of_isSaturated hS]
    have hinter : ⋂₀ (Set.image q '' F) ⊆ q '' U := by
      intro z hz
      obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
      refine mem_image_of_mem _ (hs ?_)
      intro K hk
      have hx : x ∈ q ⁻¹' (q '' K) := hz _ (mem_image_of_mem _ hk)
      exact (preimage_image_mk_of_isSaturated (hc _ hk).2).subset hx
    obtain ⟨_, ⟨K, hk, rfl⟩, hKU⟩ := h.exists_subset_of_sInter_subset _ (hn.image _)
      hdir hcompact _ (SeparationQuotient.isOpenMap_mk _ ho) hinter
    exact ⟨K, hk, fun _ hx ↦
      (SeparationQuotient.preimage_image_mk_open ho).subset (hKU (mem_image_of_mem q hx))⟩
  · intro h
    constructor
    intro F hn hd hc U ho hs
    have hdir : DirectedOn (· ⊇ ·) (Set.preimage q '' F) := by
      rintro _ ⟨A, ha, rfl⟩ _ ⟨B, hb, rfl⟩
      obtain ⟨C, hm, hca, hcb⟩ := hd _ ha _ hb
      exact ⟨_, mem_image_of_mem _ hm, preimage_mono hca, preimage_mono hcb⟩
    have hcompact : ∀ K ∈ Set.preimage q '' F, IsCompact K ∧ IsSaturated K := by
      rintro _ ⟨K, hk, rfl⟩
      exact ⟨isCompact_preimage_mk_iff.mpr (hc K hk).1,
        isSaturated_preimage_mk_iff.mpr (hc K hk).2⟩
    have hinter : ⋂₀ (Set.preimage q '' F) ⊆ q ⁻¹' U :=
      fun _ hx ↦ hs fun _ hk ↦ hx _ (mem_image_of_mem _ hk)
    obtain ⟨_, ⟨K, hk, rfl⟩, hKU⟩ := h.exists_subset_of_sInter_subset _ (hn.image _)
      hdir hcompact _ (ho.preimage SeparationQuotient.continuous_mk) hinter
    refine ⟨K, hk, fun z hz ↦ ?_⟩
    obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
    exact hKU hz

/-- The quotient map induces a bijection on open sets which preserves dense open sets. -/
theorem baireSpace_iff : BaireSpace (SeparationQuotient X) ↔ BaireSpace X := by
  constructor
  · intro h
    refine baireSpace_of_continuous_of_surjective SeparationQuotient.continuous_mk
      SeparationQuotient.surjective_mk fun U ho hn ↦ ?_
    exact ⟨_, SeparationQuotient.isOpenMap_mk _ ho, hn.image _,
      (SeparationQuotient.preimage_image_mk_open ho).subset⟩
  · intro h
    exact baireSpace_of_isInducing_of_denseRange SeparationQuotient.isInducing_mk
      SeparationQuotient.surjective_mk.denseRange

end KolmogorovQuotient

namespace QuotientCoherence

variable [R0Space X]

/-- Well-filteredness and local compactness separate distinct points in the quotient. -/
theorem of_wellFiltered [CoherentSpace X] [WellFilteredSpace X] [LocallyCompactSpace X] :
    R1Space X := by
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  have : CoherentSpace (SeparationQuotient X) :=
    KolmogorovQuotient.coherentSpace_iff.mpr inferInstance
  have : WellFilteredSpace (SeparationQuotient X) :=
    KolmogorovQuotient.wellFilteredSpace_iff.mpr inferInstance
  have : LocallyCompactSpace (SeparationQuotient X) :=
    KolmogorovQuotient.locallyCompactSpace_iff.mpr inferInstance
  exact SeparationQuotient.t2Space_iff.mp
    t2Space_of_t1_of_wellFiltered_of_coherent_of_locallyCompact

/-- First countability and the Baire property also give Hausdorffness of the quotient. -/
theorem of_baire [CoherentSpace X] [FirstCountableTopology X] [BaireSpace X] :
    R1Space X := by
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  have : CoherentSpace (SeparationQuotient X) :=
    KolmogorovQuotient.coherentSpace_iff.mpr inferInstance
  have : FirstCountableTopology (SeparationQuotient X) :=
    KolmogorovQuotient.firstCountableTopology_iff.mpr inferInstance
  have : BaireSpace (SeparationQuotient X) :=
    KolmogorovQuotient.baireSpace_iff.mpr inferInstance
  exact SeparationQuotient.t2Space_iff.mp t2Space_of_t1_firstCountable_coherent_baire

variable [PseudonormalSpace X]

/-- Every neighbourhood contains the whole indistinguishability class of its centre. -/
theorem regular_of_locallyCountable [LocallyCountableSpace X] : RegularSpace X := by
  apply PseudonormalSpace.regular_of_r0_countable_classes
  intro x
  obtain ⟨U, hu, hc⟩ := LocallyCountableSpace.out x
  exact hc.mono fun y hy ↦ mem_of_mem_nhds ((show Inseparable y x from hy).specializes hu)

/-- An infinite indistinguishability class would contain an injective convergent sequence. -/
theorem regular_of_no_sequence (hn : ¬HasNontrivialConvergentSequence X) : RegularSpace X :=
  PseudonormalSpace.regular_of_r0_countable_classes (NetworkMultiplicity.sequence hn)

end QuotientCoherence

end TopologyByExample
