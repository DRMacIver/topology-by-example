/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionOrderGroups
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.DimensionPairs
public import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Theorems.TinyBundle067
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Bases, size and density for attachments at generic points

The two retractions together induce the topology. The right summand is
dense, and open dense sets intersect it in relatively dense sets. A real
function factors through the open retraction onto this summand.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.IndependentProjection.OrderAttach

open WedgeAt PolishSpaces

variable {A S : Type} {a : A} {s : S}
local notation "W" => WedgeAt A S a s

/-- The attachment is a quotient of the disjoint union. -/
theorem size (h : #A ≤ 𝔠) (h' : #S ≤ 𝔠) : #W ≤ 𝔠 := by
  have surj : Function.Surjective (Sum.elim inl inr : A ⊕ S → W) := by
    intro z
    rcases parts z with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · exact ⟨.inl x, rfl⟩
    · exact ⟨.inr y, rfl⟩
  apply (mk_le_of_surjective surj).trans
  rw [mk_sum, lift_id, lift_id]
  exact (add_le_add h h').trans_eq (Cardinal.add_eq_self aleph0_lt_continuum.le)

variable [TopologicalSpace A] [TopologicalSpace S]

/-- Discrete sets split across the two summands. -/
theorem spread [CountableSpread A] [CountableSpread S] : CountableSpread W := by
  constructor
  intro D hD
  have hl := CountableSpread.out _ (hD.preimage WedgeAt.continuous_inl.continuousOn inl_injective)
  have hr := CountableSpread.out _ (hD.preimage WedgeAt.continuous_inr.continuousOn inr_injective)
  apply ((hl.image inl).union (hr.image inr)).mono
  intro z hz
  rcases parts z with ⟨x, rfl⟩ | ⟨y, rfl⟩
  · exact Or.inl ⟨x, hz, rfl⟩
  exact Or.inr ⟨y, hz, rfl⟩

/-- A decomposition into countably many zero-dimensional sets can be checked
separately on the two summands. -/
theorem countableDimension [CountableDimensionalSpace S] :
    CountableDimensionalSpace W ↔ CountableDimensionalSpace A := by
  have hl : IsEmbedding (inl : A → W) :=
    Function.LeftInverse.isEmbedding retractLeft_inl continuous_retractLeft WedgeAt.continuous_inl
  have hr : IsEmbedding (inr : S → W) :=
    Function.LeftInverse.isEmbedding retractRight_inr continuous_retractRight WedgeAt.continuous_inr
  refine ⟨fun _ ↦ countableDimensionalSpace_of_isEmbedding hl, fun h ↦ ?_⟩
  let D : ℕ → Set W := fun n ↦ if n = 0 then range inl else range inr
  apply CountableDimensionalSpace.of_cover D
  · intro z _
    rcases parts z with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · exact mem_iUnion.mpr ⟨0, mem_range_self x⟩
    exact mem_iUnion.mpr ⟨1, mem_range_self y⟩
  rintro (_ | n)
  · exact (Homeomorph.countableDimensionalSpace_iff hl.toHomeomorph).mp h
  exact (Homeomorph.countableDimensionalSpace_iff hr.toHomeomorph).mp inferInstance

variable (ha : ∀ x, a ⤳ x)
include ha

private theorem dense : DenseRange (inr : S → W) :=
  fun z ↦ closure_mono (singleton_subset_iff.mpr (mem_range_self _))
    (specialises ha z).mem_closure

/-- A dense Lindelöf summand suffices. -/
theorem weakLindelof [CompactSpace S] : WeaklyLindelofSpace W :=
  WeaklyLindelofSpace.of_dense (dense ha) (isCompact_range WedgeAt.continuous_inr).isLindelof

/-- Open dense sets restrict to dense sets on the right summand. -/
theorem baire [BaireSpace S] : BaireSpace W := by
  constructor
  intro V ho hd
  have hd' (n : ℕ) : Dense (inr ⁻¹' V n : Set S) := by
    apply (show DenseRange (retractRight : W → S) from
      (show Function.RightInverse inr (retractRight : W → S) from
        retractRight_inr).surjective.denseRange).dense_image continuous_retractRight
        (hd n) |>.mono
    rintro _ ⟨x, hx, rfl⟩
    exact (specialises ha x).mem_open (ho n) hx
  have h := BaireSpace.baire_property _ (fun n ↦ (ho n).preimage WedgeAt.continuous_inr) hd'
  apply ((dense ha).dense_image WedgeAt.continuous_inr h).mono
  rintro _ ⟨x, hx, rfl⟩
  exact mem_iInter.mpr fun n ↦ mem_iInter.mp hx n

/-- Cozero sets are saturated for the right projection. -/
theorem cozero [CozeroComplementedSpace S] : CozeroComplementedSpace W := by
  constructor
  intro U hu
  obtain ⟨V, hv, hdis, hd⟩ := CozeroComplementedSpace.out _ (hu.preimage WedgeAt.continuous_inr)
  have he : retractRight ⁻¹' (inr ⁻¹' U : Set S) = U := by
    obtain ⟨f, hf, he⟩ := hu
    rw [← compl_compl U, ← he]
    ext z
    simp only [mem_preimage, mem_compl_iff, ((specialises ha z).map hf).eq]
  refine ⟨retractRight ⁻¹' V, hv.preimage continuous_retractRight, ?_, ?_⟩
  · exact he ▸ hdis.preimage (retractRight : W → S)
  simpa only [preimage_union, he] using hd.preimage (open_retract ha s)

