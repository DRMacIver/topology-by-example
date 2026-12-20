/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Block
public import TopologyByExample.Theorems.ExtensionTransfers
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.TinyBundle021

/-!
# Open extensions for the dispersion-positive family

The rationals and a discrete copy of the reals give selective failures of
the Baire and countable π-weight conditions, respectively. The new point
serves as a closed basepoint in both cases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Pilot

variable {X : Type} [TopologicalSpace X]

private theorem open_subparacompact : SubparacompactSpace (OpenExtension X) := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hx⟩ := Refinements.member hc OpenExtension.point
  have he := OpenExtension.eq_univ_of_isOpen_of_point_mem (ho V hv) hx
  exact PilotCorner.order_one_of_countable_closed ho hc (fun _ ↦ univ)
    (fun _ ↦ isClosed_univ) (fun _ ↦ ⟨0, trivial⟩) (fun _ ↦ ⟨V, hv, he.symm.subset⟩)

private theorem open_block [T1Space X] [FirstCountableTopology X]
    [HasCountableDispersionSet X] {b p : Prop}
    (hb : BaireSpace (OpenExtension X) ↔ b)
    (hp : CountablePiWeight (OpenExtension X) ↔ p)
    (hz : CountableDimensionalSpace (OpenExtension X)) (hw : WeightAtMostContinuum X) :
    Block (OpenExtension X) True b p True True :=
  ⟨iff_true_intro alphaOne_of_firstCountable, hb, hz, hp,
    OpenExtension.dispersion_transfer.mpr inferInstance, iff_true_intro strong_of_paracompact,
    iff_true_intro open_subparacompact, OpenExtension.weight_iff.mpr hw,
    SpecializationContractions.contractible_of_extremum OpenExtension.point
      (Or.inl OpenExtension.specializes_point),
    OpenExtension.fixedPointProperty, OpenExtension.point, OpenExtension.isClosed_singleton_point⟩

private theorem rat_not_baire : ¬BaireSpace (OpenExtension ℚ) := by
  intro h
  have : BaireSpace ℚ := OpenExtension.isOpenEmbedding_some.baireSpace
  have hd : Dense (⋂ q : ℚ, ({q} : Set ℚ)ᶜ) := dense_iInter_of_isOpen
    (fun _ ↦ isOpen_compl_singleton) (fun x ↦ dense_compl_singleton x)
  obtain ⟨x, hx⟩ := hd.nonempty
  exact mem_iInter.mp hx x rfl

private theorem countable_dim [Countable X] [Nonempty X] : CountableDimensionalSpace X := by
  obtain ⟨f, hf⟩ := exists_surjective_nat X
  refine ⟨fun n ↦ {f n}, eq_univ_of_forall fun x ↦ ?_, fun _ ↦ inferInstance⟩
  obtain ⟨n, rfl⟩ := hf x
  exact mem_iUnion.mpr ⟨n, rfl⟩

/-- The rationals give the block failing only the Baire condition. -/
theorem openRatBlock : Block (OpenExtension ℚ) True False True True True := by
  have : Countable (OpenExtension ℚ) := OpenExtension.countable_iff.mpr inferInstance
  exact open_block (iff_false_intro rat_not_baire) (iff_true_intro CountablePiWeight.of_second)
    countable_dim ⟨_, isBasis_countableBasis _,
      (le_aleph0_iff_set_countable.mpr (countable_countableBasis _)).trans aleph0_le_continuum⟩

/-- Availability of the non-Baire open extension. -/
theorem available_openRat : Available True False True True True :=
  ⟨_, _, openRatBlock⟩

private theorem discrete_baire [DiscreteTopology X] [Nonempty X] :
    BaireSpace (OpenExtension X) := by
  constructor
  intro U _ hd
  refine OpenExtension.denseRange_some.mono ?_
  rintro _ ⟨x, rfl⟩
  apply mem_iInter.mpr
  intro n
  have ho := OpenExtension.isOpen_image_some (isOpen_discrete {x})
  obtain ⟨_, ⟨y, hy, rfl⟩, h⟩ :=
    (hd n).inter_open_nonempty _ ho ⟨_, mem_image_of_mem _ (mem_singleton x)⟩
  exact (show y = x from hy) ▸ h

private theorem discrete_dim [DiscreteTopology X] :
    CountableDimensionalSpace (OpenExtension X) := by
  let A : ℕ → Set (OpenExtension X)
    | 0 => {OpenExtension.point}
    | _ + 1 => range OpenExtension.some
  refine ⟨A, eq_univ_of_forall fun x ↦ ?_, ?_⟩
  · cases x with
    | point => exact mem_iUnion.mpr ⟨0, rfl⟩
    | coe x => exact mem_iUnion.mpr ⟨1, mem_range_self x⟩
  · rintro (_ | n)
    · change ZeroDimensionalSpace ({OpenExtension.point} : Set (OpenExtension X))
      infer_instance
    exact (Homeomorph.zeroDimensionalSpace_iff
      OpenExtension.isEmbedding_some.toHomeomorph).mp inferInstance

private theorem discrete_weight [DiscreteTopology X] (h : #X ≤ 𝔠) :
    WeightAtMostContinuum X := by
  let f (x : X) := ({x} : Set X)
  refine ⟨range f, isTopologicalBasis_of_isOpen_of_nhds (fun _ _ ↦ isOpen_discrete _) ?_,
    mk_range_le.trans h⟩
  exact fun x _ hx _ ↦ ⟨_, mem_range_self x, mem_singleton _, singleton_subset_iff.mpr hx⟩

/-- An uncountable discrete set of size at most the continuum makes exactly
the countable π-weight entry fail. -/
theorem openDiscreteBlock [DiscreteTopology X] [Uncountable X] (h : #X ≤ 𝔠) :
    Block (OpenExtension X) True True False True True := by
  refine open_block (iff_true_intro discrete_baire) (iff_false_intro ?_)
    discrete_dim (discrete_weight h)
  intro hp
  exact (not_countable : ¬Countable X) (separableSpace_iff_countable.mp
    (OpenExtension.separableSpace_iff.mp CountablePiWeight.separable))

/-- A discrete copy of the reals supplies the large π-weight block. -/
theorem available_openDiscrete : Available True True False True True := by
  have h : #(WithDiscreteTopology ℝ) = 𝔠 := by
    rw [mk_congr (WithTopology.equiv ℝ ⊥), mk_real]
  have : Uncountable (WithDiscreteTopology ℝ) :=
    aleph0_lt_mk_iff.mp (h.symm ▸ aleph0_lt_continuum)
  exact ⟨_, _, openDiscreteBlock h.le⟩

end TopologyByExample.Pilot
