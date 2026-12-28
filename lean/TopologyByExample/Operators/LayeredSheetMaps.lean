/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CountableSheets
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.ProjectiveProperties
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Cardinals.OpenAlgebras
import TopologyByExample.Cardinals.ClopenRectangles
import TopologyByExample.Cardinals.CompactOpenCounts
import TopologyByExample.Theorems.FactorTransfers
import TopologyByExample.Theorems.LeafBundle002
import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.ProjectiveCompactFactor

/-!
# Regular targets of maps out of sheets

A refinement by a codense ideal leaves the maps to regular targets
unchanged. This applies to all the separable metrizable images and
to real functions witnessing cozero complements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

namespace IdealRefinement.Codense

variable {X : Type*} [TopologicalSpace X] {J : Order.Ideal (Set X)}

/-- Codense refinements preserve all projective properties. -/
theorem projectively (hJ : Codense J) {R : ∀ Y : Type, [TopologicalSpace Y] → Prop}
    (h : Projectively R X) : Projectively R (IdealRefinement J) := by
  intro Y _ _ _ f hf hs
  exact h Y _ (hJ.continuous_of_regularSpace hf) (hs.comp toBase.symm.surjective)

/-- Cozero complementation of a codense refinement implies it on the original space. -/
theorem cozeroComplemented (hJ : Codense J) (h : CozeroComplementedSpace (IdealRefinement J)) :
    CozeroComplementedSpace X := by
  refine ⟨fun U hu ↦ ?_⟩
  obtain ⟨V, hv, hd, hc⟩ := h.out _ (hu.preimage continuous_toBase)
  refine ⟨toBase.symm ⁻¹' V, ?_, disjoint_left.mpr ?_, ?_⟩
  · obtain ⟨f, hf, he⟩ := hv
    refine ⟨_, hJ.continuous_of_regularSpace hf, ?_⟩
    rw [preimage_comp, he, preimage_compl]
  · intro x hxU hxV
    exact disjoint_left.mp hd hxU hxV
  · intro x
    have hd' := hc (toBase.symm x)
    rw [hJ.closure_eq ((hu.isOpen.preimage continuous_toBase).union hv.isOpen)] at hd'
    exact hd'

/-- Countability of the clopen algebra passes to the refinement. -/
theorem countablyManyClopens (hJ : Codense J) [CountablyManyClopenSets X] :
    CountablyManyClopenSets (IdealRefinement J) := by
  let f : {W : Set (IdealRefinement J) | IsClopen W} → {U : Set X | IsClopen U} :=
    fun W ↦ ⟨_, hJ.isClopen W.property⟩
  exact Injective.countable (f := f) fun _ _ h ↦ Subtype.ext
    (preimage_injective.mpr toBase.symm.surjective (congrArg Subtype.val h))

private theorem submetric {Y : Type*} [TopologicalSpace Y] {f : X → Y}
    [MetrizableSpace Y] (hf : Continuous f) (hi : Injective f) : SubmetrizableSpace X := by
  refine ⟨_, continuous_iff_le_induced.mp hf, ?_⟩
  let : TopologicalSpace X := induced f inferInstance
  exact (IsEmbedding.induced hi).metrizableSpace

/-- Submetrizability is unchanged by a codense refinement. -/
theorem submetrizable_iff (hJ : Codense J) :
    SubmetrizableSpace (IdealRefinement J) ↔ SubmetrizableSpace X := by
  constructor
  · rintro ⟨τ, hτ, hm⟩
    have hc := @continuous_id_of_le (IdealRefinement J) _ τ hτ
    let := τ
    exact submetric (hJ.continuous_of_regularSpace hc) toBase.symm.injective
  intro h
  have hτ := h.exists_metrizable_le.choose_spec.1
  have hm := h.exists_metrizable_le.choose_spec.2
  refine ⟨h.exists_metrizable_le.choose.induced (toBase (J := J)),
    (continuous_iff_le_induced.mp continuous_toBase).trans (induced_mono hτ), ?_⟩
  exact @IsEmbedding.metrizableSpace (IdealRefinement J) X
    (h.exists_metrizable_le.choose.induced toBase) h.exists_metrizable_le.choose hm toBase
    (@IsEmbedding.mk (IdealRefinement J) X
      (h.exists_metrizable_le.choose.induced toBase) h.exists_metrizable_le.choose toBase
      (@IsInducing.induced (IdealRefinement J) X h.exists_metrizable_le.choose toBase)
      toBase.injective)

