/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Sheets.Base
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.DimensionPairs
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Covers and cozero sets for countably many sheets

Every open set contains the full fibres over its original points. This allows
open refinements and compact covers to be lifted from the original space.
Cozero sets are themselves unions of fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Sheets

open Space

variable (A : FibreChain.Data)

private theorem base_dimensions :
    DimAtMostOneSpace A.carrier ∧ CountableDimensionalSpace A.carrier := by
  let n : A.carrier → ℕ := fun _ ↦ 0
  let e : A.carrier ≃ₜ FibreChain.Space n := {
    toFun := FibreChain.bottom n
    invFun := FibreChain.Space.base
    left_inv := fun _ ↦ rfl
    right_inv := by
      rintro ⟨x, i⟩
      obtain rfl : i = 0 := Fin.eq_zero i
      rfl
    continuous_toFun := FibreChain.continuous_bottom
    continuous_invFun := FibreChain.continuous_base }
  obtain ⟨hf, hc⟩ := FibreChain.dimensions_of_dispersion n
  exact ⟨(Homeomorph.dimAtMostOneSpace_iff e).mpr hf,
    (Homeomorph.countableDimensionalSpace_iff e).mpr hc⟩

/-- Shrinking the cover on the original points suffices for a finite
covering dimension bound. -/
theorem finiteDimensional : FiniteDimensionalSpace (Space A) := by
  refine ⟨1, ?_⟩
  intro m U ho hc
  obtain ⟨V, hv, hs, hcover, horder⟩ := (base_dimensions A).1.out m (fun i ↦ old ⁻¹' U i)
    (fun i ↦ (ho i).preimage (oldEmbedding A).continuous)
    (by rw [← preimage_iUnion, hc, preimage_univ])
  refine ⟨fun i ↦ p ⁻¹' V i, fun i ↦ (hv i).preimage (continuous_p A),
    fun i z hz ↦ (specializes_old z).mem_open (ho i) (hs i hz), ?_, fun z ↦ horder (p z)⟩
  rw [← preimage_iUnion, hcover, preimage_univ]

/-- The original space and every sheet are countable-dimensional, and
there are only countably many of them. -/
theorem countableDimensional : CountableDimensionalSpace (Space A) := by
  have : CountableDimensionalSpace A.carrier := (base_dimensions A).2
  let D : Option (Label A) → Set (Space A)
    | none => range old
    | some i => range (copy i)
  obtain ⟨e, he⟩ := exists_surjective_nat (Option (Label A))
  refine CountableDimensionalSpace.of_cover (D ∘ e) ?_ ?_
  · rintro (x | ⟨i, x⟩) _
    · obtain ⟨n, hn⟩ := he none
      exact mem_iUnion.mpr ⟨n, by rw [Function.comp_apply, hn]; exact mem_range_self x⟩
    · obtain ⟨n, hn⟩ := he (some i)
      exact mem_iUnion.mpr ⟨n, by rw [Function.comp_apply, hn]; exact mem_range_self x⟩
  · intro n
    rw [Function.comp_apply]
    cases e n with
    | none =>
      exact (Homeomorph.countableDimensionalSpace_iff
        (oldEmbedding A).isEmbedding.toHomeomorph).mp inferInstance
    | some i =>
      have : CountableDimensionalSpace (dom i) :=
        PolishSpaces.countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal
      exact (Homeomorph.countableDimensionalSpace_iff
        (copyEmbedding i).isEmbedding.toHomeomorph).mp inferInstance

private theorem compact_fibres {K : Set A.carrier} (hk : IsCompact K) :
    IsCompact (p ⁻¹' K : Set (Space A)) := by
  refine isCompact_of_finite_subcover fun U hu hcov ↦ ?_
  have hs : old '' K ⊆ p ⁻¹' K := by
    rintro _ ⟨x, hx, rfl⟩
    exact hx
  obtain ⟨F, hf⟩ := (hk.image (oldEmbedding A).continuous).elim_finite_subcover
    U hu (hs.trans hcov)
  refine ⟨F, fun z hz ↦ (specializes_old z).mem_open
    (isOpen_biUnion fun i _ ↦ hu i) (hf ?_)⟩
  exact mem_image_of_mem old hz

/-- A countable compact cover lifts to the union of all sheets and the base. -/
theorem sigmaCompact : SigmaCompactSpace (Space A) := by
  obtain ⟨K, hk, hcover⟩ := SigmaCompactSpace.exists_compact_covering (X := A.carrier)
  refine ⟨fun i ↦ p ⁻¹' K i, fun i ↦ compact_fibres A (hk i), ?_⟩
  rw [← preimage_iUnion, hcover, preimage_univ]

/-- Lift a locally finite open refinement on the original points. -/
theorem paracompact : ParacompactSpace (Space A) := by
  constructor
  intro ι U ho hc
  obtain ⟨V, hv, hcover, hlf, hs⟩ := precise_refinement (fun i ↦ old ⁻¹' U i)
    (fun i ↦ (ho i).preimage (oldEmbedding A).continuous)
    (by rw [← preimage_iUnion, hc, preimage_univ])
  refine ⟨ι, fun i ↦ p ⁻¹' V i, fun i ↦ (hv i).preimage (continuous_p A), ?_,
    hlf.preimage_continuous (continuous_p A),
    fun i ↦ ⟨i, fun z hz ↦ (specializes_old z).mem_open (ho i) (hs i hz)⟩⟩
  rw [← preimage_iUnion, hcover, preimage_univ]

/-- Every cozero set and a cozero complement are pulled back from the base. -/
theorem cozero : CozeroComplementedSpace (Space A) := by
  have : CozeroComplementedSpace A.carrier :=
    completelyRegular_ccc_cozeroComplemented countableChainCondition_of_separableSpace
  constructor
  intro U hu
  have hb := hu.preimage (oldEmbedding A).continuous
  have he : U = p ⁻¹' (old ⁻¹' U) := by
    obtain ⟨f, hf, h⟩ := hu
    apply compl_injective
    rw [← preimage_compl, ← preimage_compl, ← h]
    ext z
    change f z = 0 ↔ f (old (p z)) = 0
    rw [((specializes_old z).map hf).eq]
  obtain ⟨V, hv, hd, hden⟩ := CozeroComplementedSpace.out _ hb
  refine ⟨p ⁻¹' V, hv.preimage (continuous_p A), ?_, ?_⟩
  · rw [he]
    exact hd.preimage p
  rw [he, ← preimage_union]
  exact hden.preimage (open_p A)

end TopologyByExample.Sheets
