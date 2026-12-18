/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Questions
import TopologyByExample.Spaces.ScatterQuotients
import TopologyByExample.Spaces.ScatterReflection

/-!
# Perfectly normal scattered examples in ZFC

Collapsing one closed fibre gives a totally separated space without a clopen base.
Collapsing each of two closed fibres to a separate point gives a space in which
those points have no clopen separator.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.ScatterSolutions

open FrontierMined

/-- The one-fibre quotient is completely normal, Hausdorff and scattered. -/
public theorem op1371 : Vol1ZfcCompletelyNormalScatteredNonZd :=
  ⟨Scatter.Single, inferInstance, inferInstance, inferInstance, inferInstance,
    Scatter.Single.not_zeroDimensionalSpace⟩

/-- The same example is perfectly normal. -/
public theorem op4504 : Vol1ZfcFrontier01T6AndNotZdAndScattered :=
  ⟨Scatter.Single, inferInstance, inferInstance,
    Scatter.Single.not_zeroDimensionalSpace, inferInstance⟩

/-- The two-fibre quotient directly witnesses the equivalent question. -/
public theorem op4505 : Vol1ZfcFrontier02T6AndNotTsAndScattered :=
  ⟨Scatter.Double, inferInstance, inferInstance,
    Scatter.Double.not_totallySeparatedSpace, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.ScatterSolutions
