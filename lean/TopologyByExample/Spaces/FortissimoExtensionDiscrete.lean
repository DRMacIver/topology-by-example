/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterFortissimo
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.FamilyMainClosures
public import TopologyByExample.Theorems.InducedTightness

/-!
# Discrete sets and tightness in the ultrafilter Fortissimo space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterFortissimo

noncomputable section

open UltrafilterClosedExtension

variable {A : Type}

private theorem discrete_points (A : Type) :
    IsDiscrete (range (Fortissimo.some : A → Fortissimo A)) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨a, rfl⟩
  exact ⟨_, Fortissimo.isOpen_singleton_some a, inter_eq_self_of_subset_left
    (singleton_subset_iff.mpr (mem_range_self a))⟩

private def layers (A : Type) : ℕ → Set (Space A)
  | 0 => inl '' range Fortissimo.some
  | 1 => {inl Fortissimo.point}
  | n + 2 => {inr n}

theorem sigma : SigmaDiscreteSpace (Space A) := by
  have : T1Space (Space A) := t1
  refine ⟨layers A, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_, ?_⟩
  · cases x with
    | inl y =>
      cases y with
      | point => exact ⟨1, rfl⟩
      | coe a => exact ⟨0, mem_image_of_mem inl (mem_range_self a)⟩
    | inr n => exact ⟨n + 2, rfl⟩
  · rintro (_ | _ | n)
    · exact (discrete_points A).image isClosedEmbedding_inl.isInducing
    · exact (finite_singleton _).isDiscrete
    · exact (finite_singleton _).isDiscrete

theorem not_spread [Uncountable A] : ¬ CountableSpread (Space A) := by
  intro h
  have hF : CountableSpread (Fortissimo A) :=
    countableSpread_of_embedding (isClosedEmbedding_inl (F := hyperfilter ℕ)).isEmbedding
  have hA : (univ : Set A).Countable :=
    ((hF.out _ (discrete_points A)).preimage Fortissimo.some_injective).mono
      fun a _ ↦ (show Fortissimo.some a ∈ range (Fortissimo.some : A → Fortissimo A) from ⟨a, rfl⟩)
  exact not_countable (countable_univ_iff.mp hA)

theorem not_tight [Uncountable A] : ¬ CountablyTightSpace (Space A) := by
  intro h
  exact FamilyMainClosures.fortissimo_not_countablyTightSpace (X := A)
    (CountablyTightSpace.of_isInducing (isClosedEmbedding_inl (F := hyperfilter ℕ)).isInducing)

end

end TopologyByExample.UltrafilterFortissimo
