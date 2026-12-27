/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.FreeGroup.PolishTests
public import TopologyByExample.Theorems.Banach.FreeGroup.Lift
public import TopologyByExample.Theorems.Banach.Unitary.Detect

/-!
# Unitary representability of free groups on spaces with separable metric images

Given an identity neighborhood, take its Polish test and lift it
using a continuous section on the Polish group. Combine these
representations over all neighborhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach.Markov

universe u v w z

open scoped Oscillation.Strong

variable {G : Type u} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
variable {X : Type z} [TopologicalSpace X] {ι : X → G}
variable [T2Space G]

/-- A group free on a space whose continuous metric images are separable
is a topological subgroup of a unitary group with the strong topology. -/
theorem exists_embedding (hi : Continuous ι) (hgen : Subgroup.closure (range ι) = ⊤)
    (hu : Universal.{u, 0, z} ι) (hs : SeparableImages.{u, z} X) :
    ∃ (H : Type u) (_ : NormedAddCommGroup H) (_ : InnerProductSpace ℂ H)
      (_ : CompleteSpace H) (ρ : G →* (H ≃ₗᵢ[ℂ] H)), IsEmbedding ρ := by
  refine Oscillation.Strong.exists_unitary_of_tests.{u, 0} fun V hV ↦ ?_
  obtain ⟨P, _, _, _, _, π, hc, hv⟩ := polish_test hi hgen hs hV
  obtain ⟨E, _, _, _, _, ρ, hρ, h⟩ := unitary_test hi hgen hu hc
  exact ⟨E, inferInstance, inferInstance, inferInstance, ρ, hρ, h hv⟩

/-- In particular the conclusion holds for any compact generating space. -/
theorem exists_embedding_of_compact [CompactSpace X] (hi : Continuous ι)
    (hgen : Subgroup.closure (range ι) = ⊤) (hu : Universal.{u, 0, z} ι) :
    ∃ (H : Type u) (_ : NormedAddCommGroup H) (_ : InnerProductSpace ℂ H)
      (_ : CompleteSpace H) (ρ : G →* (H ≃ₗᵢ[ℂ] H)), IsEmbedding ρ := by
  refine exists_embedding hi hgen hu ?_
  intro Y _ f hf
  exact (isCompact_range hf).isSeparable

end TopologyByExample.Banach.Markov
