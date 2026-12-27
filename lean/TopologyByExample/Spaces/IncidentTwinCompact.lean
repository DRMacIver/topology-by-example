/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinProfile
public import TopologyByExample.Spaces.IncidentTwinBounded

/-!
# Compact subsets have countable size

Each bounded level of new points meets a compact set in a finite
set, and the old trace is a countable compactum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Topology Space

variable (G : Graph)

theorem compact_countable {K : Set G.Space} (hk : IsCompact K) : K.Countable := by
  have hc := G.base.compact_countable (G.old_embedding.isCompact_preimage hk)
  have hh (n) : (K ∩ G.low n).Finite := by
    apply (hk.inter_right (G.low_closed (Subset.refl (G.low n)))).finite
    refine G.nodes_discrete ?_
    rintro _ ⟨_, e, i, rfl, _⟩
    exact ⟨e, i, rfl⟩
  apply ((hc.image old).union (countable_iUnion fun n ↦ (hh n).countable)).mono
  intro x hx
  cases x with
  | old x => exact Or.inl (mem_image_of_mem _ hx)
  | node e i =>
    exact Or.inr (mem_iUnion.mpr ⟨G.level e + 1, hx, e, i, rfl, Nat.lt_succ_self _⟩)

theorem not_completely_normal (h : G.base.LargeSample) : ¬CompletelyNormalSpace G.Space :=
  fun _ ↦ G.base.not_completely_normal h
    G.old_embedding.isEmbedding.isInducing.completelyNormalSpace

end TopologyByExample.IncidentTwins.Graph
