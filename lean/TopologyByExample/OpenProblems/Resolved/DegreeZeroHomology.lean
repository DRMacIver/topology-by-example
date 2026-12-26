/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.Theorems.DegreeZeroHomology

/-!
# Two exclusions from finite generation in degree zero

The questions ask for finite generation in all degrees. Only degree zero is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined

/-- TBE-OP-11328. Each disjoint nonempty open set requires a different component. -/
theorem noUncountableCellularityOfFg : ¬RankedTriple0321 := by
  rintro ⟨X, _, hn, h, hf⟩
  exact hn (DegreeZeroHomology.ccc_of_fg (X := X))

/-- TBE-OP-11421. All real functions have finite range and hence clopen cozero sets. -/
theorem locallyCountableFgBasicallyDisconnected : ¬RankedTriple0680 := by
  rintro ⟨X, _, hn, hf, h⟩
  exact hn (DegreeZeroHomology.basicallyDisconnected_of_fg (X := X))

end TopologyByExample.OpenProblems.Resolved
