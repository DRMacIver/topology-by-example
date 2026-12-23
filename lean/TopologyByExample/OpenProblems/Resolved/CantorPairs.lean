/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.Spaces.CantorPairs

/-!
# A locally compact semi-Hausdorff space that is not Baire (TBE-OP-11314)

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample.CantorPairs

namespace TopologyByExample.OpenProblems.Solutions.CantorPairs

/-- TBE-OP-11314: some locally compact semi-Hausdorff space is not a Baire space. -/
theorem rankedTriple0251 : FrontierMined.RankedTriple0251 :=
  ⟨Pairs, inferInstance, not_baireSpace, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.CantorPairs
