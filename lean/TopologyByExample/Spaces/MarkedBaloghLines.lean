/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedBalogh
public import TopologyByExample.Theorems.AttachedLineSeparation
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.LeafBundle031
import TopologyByExample.Theorems.Paracompactness
import Mathlib.Tactic.TypeStar

/-!
# A Dowker space of countable π-character

Attaching lines gives countable local π-bases without losing normality
or the obstruction to countable paracompactness. Apply this to the
marked Balogh space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Topology

namespace TopologyByExample

universe u

/-- The attached lines of a Dowker space form another Dowker space. -/
theorem DowkerSpace.attachedLines {X : Type*} [TopologicalSpace X] (h : DowkerSpace X) :
    DowkerSpace (AttachedLines X) := by
  have := h.1.1
  have := h.1.2
  refine ⟨⟨AttachedLines.normal, AttachedLines.t2⟩, fun _ ↦ h.2 ?_⟩
  exact AttachedLines.closedEmbedding.countablyParacompactSpace

/-- Every Dowker space embeds as a closed subspace of a Dowker space of countable π-character. -/
theorem DowkerSpace.exists_closedEmbedding {X : Type u} [TopologicalSpace X] (h : DowkerSpace X) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), DowkerSpace Y ∧ CountablePiCharacter Y ∧
      ∃ f : X → Y, IsClosedEmbedding f :=
  ⟨AttachedLines X, inferInstance, h.attachedLines, AttachedLines.countablePiCharacter,
    AttachedLines.zeroSection, AttachedLines.closedEmbedding⟩

/-- Attaching lines to the marked Balogh space realises both properties in ZFC. -/
theorem MarkedBalogh.dowker_countablePiCharacter :
    DowkerSpace (AttachedLines MarkedBalogh.Space) ∧
      CountablePiCharacter (AttachedLines MarkedBalogh.Space) := by
  have h : DowkerSpace MarkedBalogh.Space :=
    ⟨⟨inferInstance, inferInstance⟩, fun _ ↦ not_countablyMetacompact inferInstance⟩
  exact ⟨h.attachedLines, AttachedLines.countablePiCharacter⟩

end TopologyByExample
