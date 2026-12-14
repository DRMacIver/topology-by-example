/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.Theorems.DispersionDoubleFixed

/-!
# Resolution of TBE-OP-5592

The two-point double of the complete Erdős dispersion space has the fixed-point property:
it is covered by two continuous copies of the complete Erdős dispersion space meeting at
the common dispersion point, so `CompleteErdosInfinity.fixed_of_branches` applies directly.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

/-- Resolution of `TBE-OP-5592`: the dispersion-point double has the fixed-point property. -/
theorem tbe_op_5592 :
    FrontierMined.PartialMatchDispersionPointDoubleHasFixedPointProperty :=
  DispersionDouble.fixedPointProperty

end TopologyByExample.OpenProblems.Solutions
