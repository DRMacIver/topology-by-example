/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FortissimoExtensionCover
public import TopologyByExample.Spaces.UltrafilterFortissimo
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.FamilyMainClosures
public import TopologyByExample.Theorems.InducedTightness

/-!
# Discrete sets and tightness in the ultrafilter Fortissimo space

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working
under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterFortissimo

noncomputable section

variable {A : Type}

private theorem discrete_points (A : Type) :
    IsDiscrete (range (Fortissimo.some : A → Fortissimo A)) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨a, rfl⟩
  exact ⟨_, Fortissimo.isOpen_singleton_some a, inter_eq_self_of_subset_left
    (singleton_subset_iff.mpr (mem_range_self a))⟩

/-- The Fortissimo space embeds as a closed subspace. -/
private theorem closed_copy (A : Type) :
    IsClosedEmbedding (UltrafilterAttachment.base : Fortissimo A → Space A) :=
  UltrafilterAttachment.isClosedEmbedding_base

/-- The ordinary points, the distinguished point, and the points of the core. -/
private def layers (A : Type) : ℕ → Set (Space A)
  | 0 => (UltrafilterAttachment.base : Fortissimo A → Space A) ''
      range (Fortissimo.some : A → Fortissimo A)
  | 1 => {(UltrafilterAttachment.base (Fortissimo.point : Fortissimo A) : Space A)}
  | n + 2 => {(UltrafilterAttachment.core n : Space A)}

/-- Countably many discrete layers cover the space. -/
theorem sigma : SigmaDiscreteSpace (Space A) := by
  have : T1Space (Space A) := t1
  refine ⟨layers A, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_, ?_⟩
  · rcases x with (n | y)
    · exact ⟨n + 2, mem_singleton (UltrafilterAttachment.core n : Space A)⟩
    · cases y with
      | point =>
        exact ⟨1, mem_singleton
          (UltrafilterAttachment.base (Fortissimo.point : Fortissimo A) : Space A)⟩
      | coe a =>
        have h : (UltrafilterAttachment.base (Fortissimo.some a) : Space A) ∈
            (UltrafilterAttachment.base : Fortissimo A → Space A) ''
              range (Fortissimo.some : A → Fortissimo A) :=
          mem_image_of_mem _ (mem_range_self a)
        exact ⟨0, h⟩
  · rintro (_ | _ | n)
    · exact (discrete_points A).image (closed_copy A).isInducing
    · exact (finite_singleton
        (UltrafilterAttachment.base (Fortissimo.point : Fortissimo A) : Space A)).isDiscrete
    · exact (finite_singleton (UltrafilterAttachment.core n : Space A)).isDiscrete

/-- The ordinary points form an uncountable discrete subspace. -/
theorem not_spread [Uncountable A] : ¬ CountableSpread (Space A) := by
  intro h
  have hF : CountableSpread (Fortissimo A) :=
    countableSpread_of_embedding (closed_copy A).isEmbedding
  have hA : (univ : Set A).Countable :=
    ((hF.out _ (discrete_points A)).preimage Fortissimo.some_injective).mono
      fun a _ ↦ (show Fortissimo.some a ∈ range (Fortissimo.some : A → Fortissimo A) from ⟨a, rfl⟩)
  exact not_countable (countable_univ_iff.mp hA)

/-- The closed Fortissimo copy is not countably tight. -/
theorem not_tight [Uncountable A] : ¬ CountablyTightSpace (Space A) := by
  intro h
  exact FamilyMainClosures.fortissimo_not_countablyTightSpace (X := A)
    (CountablyTightSpace.of_isInducing (closed_copy A).isInducing)

end

end TopologyByExample.UltrafilterFortissimo
