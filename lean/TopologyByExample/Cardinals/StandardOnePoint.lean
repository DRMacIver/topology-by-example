/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Spaces.CofiniteNat
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Character at the added point

A closed compact subset determines its corresponding neighbourhood of
infinity. When the collection of these sets is countable, the added point
does not increase the character. This includes countable anticompact
spaces and the cofinite topology on a countable set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open _root_.OnePoint

variable {X : Type u} [TopologicalSpace X]

/-- Local bases restrict along the open embedding into the one-point compactification. -/
theorem character_le_onePoint (X : Type u) [TopologicalSpace X] :
    character X ≤ character (OnePoint X) := by
  rw [character_le_iff (aleph0_le_character _)]
  intro x
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff
    (X := OnePoint X) (aleph0_le_character _)).mp le_rfl x
  refine ⟨Set.preimage OnePoint.some '' B, ?_, ?_, mk_image_le.trans hb⟩
  · rintro _ ⟨b, hB, rfl⟩
    exact ⟨(ho _ hB).1.preimage OnePoint.continuous_coe, (ho _ hB).2⟩
  intro U hu hx
  obtain ⟨b, hB, hs⟩ := hr _ (OnePoint.isOpen_image_coe.mpr hu) (mem_image_of_mem _ hx)
  exact ⟨_, mem_image_of_mem _ hB, fun _ h ↦ OnePoint.coe_injective.mem_set_image.mp (hs h)⟩

/-- Countably many closed compact sets suffice to preserve floored character. -/
theorem character_onePoint (hc : {s : Set X | IsClosed s ∧ IsCompact s}.Countable) :
    character (OnePoint X) = character X := by
  refine le_antisymm ?_ (character_le_onePoint X)
  rw [character_le_iff (aleph0_le_character _)]
  intro x
  cases x with
  | coe x =>
    obtain ⟨B, ho, hr, hb⟩ := (character_le_iff (X := X) (aleph0_le_character _)).mp le_rfl x
    refine ⟨Set.image OnePoint.some '' B, ?_, ?_, mk_image_le.trans hb⟩
    · rintro _ ⟨b, hB, rfl⟩
      exact ⟨OnePoint.isOpen_image_coe.mpr (ho _ hB).1, mem_image_of_mem _ (ho _ hB).2⟩
    intro U hu hx
    obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage OnePoint.continuous_coe) hx
    exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mpr hs⟩
  | infty =>
    let F (s : Set X) := (OnePoint.some '' s)ᶜ
    refine ⟨F '' {s : Set X | IsClosed s ∧ IsCompact s}, ?_, ?_,
      (le_aleph0_iff_set_countable.mpr (hc.image F)).trans (aleph0_le_character X)⟩
    · rintro _ ⟨s, hs, rfl⟩
      exact ⟨OnePoint.isOpen_compl_image_coe.mpr hs, OnePoint.infty_notMem_image_coe⟩
    intro U hu hx
    refine ⟨F (OnePoint.some ⁻¹' U)ᶜ, mem_image_of_mem F
      ((OnePoint.isOpen_iff_of_mem hx).mp hu), fun z hz ↦ ?_⟩
    cases z with
    | infty => exact hx
    | coe y => exact by_contra fun hn ↦ hz (mem_image_of_mem _ hn)

/-- Character is preserved over any countable space with only finite compact sets. -/
theorem character_onePoint_of_finite_compacts [Countable X]
    (hf : ∀ s : Set X, IsCompact s → s.Finite) : character (OnePoint X) = character X :=
  character_onePoint (Set.Countable.ofPred_finite.mono fun s h ↦ hf s h.2)

theorem opc_cofinite_character : character (OnePoint (CofiniteTopology ℕ)) = ℵ₀ := by
  refine (character_onePoint ?_).trans (character_eq_aleph0_iff.mpr inferInstance)
  refine (Set.Countable.ofPred_finite.insert Set.univ).mono ?_
  intro s h
  rcases CofiniteTopology.isOpen_iff'.mp h.1.isOpen_compl with he | hf
  · exact Or.inl (compl_empty_iff.mp he)
  exact Or.inr (by simpa using hf)

end TopologyByExample.Cardinals.Standard