variable [T1Space S]

/-- The two projections together induce the attachment topology. -/
theorem inducing : IsInducing (fun z : W ↦ (retractLeft z, retractRight z)) := by
  rw [isInducing_iff]
  refine le_antisymm (continuous_retractLeft.prodMk continuous_retractRight).le_induced ?_
  intro U hu
  let V : Set S := inr ⁻¹' U
  have hv : IsOpen V := hu.preimage WedgeAt.continuous_inr
  refine ⟨((inl ⁻¹' U : Set A) ×ˢ V) ∪ (Set.univ ×ˢ (V \ {s})),
    ((hu.preimage WedgeAt.continuous_inl).prod hv).union
      (isOpen_univ.prod (hv.sdiff isClosed_singleton)), ?_⟩
  ext z
  simp only [mem_preimage, mem_union, mem_prod, mem_sdiff, mem_univ, true_and, mem_singleton_iff]
  by_cases h : retractRight z = s
  · obtain ⟨x, rfl⟩ := (fibre z).mp h
    simp only [h, retractLeft_inl, not_true_eq_false, and_false, or_false]
    exact and_iff_left_of_imp fun hx ↦ h ▸ (specialises ha (inl x)).mem_open hu hx
  unfold V
  simp only [mem_preimage, away h, h, not_false_eq_true, and_true]
  exact ⟨fun h ↦ h.elim And.right id, Or.inr⟩

/-- First countability is inherited from the product of the summands. -/
theorem first [FirstCountableTopology A] [FirstCountableTopology S] : FirstCountableTopology W :=
  (inducing ha).firstCountableTopology

/-- The bound on weight permits a large second-countable left summand. -/
theorem weight [FirstCountableTopology A] [SecondCountableTopology S]
    (h : #A ≤ 𝔠 ∨ SecondCountableTopology A) : WeightAtMostContinuum W := by
  rcases h with h | h
  · have : FirstCountableTopology W := first ha
    exact firstCountable_cardAtMostContinuum_weightAtMostContinuum
      (size h CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum)
  have : SecondCountableTopology W := (inducing ha).secondCountableTopology
  exact CompactHausdorff.secondCountable_weightAtMostContinuum

end TopologyByExample.IndependentProjection.OrderAttach
