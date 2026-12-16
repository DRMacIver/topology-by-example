/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.Spaces.UltrafilterChain

/-!
# Complete normality and countable compactness without sequential compactness

The ultrafilter chain solves TBE-OP-4832. Its specializations are essential to the example,
since complete normality here is the unbundled property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4832

/-- The discrete naturals inside the chain give a sequence without a convergent subsequence. -/
public theorem proved : FrontierMined.OtherPropsFrontier02T5AndCountCompactAndNotSeqCompact :=
  ⟨UltrafilterChain, inferInstance, UltrafilterChain.completelyNormalSpace,
    UltrafilterChain.countablyCompactSpace, UltrafilterChain.not_seqCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4832
