/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.Theorems.ApproachSpaceExponentiability

/-!
# Solution to `TBE-OP-4642` (Clementino–Hofmann exponentiable approach space criterion)

The proof lives in `TopologyByExample.ApproachSpaceExponentiability`; this file applies it to
the catalogue statement `ClementinoHofmannExponentiableApproachSpaceCriterion`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Solutions

/-- `TBE-OP-4642`: Every exponentiable approach space satisfies the Clementino–Hofmann
ultrafilter splitting criterion (Hofmann & Seal 2015, Theorem 6.1). -/
theorem tbe_op_4642 : ClementinoHofmannExponentiableApproachSpaceCriterion :=
  TopologyByExample.ApproachSpaceExponentiability.exponentiable_splitting_criterion

end TopologyByExample.OpenProblems.Solutions
