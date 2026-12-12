/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.ClosureComplementComplement
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.OpenProblems.Solutions.TbeOp5708

/-!
# Subspaces of the real line and a failure of first countability

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample

/-- A real embedding induces a compatible metric. -/
theorem embeddableInRealLine_metrizable {X : Type*} [TopologicalSpace X]
    [EmbeddableInRealLine X] : MetrizableSpace X := by
  obtain ⟨f, hf⟩ := EmbeddableInRealLine.out (X := X)
  exact hf.metrizableSpace

/-- The original fourteen-set example has the subspace topology. -/
theorem ClosureComplementSubsets.original_embeddable :
    EmbeddableInRealLine ClosureComplementSubsets.OriginalSpace :=
  ⟨Subtype.val, IsEmbedding.subtypeVal⟩

/-- Its complement also has the subspace topology. -/
theorem ClosureComplementSubsets.complement_embeddable :
    EmbeddableInRealLine ClosureComplementSubsets.ComplementSpace :=
  ⟨Subtype.val, IsEmbedding.subtypeVal⟩

/-- The direct sum fails first countability at zero. -/
theorem RealDirectSum.not_firstCountable : ¬ FirstCountableTopology RealDirectSum := by
  intro h
  exact OpenProblems.Solutions.TbeOp5708.not_isCountablyGenerated_nhds_zero inferInstance

end TopologyByExample
