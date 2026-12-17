/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.GchConsistency
public import TopologyByExample.Cardinals.LargePowerBranchClassification
public import TopologyByExample.OpenProblems.FrontierMined.Admissions

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedAdmissions`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: ClassicSix.lean
section _Consolidated_001

/-!
# A conditional witness for the first-countable order 01122102

Under GCH, simultaneous splitting on finite tuples of branches supplies
a first-countable Hausdorff space whose cellularity and Lindelöf degree
are both the continuum but whose density is strictly greater.
This gives the positive side of TBE-OP-11191. The ZFC question remains open here.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample.Cardinals

namespace TopologyByExample.OpenProblems.Solutions.ClassicSix

/-- The branch construction under GCH realises the specified order. -/
theorem smallDegree (h : GCH.{0}) :
    FrontierMined.FirstCountableSmallCellularityAndDegree :=
  Coverage.smallDegree_of_gch h

assert_standard_axioms smallDegree

end TopologyByExample.OpenProblems.Solutions.ClassicSix

end
end _Consolidated_001