end IdealRefinement.Codense

namespace Sheet

universe u

variable {X : Type u} {P : Type*} [TopologicalSpace X] [TopologicalSpace P] [LayeredFactor P]
  {b : Bool}

/-- A separable factor permits projecting cozero complements to the original space. -/
theorem cozeroComplemented [Nonempty P] [SeparableSpace P]
    (h : CozeroComplementedSpace (Sheet X P b)) : CozeroComplementedSpace X :=
  (codense.cozeroComplemented h).fst

/-- A nonempty metrizable factor preserves and reflects submetrizability. -/
theorem submetric_iff [Nonempty P] [MetrizableSpace P] :
    SubmetrizableSpace (Sheet X P b) ↔ SubmetrizableSpace X := by
  rw [codense.submetrizable_iff]
  exact ⟨fun _ ↦ Factors.submetrizable (isEmbedding_prodMkLeft (Classical.arbitrary P)),
    fun _ ↦ Factors.Product.submetric⟩

/-- Countability of the clopen algebra is unchanged over a compact second countable factor. -/
theorem countablyManyClopens_iff {Q : Type} [TopologicalSpace Q] [LayeredFactor Q]
    [Nonempty Q] [CompactSpace Q] [SecondCountableTopology Q] :
    CountablyManyClopenSets (Sheet X Q b) ↔ CountablyManyClopenSets X := by
  refine ⟨fun _ ↦ CountablyManyClopenSets.image
    (continuous_fst (P := Q) (b := b)) surjective_fst, fun _ ↦ ?_⟩
  let e : ULift.{u} Q ≃ₜ Q := Homeomorph.ulift
  have : SecondCountableTopology (ULift.{u} Q) := e.isEmbedding.secondCountableTopology
  have : CountableKNetwork (ULift.{u} Q) := CountableKNetwork.of_secondCountable
  have : CompactSpace (ULift.{u} Q) := e.symm.compactSpace
  have : CountablyManyClopenSets (ULift.{u} Q) := Cardinals.countablyManyClopenSets_of_compact
  have : CountablyManyClopenSets (X × ULift.{u} Q) := Cardinals.countable_clopens_prod
  let f := (Homeomorph.refl X).prodCongr e
  have := CountablyManyClopenSets.image f.continuous f.surjective
  exact codense.countablyManyClopens

variable [Nonempty P] [CompactSpace P]

/-- Projective σ-compactness is unchanged. -/
theorem projectivelySigmaCompact_iff :
    ProjectivelySigmaCompact (Sheet X P b) ↔ ProjectivelySigmaCompact X :=
  ⟨fun h ↦ h.image continuous_fst surjective_fst,
    fun h ↦ codense.projectively (ProjectivelySigmaCompact.prod_sigmaCompact h)⟩

/-- The projective Menger property is unchanged. -/
theorem projectivelyMenger_iff : ProjectivelyMenger (Sheet X P b) ↔ ProjectivelyMenger X :=
  ⟨fun h ↦ h.image continuous_fst surjective_fst,
    fun h ↦ codense.projectively (ProjectivelyMenger.prod_sigmaCompact h)⟩

/-- The projective Hurewicz property is unchanged. -/
theorem projectivelyHurewicz_iff :
    ProjectivelyHurewicz (Sheet X P b) ↔ ProjectivelyHurewicz X :=
  ⟨fun h ↦ h.image continuous_fst surjective_fst,
    fun h ↦ codense.projectively (ProjectivelyHurewicz.prod_sigmaCompact h)⟩

end Sheet

end TopologyByExample
