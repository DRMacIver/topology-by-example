/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Spaces.OscillatingSupports
import TopologyByExample.Theorems.DowkerTransfers
import TopologyByExample.Theorems.UniformConeCovering
import TopologyByExample.Theorems.UniformConeTransfers
import TopologyByExample.Theorems.AttachedLinesCovers

/-!
# A meta-Lindelöf cut-point space without the D-property

The oscillating supports space embeds as a closed subspace of its uniform
cone, and the cone embeds as a closed subspace after attaching lines.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- Attaching lines to the cone on the space of oscillating supports gives a
ZFC witness for TBE-OP-11467. -/
theorem op11467 : FrontierMined.RankedTriple0855 := by
  have := OscillatingSupports.hereditarilyLindelof
  have := UniformCone.t1Space (X := OscillatingSupports.Space)
  have := UniformCone.injectivelyPathConnectedSpace_any (X := OscillatingSupports.Space)
  have := (UniformCone.lindelofSpace_iff (X := OscillatingSupports.Space)).mpr inferInstance
  have := para_of_lindelof (X := UniformCone OscillatingSupports.Space)
  refine ⟨AttachedLines (UniformCone OscillatingSupports.Space), inferInstance,
    AttachedLines.cutPointSpace, AttachedLines.metaLindelof_iff.mpr meta_of_para, fun h ↦ ?_⟩
  exact OscillatingSupports.not_vanDouwenDSpace
    ((h.of_closedEmbedding AttachedLines.closedEmbedding).of_closedEmbedding
      UniformCone.isClosedEmbedding_base)

end TopologyByExample.OpenProblems.Resolved
