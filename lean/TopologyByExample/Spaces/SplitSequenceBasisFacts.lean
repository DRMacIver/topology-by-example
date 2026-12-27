/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceUniform
public import TopologyByExample.Spaces.SplitSequenceCompact

/-!
# Basic descriptions of the fan

The cell embeddings, special points and compact tails are recorded
together. With discrete fibres and separate patches one base has
both countability and uniformity properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Space TopologicalSpace Topology TransversalFans

variable {X F : Type} [TopologicalSpace F] (M : Data X F)

theorem cell (u : X × ℕ) :
    IsOpenEmbedding (site (M := M) u) ∧ IsClopen (range (site (M := M) u)) :=
  ⟨M.site_embedding u, M.site_clopen u⟩

theorem specials : IsClosed M.special ∧ IsDiscrete M.special ∧
    ∀ S ⊆ M.special, IsClosed S :=
  ⟨M.special_closed, M.special_discrete, fun _ hs ↦ closed_special hs⟩

theorem compact_tails [CompactSpace F] :
    (∀ u, IsCompact (range (site (M := M) u))) ∧
      (∀ x k, IsCompact (M.row x k)) ∧ ∀ d k, IsCompact (M.ray d k) :=
  ⟨M.compact_cell, M.compact_row, M.compact_ray⟩

theorem uniform_basis [DiscreteTopology F] (h : M.SeparatePatches) :
    IsTopologicalBasis M.layers ∧ (∀ p, {V ∈ M.layers | p ∈ V}.Countable) ∧
      WeaklyUniform M.layers :=
  ⟨M.layers_basis, h.point_countable, h.weakly_uniform⟩

end TopologyByExample.SplitSequences.Data
