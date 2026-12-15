/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements

/-!
# Orthocompactness

A space is *orthocompact* if every open cover has an interior-preserving open refinement: the
intersection of any subfamily is open. A point-finite open family is interior-preserving, since a
nonempty intersection of its members involves only finitely many of them; so every metacompact
space is orthocompact (`TopologyByExample.orthocompact_of_metacompactSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

universe u

/-- A space `X` is *orthocompact* if every open cover has an open interior-preserving
refinement. -/
def Orthocompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : Set (Set X), (∀ V ∈ 𝒱, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ 𝒱 = univ ∧
      ∀ 𝒲 ⊆ 𝒱, IsOpen (⋂₀ 𝒲)

/-- A point-finite family of open sets is interior-preserving. -/
theorem isOpen_sInter_of_pointFinite {X : Type u} [TopologicalSpace X] {𝒱 : Set (Set X)}
    (hopen : ∀ V ∈ 𝒱, IsOpen V) (hfin : ∀ x, {V ∈ 𝒱 | x ∈ V}.Finite) {𝒲 : Set (Set X)}
    (h𝒲 : 𝒲 ⊆ 𝒱) : IsOpen (⋂₀ 𝒲) := by
  rcases (⋂₀ 𝒲).eq_empty_or_nonempty with he | ⟨z, hz⟩
  · rw [he]; exact isOpen_empty
  exact ((hfin z).subset fun W hW ↦ ⟨h𝒲 hW, mem_sInter.1 hz W hW⟩).isOpen_sInter
    fun W hW ↦ hopen W (h𝒲 hW)

/-- Every metacompact space is orthocompact. -/
theorem orthocompact_of_metacompactSpace {X : Type u} [TopologicalSpace X]
    [MetacompactSpace X] : Orthocompact X := by
  intro 𝒰 h𝒰 hcov
  obtain ⟨𝒱, h𝒱, hfin⟩ := finite_refinement h𝒰 hcov
  exact ⟨𝒱, fun V hV ↦ ⟨h𝒱.isOpen V hV, h𝒱.refines V hV⟩, h𝒱.cover,
    fun 𝒲 h ↦ isOpen_sInter_of_pointFinite h𝒱.isOpen hfin h⟩

end TopologyByExample
