/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalDevelopments.FibreTests
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.GDeltaProperties

/-!
# Local Gδ sets and diagonals on submetacompact spaces

Apply the local test to the identity and to projection onto the first coordinate.
In particular, several countability arguments extend to locally countable spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

variable {X : Type*} [TopologicalSpace X] [SubmetacompactSpace X]

/-- Recognize a Gδ set from its traces in open neighbourhoods. -/
theorem gdelta {A : Set X}
    (hl : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ IsGδ (((↑) : U → X) ⁻¹' A)) :
    IsGδ A := by
  refine over_base (f := id) continuous_id fun x ↦ ?_
  obtain ⟨U, ho, hu, h⟩ := hl x
  have hm := open_image ho.isOpenEmbedding_subtypeVal h
  rw [image_preimage_eq_inter_range, Subtype.range_coe] at hm
  exact ⟨U, ho.mem_nhds hu, hm⟩

/-- A local Gδ-space condition suffices. -/
theorem gdelta_space (hl : ∀ x : X, ∃ U ∈ 𝓝 x, GDeltaSpace U) : GDeltaSpace X := by
  constructor
  intro A ha
  apply gdelta
  intro x
  obtain ⟨U, hu, h⟩ := hl x
  have hm : GDeltaSpace (interior U) := GDeltaSpace.of_isInducing
    (IsEmbedding.inclusion interior_subset).isInducing
  exact ⟨interior U, isOpen_interior, mem_interior_iff_mem_nhds.mpr hu,
    hm.out (ha.preimage continuous_subtypeVal)⟩

/-- Test the diagonal over the first coordinate. -/
theorem diagonal (hl : ∀ x : X, ∃ U ∈ 𝓝 x, IsGδ (Set.diagonal U)) :
    IsGδ (Set.diagonal X) := by
  refine over_base continuous_fst fun x ↦ ?_
  obtain ⟨U, hu, h⟩ := hl x
  let V := interior U
  let i : V → X := Subtype.val
  have hi : IsOpenEmbedding i := isOpen_interior.isOpenEmbedding_subtypeVal
  have hv : IsGδ (Set.diagonal V) := gdeltaDiagonal_of_injective
    (continuous_inclusion interior_subset) (inclusion_injective _) h
  have he : Prod.map i i '' Set.diagonal V = Set.diagonal X ∩ Prod.fst ⁻¹' V := by
    ext ⟨a, b⟩
    constructor
    · rintro ⟨⟨p, q⟩, hpq, he⟩
      cases he
      exact ⟨congrArg i (show p = q from hpq), p.property⟩
    rintro ⟨hab, ha⟩
    cases (show a = b from hab)
    exact ⟨(⟨a, ha⟩, ⟨a, ha⟩), rfl, rfl⟩
  exact ⟨V, interior_mem_nhds.mpr hu, he ▸ open_image (hi.prodMap hi) hv⟩

/-- There is no global countability requirement in this application. -/
theorem countable_gdelta [LocallyCountableSpace X] [R0Space X] : GDeltaSpace X := by
  apply gdelta_space
  intro x
  obtain ⟨U, hu, hc⟩ := LocallyCountableSpace.out x
  have := hc.to_subtype
  exact ⟨U, hu, GDeltaSpace.of_countable⟩

theorem countable_diagonal [LocallyCountableSpace X] [T1Space X] : IsGδ (Set.diagonal X) := by
  apply diagonal
  intro x
  obtain ⟨U, hu, hc⟩ := LocallyCountableSpace.out x
  have := hc.to_subtype
  exact ⟨U, hu, gdeltaDiagonal_of_countable⟩

theorem countable_development [LocallyCountableSpace X] [T1Space X] [FirstCountableTopology X] :
    Develop.Developable X := by
  apply develop
  intro x
  obtain ⟨U, hu, hc⟩ := LocallyCountableSpace.out x
  have := hc.to_subtype
  exact ⟨U, hu, Develop.countable⟩

end TopologyByExample.HalfLineBridges
