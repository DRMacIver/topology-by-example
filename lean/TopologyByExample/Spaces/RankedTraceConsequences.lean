/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceReflection
public import TopologyByExample.Spaces.RankedTraceLindelof
public import TopologyByExample.Spaces.RankedTraceCompact
public import TopologyByExample.Spaces.RankedTraceDiscrete

/-!
# Contrapositives for the trace conditions

Every compact trace has a countable base by the continuous bijection to Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem compact_second (hr : Continuous r) [CompactSpace X] :
    SecondCountableTopology X :=
  (hr.isClosedEmbedding r.injective).isEmbedding.isInducing.secondCountableTopology

theorem noncompact_of_no_hl (hr : Continuous r) (hn : ¬HereditarilyLindelofSpace X) :
    ¬ CompactSpace X := by
  intro h
  have := compact_second hr
  exact hn inferInstance

theorem noncompact_of_no_separable (hr : Continuous r) (hn : ¬SeparableSpace X) :
    ¬ CompactSpace X := by
  intro h
  have := compact_second hr
  exact hn inferInstance

theorem no_hs (hr : Continuous r) (hn : ¬SeparableSpace X) :
    ¬ HereditarilySeparableSpace (Space r) := by
  intro h
  have hh := (hs_iff hr).mp h
  obtain ⟨D, -, hc, hd⟩ :=
    HereditarilySeparableSpace.exists_countable_subset_closure (univ : Set X)
  exact hn ⟨D, hc, fun x ↦ hd (mem_univ x)⟩

end TopologyByExample.RankedTrace
