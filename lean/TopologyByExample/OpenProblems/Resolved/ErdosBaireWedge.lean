/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Operators.WedgeBlowUpCovering
import TopologyByExample.Theorems.PolishSpacesSmallStrata
import TopologyByExample.Theorems.PolishSpacesClassic2

/-!
# A totally separated Polish wedge without countable dense homogeneity

Attach Baire space at a point of complete Erdős space where the clopen sets fail to
form a neighbourhood basis. The orbit of the punctured Baire arm is open but not closed.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ErdosBaireWedge

open PolishSpaces WedgeAt

private theorem nowhere {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [T1Space X] [T1Space Y] [NowhereLocallyCompactSpace X] [NowhereLocallyCompactSpace Y]
    (x : X) (y : Y) : NowhereLocallyCompactSpace (WedgeAt X Y x y) := by
  rw [nowhereLocallyCompactSpace_iff_no_compact_nhds]
  rintro z ⟨K, hK, hc⟩
  have hz : z ∈ range inl ∪ range inr := range_inl_union_range_inr.symm.subset (mem_univ z)
  rcases hz with (⟨a, rfl⟩ | ⟨b, rfl⟩)
  · exact (nowhereLocallyCompactSpace_iff_no_compact_nhds.mp inferInstance) a
      ⟨inl ⁻¹' K, continuous_inl.continuousAt.preimage_mem_nhds hK,
        (isClosedEmbedding_inl isClosed_singleton).isCompact_preimage hc⟩
  · exact (nowhereLocallyCompactSpace_iff_no_compact_nhds.mp inferInstance) b
      ⟨inr ⁻¹' K, continuous_inr.continuousAt.preimage_mem_nhds hK,
        (isClosedEmbedding_inr isClosed_singleton).isCompact_preimage hc⟩

private theorem move_joint {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [T1Space X] [T1Space Y] (x : X) (y : Y) (hn : ¬HasIsolatedPoint X)
    [SecondCountableTopology (WedgeAt X Y x y)] [CountableDenseHomogeneousSpace (WedgeAt X Y x y)] :
    ∃ (h : WedgeAt X Y x y ≃ₜ WedgeAt X Y x y) (a : X), a ≠ x ∧ h (inl a) = glue := by
  let A : Set (WedgeAt X Y x y) := inl '' {x}ᶜ
  let U := ⋃ h : WedgeAt X Y x y ≃ₜ WedgeAt X Y x y, h '' A
  have hA : IsOpen A := isOpen_image_inl_of_notMem isClosed_singleton.isOpen_compl
    (by simp)
  have hU : IsClosed U := by
    refine (cdh_secondCountable_invariant_open_isClopen
      (isOpen_iUnion fun h ↦ h.isOpenMap A hA) ?_).isClosed
    intro e
    ext z
    constructor
    · rintro ⟨w, hw, rfl⟩
      obtain ⟨h, a, ha, rfl⟩ := mem_iUnion.mp hw
      exact mem_iUnion.mpr ⟨h.trans e, a, ha, rfl⟩
    · intro hz
      obtain ⟨h, a, ha, rfl⟩ := mem_iUnion.mp hz
      exact ⟨e.symm (h a), mem_iUnion.mpr ⟨h.trans e.symm, a, ha, rfl⟩, e.apply_symm_apply _⟩
  have hsub : A ⊆ U := fun a ha ↦ mem_iUnion.mpr ⟨Homeomorph.refl _, a, ha, rfl⟩
  have hx : x ∈ closure ({x}ᶜ : Set X) := by
    rw [closure_compl, mem_compl_iff]
    intro h
    exact hn ⟨x, (interior_eq_iff_isOpen.mp
      (Subset.antisymm interior_subset (singleton_subset_iff.mpr h)))⟩
  have hg : (glue : WedgeAt X Y x y) ∈ U := by
    apply closure_minimal hsub hU
    unfold A
    rw [closure_image_inl isClosed_singleton]
    exact ⟨x, hx, inl_base⟩
  obtain ⟨h, _, ⟨a, ha, rfl⟩, he⟩ := mem_iUnion.mp hg
  exact ⟨h, a, ha, he⟩

/-- The wedge of Baire space and complete Erdős space at a suitable point answers 11608. -/
public theorem op11608 : FrontierMined.PolishObstructionRowMUA11608 := by
  by_contra hn
  apply CompleteErdos.not_zeroDimensionalSpace
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ↦ IsClopen.isOpen) ?_
  intro y U hy hU
  let x : ℕ → ℕ := 0
  let W := WedgeAt (ℕ → ℕ) CompleteErdos x y
  have : SecondCountableTopology W :=
    (WedgeAt.secondCountableTopology_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, inferInstance⟩
  have : NowhereLocallyCompactSpace (ℕ → ℕ) :=
    piNat_nowhereLocallyCompact (not_compactSpace_iff.mpr inferInstance)
  have : NowhereLocallyCompactSpace CompleteErdos := completeErdos_nowhereLocallyCompact
  have : CountableDenseHomogeneousSpace W := by
    by_contra hc
    exact hn ⟨W, inferInstance,
      (WedgeAt.isCompletelyMetrizableSpace_iff isClosed_singleton isClosed_singleton).mpr
        ⟨inferInstance, inferInstance⟩, inferInstance,
      (WedgeAt.totallySeparatedSpace_iff isClosed_singleton isClosed_singleton).mpr
        ⟨inferInstance, inferInstance⟩, nowhere x y, hc⟩
  obtain ⟨h, a, ha, he⟩ := move_joint x y piNat_not_hasIsolatedPoint
  let f : (ℕ → ℕ) → CompleteErdos := retractRight ∘ h ∘ inl
  have hf : Continuous f := continuous_retractRight.comp (h.continuous.comp continuous_inl)
  have hfa : f a = y := by
    change retractRight (h (inl a)) = y
    rw [he, ← inr_base, retractRight_inr]
  obtain ⟨V, hV, hav, hsub⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
    (show a ∈ (f ⁻¹' U) ∩ {x}ᶜ from ⟨(show f a ∈ U by rwa [hfa]), ha⟩)
    ((hU.preimage hf).inter isClosed_singleton.isOpen_compl)
  have hcl : IsClopen (inl '' V : Set W) :=
    ⟨isClosed_image_inl isClosed_singleton hV.isClosed,
      isOpen_image_inl_of_notMem hV.isOpen (fun hx ↦ (hsub hx).2 rfl)⟩
  refine ⟨inr ⁻¹' (h '' (inl '' V)), ?_,
    ⟨_, ⟨a, hav, rfl⟩, he.trans inr_base.symm⟩, ?_⟩
  · exact (show IsClopen (h '' (inl '' V)) from
      ⟨h.isClosedMap _ hcl.isClosed, h.isOpenMap _ hcl.isOpen⟩).preimage continuous_inr
  rintro z ⟨_, ⟨b, hb, rfl⟩, hz⟩
  have hzb : f b = z := (congrArg retractRight hz).trans (retractRight_inr z)
  exact hzb ▸ (show f b ∈ U from (hsub hb).1)

end TopologyByExample.OpenProblems.Resolved.ErdosBaireWedge
