/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
public import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.HereditarySeparability
import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact

/-!
# Compacta of countable spread under MA(ℵ₁)

Each closed subspace of a compact Hausdorff space of countable spread is ccc. With countable
tightness, MA(ℵ₁) makes it separable, and countable tightness passes separability on to every
subspace.

The argument was written by Codex (OpenAI's AI model) working under the direction of Deklan
Webster. This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.CompactHausdorff

/-- Under MA(ℵ₁), a countably tight compact Hausdorff space of countable spread is hereditarily
separable. -/
theorem maAlephOne_compact_t2_countableSpread_hereditarilySeparable {X : Type*}
    [TopologicalSpace X] [CompactSpace X] [T2Space X] [CountablyTightSpace X] [CountableSpread X]
    (h : SetTheory.MartinsAxiomKappa ℵ₁) : HereditarilySeparableSpace X := by
  apply hereditarilySeparableSpace_of_separableSpace_closure
  intro A
  have : CountableSpread (closure A) := countableSpread_of_embedding
    Topology.IsEmbedding.subtypeVal
  have : CompactSpace (closure A) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : CountablyTightSpace (closure A) := CountablyTightSpace.subtype _
  exact maAlephOne_compact_t2_ccc_countablyTight_separable ccc_of_countableSpread h

end TopologyByExample.CompactHausdorff
