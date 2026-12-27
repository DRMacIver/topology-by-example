/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceCovering
public import TopologyByExample.Spaces.EscapingTraceCore
public import TopologyByExample.Spaces.MooreTraceBasis
public import Mathlib.Topology.Metrizable.Urysohn

/-!
# Consequences of compactness of the closed copy

No ultrafilter escapes from a compact space. In this case the ordinary
integer extension already fills the entire space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Topology TopologicalSpace

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem paracompact_iff : ParacompactSpace M.Space ↔ CompactSpace X := by
  refine ⟨fun _ ↦ M.compact_iff.mp ?_, fun _ ↦ inferInstance⟩
  have := M.countably_compact_iff_countably_paracompact.mpr inferInstance
  exact compactSpace_of_paracompactSpace_of_countablyCompactSpace

theorem lindelof_iff [RegularSpace X] : LindelofSpace M.Space ↔ CompactSpace X :=
  ⟨fun _ ↦ M.paracompact_iff.mp inferInstance, fun _ ↦ inferInstance⟩

theorem sigma_compact_iff [RegularSpace X] : SigmaCompactSpace M.Space ↔ CompactSpace X :=
  ⟨fun _ ↦ M.lindelof_iff.mp inferInstance, fun _ ↦ inferInstance⟩

theorem core_surjective [CompactSpace X] : Function.Surjective M.includeCore := by
  rintro (x | n | a)
  · exact ⟨.old x, rfl⟩
  · exact ⟨.added n, rfl⟩
  exact (M.no_escape a).elim

theorem second_iff [RegularSpace X] :
    SecondCountableTopology M.Space ↔ CompactSpace X ∧ SecondCountableTopology X := by
  refine ⟨fun _ ↦ ⟨M.lindelof_iff.mp inferInstance,
    M.embedding.isEmbedding.secondCountableTopology⟩, ?_⟩
  rintro ⟨_, _⟩
  exact (M.core_embedding.toHomeomorphOfSurjective M.core_surjective).symm.isEmbedding
    |>.secondCountableTopology

theorem metrizable_iff : MetrizableSpace M.Space ↔ CompactSpace X ∧ MetrizableSpace X := by
  refine ⟨fun _ ↦ ⟨M.paracompact_iff.mp paracompactSpace_of_pseudoMetrizableSpace,
    M.embedding.isEmbedding.metrizableSpace⟩, ?_⟩
  rintro ⟨_, _⟩
  have := M.second_iff.mpr ⟨inferInstance, inferInstance⟩
  infer_instance

end TopologyByExample.EscapingTraces.Data
