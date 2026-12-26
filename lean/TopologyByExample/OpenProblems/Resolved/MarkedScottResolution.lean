/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
public import TopologyByExample.Spaces.MarkedScottSums

/-!
# A Lindelöf Scott space without the k-Lindelöf property

Use the marked Scott sum with aleph one simultaneously chosen marks.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.MarkedScottSums

open FrontierMined TopologyByExample.MarkedScottSum

/-- TBE-OP-11426. A k-cover can fail to have a countable k-subcover in a Lindelöf Scott space. -/
theorem triple685 : RankedTriple0685 :=
  ⟨Space marks, inferInstance, not_kLindelof marks_uncountable,
    IsMarking.lindelof marks_admissible, scott⟩

end TopologyByExample.OpenProblems.Resolved.MarkedScottSums
