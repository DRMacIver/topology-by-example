/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.ExtensionHSpace
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.CompactTests

/-!
# Generic points, focal points and testing by compact spaces

A closed embedding pulls the tests for compact coherence back to closed
subspaces of the test domains. For compact generation we can also work
with open subspaces of the test domains, which are locally compact Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

universe u
variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every nonempty open subspace still has a generic point, so is contractible. -/
theorem HasGenericPoint.localContractible [h : HasGenericPoint X] :
    LocalHomotopy.LocalContractible X := by
  obtain ⟨p, hp⟩ := h.out
  intro x U hu
  obtain ⟨V, hsub, ho, hx⟩ := mem_nhds_iff.mp hu
  have hv := (hp x).mem_open ho hx
  have : HasGenericPoint V :=
    ⟨⟨p, hv⟩, fun z ↦ IsInducing.subtypeVal.specializes_iff.mp (hp z.val)⟩
  exact ⟨V, ho.mem_nhds hx, ho, hsub, HasGenericPoint.contractible⟩

/-- A generic point gives a homotopy unit for the constant multiplication. -/
theorem HasGenericPoint.hSpace [h : HasGenericPoint X] : AdmitsHSpaceStructure X :=
  admitsHSpace_of_generic_point h.out.choose h.out.choose_spec

/-- A focal point gives a homotopy unit for the constant multiplication. -/
theorem HasFocalPoint.hSpace [h : HasFocalPoint X] : AdmitsHSpaceStructure X :=
  admitsHSpace_of_specializes h.out.choose h.out.choose_spec

/-- No family of proper open sets covers a focal point. -/
theorem HasFocalPoint.omegaRothberger [h : HasFocalPoint X] :
    CoverGames.Wins .omega .one .sequence X := by
  obtain ⟨p, hp⟩ := iff_unique_nhds.mp h
  refine ⟨fun _ _ ↦ ∅, fun _ _ _ _ ↦ rfl, fun U hu ↦ False.elim ?_⟩
  obtain ⟨V, hv, hsub⟩ := (hu 0).2.2.2 _ (finite_singleton p)
  exact (hu 0).2.2.1 (by intro h; cases h) ((hp V (((hu 0).2.1 _ hv).mem_nhds
    (hsub (mem_singleton _)))) ▸ hv)

namespace CompactTests

/-- Compact coherence passes to closed subspaces. -/
theorem coherent_closed {i : X → Y} (hi : IsClosedEmbedding i)
    [CompactlyCoherentSpace Y] : CompactlyCoherentSpace X := by
  apply CompactlyCoherentSpace.of_isClosed
  intro A ha
  rw [← hi.injective.preimage_image A]
  apply IsClosed.preimage hi.continuous
  apply (CompactlyCoherentSpace.isClosed_iff _).mpr
  intro K hk
  have hc := hi.isClosed_range.preimage (continuous_subtypeVal (p := (· ∈ K)))
  let S := (Subtype.val : K → Y) ⁻¹' range i
  let g : S → i ⁻¹' K := fun z ↦ ⟨(hi.isEmbedding.toHomeomorph).symm
      ⟨z.val.val, z.property⟩, by
    change i (hi.isEmbedding.toHomeomorph.symm ⟨z.val.val, z.property⟩) ∈ K
    convert z.val.property using 1
    exact congrArg Subtype.val (hi.isEmbedding.toHomeomorph.apply_symm_apply _)⟩
  have he (z : S) : i (g z).val = z.val.val :=
    congrArg Subtype.val (hi.isEmbedding.toHomeomorph.apply_symm_apply _)
  have hg : Continuous g := IsInducing.subtypeVal.continuous_iff.mpr
    (hi.isEmbedding.isInducing.continuous_iff.mpr (by
      change Continuous fun z : S ↦ i (g z).val
      simp_rw [he]
      exact continuous_subtypeVal.comp continuous_subtypeVal))
  have hclosed := (ha _ (hi.isCompact_preimage hk)).preimage hg
  convert hc.isClosedEmbedding_subtypeVal.isClosedMap _ hclosed using 1
  ext z
  constructor
  · rintro ⟨x, hx, hz⟩
    let w : S := ⟨z, x, hz⟩
    exact ⟨w, show (g w).val ∈ A by
      rw [hi.injective ((he w).trans hz.symm)]
      exact hx, rfl⟩
  rintro ⟨w, hw, rfl⟩
  exact ⟨_, hw, he w⟩

