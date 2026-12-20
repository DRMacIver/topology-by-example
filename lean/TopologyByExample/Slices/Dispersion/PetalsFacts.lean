/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Petals
public import TopologyByExample.Slices.Dispersion.Alpha
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DimensionPairs
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.Refinements
import all TopologyByExample.Slices.Dispersion.TailCover
import TopologyByExample.Theorems.TinyBundle057
import Mathlib.Tactic.TypeStar

/-!
# Covering properties of a countable bouquet

The punctured petals are open and Baire. The closed petals give a countable
cover for both dimension and subparacompactness. The remaining weight and
covering properties follow from the ambient countable product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.PilotPetals

variable {X : Type*} [TopologicalSpace X] (o : X)

/-- Pass to countably many zero-dimensional covers, one on each petal. -/
theorem countableDimensionalSpace (h : CountableDimensionalSpace X) :
    CountableDimensionalSpace (Space o) := by
  refine CountableDimensionalSpace.of_cover (fun n ↦ range (petal o n))
    (fun z _ ↦ mem_iUnion.mpr (cover z)) ?_
  exact fun n ↦ (TopologyByExample.Homeomorph.countableDimensionalSpace_iff
    (embedding_petal o n).toHomeomorph).mp h

/-- Compact Hausdorff petals give a countable closed cover. -/
theorem subparacompact [T2Space X] [CompactSpace X] : SubparacompactSpace (Space o) :=
  Pilot.subparacompact_of_closed_cover (M := fun _ ↦ X) (petal o)
    (fun i ↦ (continuous_petal o i).isClosedEmbedding (embedding_petal o i).injective)
    cover (fun _ ↦ Pilot.subparacompact_compact)

/-- The punctured petals are open copies of the punctured space. -/
theorem open_petal [T1Space X] (i : ℕ) :
    IsOpenEmbedding (petal o i ∘ (Subtype.val : ({o}ᶜ : Set X) → X)) where
  toIsEmbedding := (embedding_petal o i).comp IsEmbedding.subtypeVal
  isOpen_range := by
    rw [range_comp, Subtype.range_coe]
    exact open_image i isOpen_compl_singleton (fun h ↦ h rfl)

/-- Every nonempty open set meets one of the open Baire parts. -/
theorem baireSpace [BaireSpace X] [PreconnectedSpace X] [T1Space X] [Nontrivial X] :
    BaireSpace (Space o) := by
  have hdense : Dense ({o}ᶜ : Set X) := by
    apply dense_compl_singleton_iff_not_open.mpr
    intro h
    obtain ⟨x, hx⟩ := exists_ne o
    exact hx ((IsClopen.eq_univ (s := {o}) ⟨isClosed_singleton, h⟩
      ⟨o, rfl⟩).symm.subset (mem_univ x))
  refine ⟨fun U ho hd ↦ dense_iff_inter_open.mpr fun V hv hn ↦ ?_⟩
  obtain ⟨x, hx⟩ := hn
  obtain ⟨i, t, rfl⟩ := cover x
  obtain ⟨u, hu, hne⟩ := hdense.inter_open_nonempty _
    (hv.preimage (continuous_petal o i)) ⟨t, hx⟩
  let f := petal o i ∘ (Subtype.val : ({o}ᶜ : Set X) → X)
  have hf : IsOpenEmbedding f := open_petal o i
  have : BaireSpace ({o}ᶜ : Set X) := isOpen_compl_singleton.baireSpace
  have h := dense_iInter_of_isOpen_nat (f := fun k ↦ f ⁻¹' U k)
    (fun k ↦ (ho k).preimage hf.continuous) (fun k ↦ (hd k).preimage hf.isOpenMap)
  obtain ⟨y, hy, hy'⟩ := h.inter_open_nonempty _ (hv.preimage hf.continuous) ⟨⟨u, hne⟩, hu⟩
  exact ⟨f y, hy, mem_iInter.mpr fun k ↦ mem_iInter.mp hy' k⟩

/-- A countable local base at a closed root gives a Gδ singleton. -/
theorem isGδ_root [T1Space X] [FirstCountableTopology X] :
    IsGδ ({root o} : Set (Space o)) := IsGδ.singleton _

/-- First countability gives α₁. -/
theorem alphaOne [FirstCountableTopology X] : Pilot.AlphaOne (Space o) :=
  Pilot.alphaOne_of_firstCountable

/-- The named version of α₁. -/
theorem alpha [FirstCountableTopology X] : Alpha.Space .one (Space o) := Alpha.firstCountable

variable [SecondCountableTopology X]

/-- The ambient countable product gives countable π-weight. -/
theorem countablePiWeight : CountablePiWeight (Space o) := CountablePiWeight.of_second

/-- The countable basis suffices for the weight bound. -/
theorem weightAtMostContinuum : WeightAtMostContinuum (Space o) :=
  ⟨⟨countableBasis _, isBasis_countableBasis _,
    (le_aleph0_iff_set_countable.mpr (countable_countableBasis _)).trans aleph0_le_continuum⟩⟩

/-- Regularity and Lindelöfness yield a star-finite refinement. -/
theorem stronglyParacompact [RegularSpace X] : StronglyParacompactSpace (Space o) :=
  SatV1.stronglyParacompactSpace_of_regular_lindelof

end TopologyByExample.PilotPetals
