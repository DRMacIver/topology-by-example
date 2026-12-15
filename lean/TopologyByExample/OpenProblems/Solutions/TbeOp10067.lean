/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.BiconnectedBridgeTree

/-!
# A biconnected space containing `βℕ` without a dispersion point (TBE-OP-10067)

The biconnected bridge tree over the totally disconnected space `βℕ` is biconnected, has no
dispersion point, and its copy of the base is a closed embedding of `βℕ`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10067

open OpenProblems.FrontierMined

/-- TBE-OP-10067: some biconnected space contains a copy of `βℕ` and has no dispersion point. -/
theorem curated100Frontier10067 : Curated100Frontier10067 :=
  ⟨BiconnectedBridgeTree (Ultrafilter ℕ), inferInstance,
    BiconnectedBridgeTree.biconnectedSpace,
    ⟨⟨_, BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding⟩⟩,
    BiconnectedBridgeTree.not_hasDispersionPoint⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10067
