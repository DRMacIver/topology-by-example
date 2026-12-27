/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.FreeGroup.Representable
public import TopologyByExample.Theorems.Banach.FreeGroup.SmallImages
public import TopologyByExample.Theorems.MarkovFree

/-!
# Hilbert space representations for the canonical free topological group

The condition on metric images is inherited in particular from
weak Lindelöfness, pseudocompactness or countable extent.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach.Markov

universe u v w z

open scoped Oscillation.Strong

variable (X : Type u) [TopologicalSpace X] [T35Space X]

/-- A realization of the Markov free topological group as a subgroup
of a strong unitary group. -/
theorem _root_.TopologyByExample.FreeTopGroup.exists_unitary_embedding
    (h : SeparableImages.{u, u} X) :
    ∃ (H : Type u) (_ : NormedAddCommGroup H) (_ : InnerProductSpace ℂ H)
      (_ : CompleteSpace H) (ρ : FreeTopGroup X →* (H ≃ₗᵢ[ℂ] H)), IsEmbedding ρ := by
  refine exists_embedding FreeTopGroup.continuous_ι FreeTopGroup.closure_range_ι ?_ h
  intro L _ _ _ _ f hf
  exact FreeTopGroup.markov.2.2.2 L f hf

/-- In particular this applies to every compact Hausdorff generating space. -/
theorem _root_.TopologyByExample.FreeTopGroup.exists_unitary_embedding_of_weaklyLindelof
    [WeaklyLindelofSpace X] :
    ∃ (H : Type u) (_ : NormedAddCommGroup H) (_ : InnerProductSpace ℂ H)
      (_ : CompleteSpace H) (ρ : FreeTopGroup X →* (H ≃ₗᵢ[ℂ] H)), IsEmbedding ρ :=
  FreeTopGroup.exists_unitary_embedding X (@SeparableImages.of_weaklyLindelof.{u, u} X _ _)

end TopologyByExample.Banach.Markov
