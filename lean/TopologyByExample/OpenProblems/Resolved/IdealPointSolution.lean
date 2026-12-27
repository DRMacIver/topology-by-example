/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointExamples
public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces

/-!
# Counterexamples to two questions on D-spaces of pointwise functions

The one-point space of the ranked ideal is Tychonoff. Its real function
space is Lindelöf and hence normal, and contains a closed copy of a
non-D ideal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.IdealPoint

open CpTheoryAndFunctionSpaces TopologyByExample.IdealPoint.Ranked

/-- TBE-OP-0430. Lindelöfness of a real function space with the pointwise
topology does not imply the D-property. -/
theorem lindelof_counterexample : ¬ CpLindelofImpliesDSpace :=
  fun h ↦ not_d (h family.Domain inferInstance lindelof)

/-- TBE-OP-2276. The same function space is normal. -/
theorem normal_counterexample : ¬ CpNormalImpliesDSpace :=
  fun h ↦ not_d (h family.Domain inferInstance normal)

end TopologyByExample.OpenProblems.Resolved.IdealPoint
