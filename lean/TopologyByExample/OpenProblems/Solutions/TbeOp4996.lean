/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.Spaces.KleinBottle

/-!
# Resolution of `TBE-OP-4996` (Klein bottle)

The Klein bottle `TopologyByExample.KleinBottle` is a compact, connected, homogeneous CW-complex
whose fundamental group `ℤ ⋊ ℤ` is infinite and non-abelian; by Eckmann–Hilton, it does not admit
a topological group structure. This resolves `TBE-OP-4996` affirmatively in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4996

/-- Resolution of `TBE-OP-4996`: the Klein bottle is a compact connected homogeneous CW-complex
with infinite fundamental group that does not admit a topological group structure. -/
theorem compactConnectedCwComplexesRowMUA3x035 :
    CompactConnectedCwComplexesRowMUA3x035NotFiniteFundamentalGroupAndHomogenH8D8AF4 :=
  ⟨KleinBottle, inferInstance,
    KleinBottle.not_admitsTopologicalGroupStructure,
    inferInstance,
    inferInstance,
    KleinBottle.cwComplexSpace,
    KleinBottle.not_finiteFundamentalGroupSpace,
    KleinBottle.homogeneousSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4996
