/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.SetTheoreticFlagship

/-!
# Two formulations of the starcompact Moore space problem

Both formulations choose finitely many members of an open cover and require
the star of their union to cover the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.StarcompactMoore

/-- TBE-OP-2213 and TBE-OP-1297 use the same star condition. -/
public theorem op2213 : GeneralAndOrdered.BonanzingaMatveevOneHalfStarcompactMoore ↔
    SetTheoreticFlagship.ReedStarcompactMooreCompact :=
  Iff.rfl

end TopologyByExample.OpenProblems.Resolved.StarcompactMoore