/-- An open subspace of a compactly generated space is compactly generated. -/
theorem generated_open {i : X → Y} (hi : IsOpenEmbedding i)
    [CompactlyGeneratedSpace Y] : CompactlyGeneratedSpace X := by
  apply compactlyGeneratedSpace_of_isOpen
  intro A ha
  rw [← hi.injective.preimage_image A]
  apply IsOpen.preimage hi.continuous
  apply CompactlyGeneratedSpace.isOpen'
  intro K _ _ _ f hf
  let S := f ⁻¹' range i
  have ho : IsOpen S := hi.isOpen_range.preimage hf
  let g : S → X := fun z ↦ hi.isEmbedding.toHomeomorph.symm ⟨f z.val, z.property⟩
  have he (z : S) : i (g z) = f z.val :=
    congrArg Subtype.val (hi.isEmbedding.toHomeomorph.apply_symm_apply _)
  have hg : Continuous g := hi.isEmbedding.isInducing.continuous_iff.mpr (by
    change Continuous fun z : S ↦ i (g z)
    simp_rw [he]
    exact hf.comp continuous_subtypeVal)
  have : LocallyCompactSpace S := ho.locallyCompactSpace
  have hop : IsOpen (g ⁻¹' A) := CompactlyGeneratedSpace.isOpen' fun L _ _ _ j hj ↦
    ha L (g ∘ j) (hg.comp hj)
  convert ho.isOpenEmbedding_subtypeVal.isOpenMap _ hop using 1
  ext z
  constructor
  · rintro ⟨x, hx, hz⟩
    let w : S := ⟨z, x, hz⟩
    exact ⟨w, show g w ∈ A by
      rw [hi.injective ((he w).trans hz.symm)]
      exact hx, rfl⟩
  rintro ⟨w, hw, rfl⟩
  exact ⟨_, hw, he w⟩

/-- Retracts inherit compact coherence. -/
theorem coherent_retract {i : X → Y} {r : Y → X} (hi : Continuous i)
    (hr : Continuous r) (he : Function.LeftInverse r i)
    [CompactlyCoherentSpace Y] : CompactlyCoherentSpace X := by
  apply CompactlyCoherentSpace.of_isOpen_forall_compactSpace
  intro A ha
  have hop : IsOpen (r ⁻¹' A) := (CompactlyCoherentSpace.isOpen_iff_forall_compactSpace _).mpr
    fun K _ _ f hf ↦ ha K (r ∘ f) (hr.comp hf)
  have hl : (r ∘ i) ⁻¹' A = A := congrArg (fun f : X → X ↦ f ⁻¹' A) he.id
  rw [← hl, preimage_comp]
  exact hop.preimage hi

/-- Both factors of a nonempty product inherit compact coherence. -/
theorem coherent_factors [Nonempty X] [Nonempty Y] (h : CompactlyCoherentSpace (X × Y)) :
    CompactlyCoherentSpace X ∧ CompactlyCoherentSpace Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact ⟨coherent_retract (continuous_id.prodMk (continuous_const (y := y))) continuous_fst
      (fun _ ↦ rfl),
    coherent_retract ((continuous_const (y := x)).prodMk continuous_id) continuous_snd
      (fun _ ↦ rfl)⟩

end CompactTests

/-- The original space is closed in its closed extension. -/
theorem ClosedExtension.coherentBase [CompactlyCoherentSpace (ClosedExtension X)] :
    CompactlyCoherentSpace X :=
  CompactTests.coherent_closed isClosedEmbedding_some

/-- The original space is open in its open extension. -/
theorem OpenExtension.generatedBase [CompactlyGeneratedSpace (OpenExtension X)] :
    CompactlyGeneratedSpace X :=
  CompactTests.generated_open isOpenEmbedding_some

/-- Finite covering dimension passes to the closed copy of the original space. -/
theorem ClosedExtension.finiteDimensionalBase [FiniteDimensionalSpace (ClosedExtension X)] :
    FiniteDimensionalSpace X :=
  PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding isClosedEmbedding_some

end TopologyByExample
