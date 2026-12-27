/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeterminingCoverSparse

/-!
# Metrizing the members of the determining cover

The countable part is second countable. All the remaining members
have at most one nonisolated point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DeterminingCover

universe u

variable {X : Type u} [TopologicalSpace X]

theorem singleton_relative {P : Set X} (x : P) (ho : IsOpen ({x.val} : Set X)) :
    IsOpen ({x} : Set P) := by
  have he : ({x} : Set P) = Subtype.val ⁻¹' ({x.val} : Set X) := by
    ext y
    exact Subtype.val_injective.eq_iff.symm
  rw [he]
  exact ho.preimage continuous_subtypeVal

theorem pieces_metric [T3Space X] [FirstCountableTopology X] {S : Set X} (hs : S.Countable)
    (hi : ∀ x ∉ S, IsOpen ({x} : Set X)) (P : Set X) (hp : P ∈ pieces S) :
    MetrizableSpace P := by
  rcases hp with (rfl | rfl | ⟨x, hx, rfl⟩)
  · have := hs.to_subtype
    infer_instance
  · have : DiscreteTopology (Sᶜ : Set X) := discreteTopology_iff_isOpen_singleton.mpr fun y ↦
      singleton_relative y (hi _ y.property)
    infer_instance
  apply punctured_metric (⟨x, Or.inl rfl⟩ : (insert x Sᶜ : Set X))
  intro y hy
  exact singleton_relative _ (hi _ (y.property.resolve_left fun he ↦ hy (Subtype.ext he)))

theorem countable_cover [T3Space X] [FirstCountableTopology X] {S : Set X} (hs : S.Countable)
    (hi : ∀ x ∉ S, IsOpen ({x} : Set X)) :
    ∃ c : Cover X, c.family.Countable ∧ ∀ P ∈ c.family, MetrizableSpace P := by
  have hc := pieces_countable hs
  refine ⟨⟨pieces S, pieces_cover S, pieces_determine hi, ?_⟩, hc, pieces_metric hs hi⟩
  exact fun _ ↦ hc.mono (fun _ h ↦ h.1)

end TopologyByExample.DeterminingCover
