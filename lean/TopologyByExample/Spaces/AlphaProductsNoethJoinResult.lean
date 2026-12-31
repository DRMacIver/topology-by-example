/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaProductsNoethJoinProfile
public import TopologyByExample.Spaces.AlphaProductsNoethJoinTransfer
import TopologyByExample.Spaces.OrdinalPair
import TopologyByExample.Operators.CoherentRetract

/-!
# A Baire hyperconnected extension preserving all α-properties

Every nonempty space embeds in the new space as a closed subspace.
The extension is nonsequential, with exactly the five α-properties
of the original. Compactness, compact generation and a countable
network are retained when present.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.OrdinalJoin

/-- The old ordinal pair prevents coherence of the extension. -/
theorem not_coherent {Y : Type} [TopologicalSpace Y] [Nonempty Y] :
    ¬CoherentSpace (Point Y) := by
  intro h
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  exact OrdinalPair.not_coherent (coherentSpace_of_retract (copy y) collapse
    (copy_continuous y) collapse_continuous (left y))

/-- The endpoint replacement preserves the complete α-profile. -/
theorem extension (Y : Type) [TopologicalSpace Y] [Nonempty Y] :
    IsClosedEmbedding (tip (Y := Y)) ∧
    PreirreducibleSpace (Point Y) ∧ BaireSpace (Point Y) ∧ ¬SequentialSpace (Point Y) ∧
    ¬CoherentSpace (Point Y) ∧ (T1Space Y → T1Space (Point Y)) ∧
    (CompactSpace Y → CompactSpace (Point Y)) ∧
    (CompactlyGeneratedSpace Y → CompactlyGeneratedSpace (Point Y)) ∧
    (CountableNetwork Y → CountableNetwork (Point Y)) ∧
    ∀ k, Alpha.Space k (Point Y) ↔ Alpha.Space k Y := by
  refine ⟨⟨tip_embedding, ?_⟩, inferInstance, inferInstance, not_sequential, not_coherent,
    fun _ ↦ inferInstance, fun _ ↦ inferInstance, fun _ ↦ generated, network, alpha_iff⟩
  simpa only [Set.image_univ] using (closed_tips (Y := Y) isClosed_univ)

end TopologyByExample.OrdinalJoin
