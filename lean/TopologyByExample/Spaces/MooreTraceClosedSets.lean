/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceClosure
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.Disconnectedness

/-!
# Closed sets and scatteredness in integer extensions

A set is a Gδ if and only if its old part is a Gδ in the original topology.
The scatteredness test also reduces to the old copy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces.Data

open Set Space Topology

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem gdelta_iff (S : Set M.Space) : IsGδ S ↔ IsGδ (old ⁻¹' S) := by
  refine ⟨fun h ↦ h.preimage M.old_continuous, fun h ↦ ?_⟩
  obtain ⟨U, hu, he⟩ := h.eq_iInter_nat
  let T := {n : ℕ | added n ∉ S}
  have h₁ : IsGδ (⋂ n, (old '' (U n)ᶜ : Set M.Space)ᶜ) :=
    .iInter_of_isOpen fun n ↦ (M.old_closed _ (hu n).isClosed_compl).isOpen_compl
  have h₂ : IsGδ (⋂ n : T, ({added n.val} : Set M.Space)ᶜ) :=
    .iInter_of_isOpen fun n ↦ (M.singleton_closed _).isOpen_compl
  convert h₁.inter h₂ using 1
  ext p
  cases p with
  | old x =>
    have hx : old x ∈ S ↔ ∀ n, x ∈ U n := by
      rw [← mem_preimage, he, mem_iInter]
    simp [hx, mem_image]
  | added n =>
    simp only [mem_inter_iff, mem_iInter, mem_compl_iff, mem_image, mem_singleton_iff]
    constructor
    · intro hn
      exact ⟨fun _ ⟨_, _, h⟩ ↦ (by cases h), fun i h ↦ i.property (Space.added.inj h ▸ hn)⟩
    intro h
    by_contra hn
    exact h.2 ⟨n, hn⟩ rfl

instance [GDeltaSpace X] : GDeltaSpace M.Space :=
  ⟨fun S hs ↦ (M.gdelta_iff S).mpr (GDeltaSpace.out (hs.preimage M.old_continuous))⟩

theorem gdelta_space_iff : GDeltaSpace M.Space ↔ GDeltaSpace X :=
  ⟨fun _ ↦ GDeltaSpace.of_isInducing M.embedding.isEmbedding.isInducing, fun _ ↦ inferInstance⟩

instance [ScatteredSpace X] : ScatteredSpace M.Space := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases h : ∃ n, added n ∈ S
  · obtain ⟨n, hn⟩ := h
    exact ⟨added n, hn, _, (M.singleton_open n).mem_nhds rfl, inter_subset_left⟩
  refine ScatteredSpace.exists_isolated_of_isEmbedding M.embedding.isEmbedding ?_ hs
  rintro (x | n) hp
  · exact mem_range_self _
  exact (h ⟨n, hp⟩).elim

theorem scattered_iff : ScatteredSpace M.Space ↔ ScatteredSpace X :=
  ⟨fun _ ↦ ScatteredSpace.of_injective M.old_injective M.old_continuous, fun _ ↦ inferInstance⟩

end TopologyByExample.MooreTraces.Data
