/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceStandard
public import TopologyByExample.Spaces.EscapingTraceDevelopment
public import TopologyByExample.Spaces.EscapingTracePseudocompact
public import TopologyByExample.Theorems.CompactnessVariants

/-!
# A Moore embedding below the splitting number

Sampling a dense sequence gives the extension in ZFC at every weight
strictly below the splitting number.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Cardinal TopologicalSpace Topology Cardinals CardinalCharacteristics

variable {X : Type} [TopologicalSpace X] [RegularSpace X] [T1Space X] [SeparableSpace X]

theorem extension_small (hw : weight X < splittingNumber)
    (h : ∃ G : ℕ → Set (Set X), IsCompleteDevelopment G) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y),
      Develop.Moore Y ∧ SeparableSpace Y ∧ PseudocompactSpace Y ∧ IsClosedEmbedding e ∧
      ∀ (I : Type) (U : I → Set Y), (∀ i, IsOpen (U i) ∧ (U i).Nonempty) →
        LocallyFinite U → Finite I := by
  obtain ⟨G, hg⟩ := h
  rcases isEmpty_or_nonempty X with he | hn
  · refine ⟨X, inferInstance, id, ⟨⟨inferInstance, inferInstance⟩, hg.developable⟩,
      inferInstance, inferInstance, .id, fun I U hu _ ↦ ?_⟩
    have : IsEmpty I := ⟨fun i ↦ (hu i).2.elim fun x _ ↦ he.false x⟩
    infer_instance
  obtain ⟨M, _⟩ := choose_small hw
  exact ⟨M.Space, inferInstance, Data.Space.old, M.moore hg, inferInstance, inferInstance,
    M.embedding, fun _ ↦ M.locally_finite⟩

end TopologyByExample.EscapingTraces
