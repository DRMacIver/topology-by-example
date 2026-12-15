/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.UltraCopies

/-!
# A countably tight, sequentially discrete space that is not countably metacompact (TBE-OP-10521)

The space `TopologyByExample.UltraCopies` of isolated reals together with countably many copies
of each free ultrafilter on `ℝ` containing a countable set is countably tight and sequentially
discrete but not countably metacompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10521

/-- TBE-OP-10521: isolated reals together with countably many copies of each free ultrafilter on
`ℝ` containing a countable set form a countably tight, sequentially discrete space that is not
countably metacompact. -/
theorem curated100Frontier10521 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10521 :=
  ⟨UltraCopies, inferInstance, UltraCopies.countablyTightSpace,
    UltraCopies.sequentiallyDiscreteSpace, UltraCopies.not_countablyMetacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10521
