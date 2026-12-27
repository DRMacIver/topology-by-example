/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceWitnesses
public import TopologyByExample.Theorems.EscapingMoreComplete
public import TopologyByExample.Theorems.LeafBundle026

/-!
# Completeness tests in escaping trace extensions

A complete sequence of covers detects escaping ultrafilters. For adapted
extensions of Tychonoff developable spaces this gives equivalent tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Topology Filter

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem avoids_cech [h : CechCompleteSpace X] : M.Avoidance := by
  obtain ⟨U, hu, hc⟩ := h.covers
  refine ⟨fun n x ↦ interior (U n x), fun n x ↦
    ⟨isOpen_interior, mem_interior_iff_mem_nhds.mpr (hu n x)⟩, ?_⟩
  intro a
  by_contra! hn
  apply a.property.2
  refine hc _ fun n ↦ ?_
  obtain ⟨x, hx⟩ := hn n
  exact ⟨x, mem_of_superset hx interior_subset⟩

theorem develops_iff_cech [Develop.Developable X] [T2Space X] [CompletelyRegularSpace X]
    (ha : M.Adapted) :
    (IsGδ (Set.diagonal M.Space) ↔ CechCompleteSpace M.Space) ∧
    (CechCompleteSpace M.Space ↔ CechCompleteSpace X) ∧
    (CechCompleteSpace X ↔ Develop.Developable M.Space) := by
  have : CompletelyRegularSpace M.Space := M.regular_of_adapted ha
  have h₁ : IsGδ (Set.diagonal M.Space) → CechCompleteSpace M.Space := OpenClusters.cech_complete
  have h₂ : CechCompleteSpace M.Space → CechCompleteSpace X :=
    fun _ ↦ CechCompleteSpace.of_closedEmbedding M.embedding
  have h₃ : CechCompleteSpace X → Develop.Developable M.Space :=
    fun _ ↦ M.developable_iff.mpr ⟨inferInstance, M.avoids_cech⟩
  have h₄ : Develop.Developable M.Space → IsGδ (Set.diagonal M.Space) := fun _ ↦ Develop.diagonal
  exact ⟨⟨h₁, h₄ ∘ h₃ ∘ h₂⟩, ⟨h₂, h₁ ∘ h₄ ∘ h₃⟩, ⟨h₃, h₂ ∘ h₁ ∘ h₄⟩⟩

theorem not_diagonal [Develop.Developable X] [T2Space X] [CompletelyRegularSpace X]
    (ha : M.Adapted) (hi : ¬∃ G : ℕ → Set (Set X), IsCompleteDevelopment G) :
    ¬IsGδ (Set.diagonal M.Space) := by
  obtain ⟨h₁, h₂, h₃⟩ := M.develops_iff_cech ha
  exact fun h ↦ hi (M.complete_iff.mp (h₃.mp (h₂.mp (h₁.mp h))))

end TopologyByExample.EscapingTraces.Data
