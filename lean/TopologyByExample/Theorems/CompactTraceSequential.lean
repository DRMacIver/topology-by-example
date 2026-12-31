/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactClusterSelection
public import TopologyByExample.Theorems.CompactTests

/-!
# Sequentiality from compact traces in KC spaces

When closedness can be tested on compact subspaces, the KC condition
makes compact traces of sequentially closed sets sufficient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CompactRefinements

variable {X : Type*} [TopologicalSpace X] [CompactlyCoherentSpace X] [KCSpace X]

/-- Discrete layers or the Δ property make each compact trace compact.
The KC condition makes each such trace closed. -/
theorem sequential_of_compact_traces (h : DeltaSetSpace X ∨ SigmaDiscreteSpace X) :
    SequentialSpace X := by
  constructor
  intro A ha
  rw [CompactlyCoherentSpace.isClosed_iff]
  intro C hc
  have he : (Subtype.val : C → X) ⁻¹' A = Subtype.val ⁻¹' (A ∩ C) :=
    Set.ext fun x ↦ ⟨fun hx ↦ ⟨hx, x.property⟩, fun hx ↦ hx.1⟩
  rw [he]
  exact (KCSpace.isClosed_of_isCompact _ (compact_inter h ha hc)).preimage
    continuous_subtypeVal

/-- A KC k₁-space admitting a countable discrete decomposition is sequential. -/
theorem sequential_layers [SigmaDiscreteSpace X] : SequentialSpace X :=
  sequential_of_compact_traces (.inr inferInstance)

/-- A KC k₁-space with the Δ property is sequential. -/
theorem sequential_delta (h : DeltaSetSpace X) : SequentialSpace X :=
  sequential_of_compact_traces (.inl h)

end TopologyByExample.CompactRefinements
