/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4

/-!
# Two graphs over the interval

Each sheet will carry the topology induced by one of the two graph maps.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449

/-- The set of labels and heights. -/
abbrev R := unitInterval

/-- The ambient space of both graphs. -/
abbrev Z := R × R

/-- The point on the indicated graph at a fixed label. -/
def atGraph (d : Bool → R → R) (b : Bool) (r : R) : Z := (r, d b r)

end TopologyByExample.OpenProblems.Solutions.TbeOp0449
