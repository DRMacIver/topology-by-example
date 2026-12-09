/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.LargeSimple
public import TopologyByExample.OpenProblems.Solutions.TbeOp0244.Wreath

/-!
# Failure of the separable metrizable quotient property

Peng's Theorem A.2 in arXiv:2211.06831 gives stronger cardinal bounds for quotients.
For the catalogue question, a circle power acted on by a large discrete simple group suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0244

/-- A locally compact Hausdorff group containing a circle need not admit any
infinite separable metrizable quotient group. -/
theorem disproved :
    ¬ TopologicalGroups.LeidermanMorrisTkachenkoSeparableQuotientLocallyCompact := by
  obtain ⟨D, _, hs, hc⟩ := exists_large_simple_group
  exact disproved_of_large_simple D hc

end TopologyByExample.OpenProblems.Solutions.TbeOp0244
