/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.MichaelLine
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.Submetrizable
import Mathlib.Topology.Metrizable.Basic

/-!
# The Michael line: hereditarily paracompact, submetrizable, not perfectly normal (TBE-OP-11117)

The Michael line (the real line in which every set of irrational numbers is also open) is
hereditarily paracompact (every subspace is paracompact), and it is submetrizable: the Euclidean
topology is a coarser metrizable topology. Its closed set of rationals is not a `Gδ`, so it is
not perfectly normal.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11117

/-- The Michael line is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace MichaelLine :=
  ⟨MichaelLine.paracompactSpace_subtype⟩

/-- The Michael line is submetrizable: the Euclidean topology is coarser and metrizable. -/
theorem submetrizableSpace : SubmetrizableSpace MichaelLine := by
  refine ⟨⟨induced MichaelLine.toReal inferInstance,
    MichaelLine.continuous_toReal.le_induced, ?_⟩⟩
  let _ : TopologicalSpace MichaelLine := induced MichaelLine.toReal inferInstance
  exact IsEmbedding.metrizableSpace (f := MichaelLine.toReal) ⟨⟨rfl⟩, MichaelLine.toReal.injective⟩

/-- `TBE-OP-11117`: there is a hereditarily paracompact submetrizable space that is not perfectly
normal. -/
theorem curated100Frontier11117 : OpenProblems.FrontierMined.Curated100Frontier11117 :=
  ⟨MichaelLine, inferInstance, hereditarilyParacompactSpace, submetrizableSpace,
    MichaelLine.not_perfectlyNormalSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11117
