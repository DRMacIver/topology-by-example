/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.SequenceLinePreimageInBetaD
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.Metacompactness

/-!
# The preimage of the diagonal sequence line in `βD` is not metacompact (TBE-OP-10525)

This Hausdorff space is extremally disconnected and locally compact, hence locally relatively
compact (in a Hausdorff space a compact neighbourhood has a compact closure), and it is not
countably metacompact, hence not metacompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10525

/-- The space is locally relatively compact. -/
theorem locallyRelativelyCompactSpace :
    LocallyRelativelyCompactSpace SequenceLinePreimageInBetaD := by
  have := SequenceLinePreimageInBetaD.locallyCompactSpace
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, hU, hxU, hc⟩ :=
    exists_isOpen_superset_and_isCompact_closure (isCompact_singleton (x := x))
  exact ⟨U, hU, hxU rfl, hc⟩

/-- The space is not metacompact. -/
theorem not_metacompactSpace : ¬ MetacompactSpace SequenceLinePreimageInBetaD := fun _ ↦
  SequenceLinePreimageInBetaD.not_countablyMetacompactSpace inferInstance

/-- `TBE-OP-10525`: there is an extremally disconnected, locally relatively compact space that is
not metacompact. -/
theorem curated100Frontier10525 : OpenProblems.FrontierMined.Curated100Frontier10525 :=
  ⟨SequenceLinePreimageInBetaD, inferInstance, SequenceLinePreimageInBetaD.extremallyDisconnected,
    locallyRelativelyCompactSpace, not_metacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10525
