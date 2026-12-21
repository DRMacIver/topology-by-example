/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# Normality of Σ-products

The two questions about dependence on the base point use the same support condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.SigmaProductBasePoint

/-- Expanding the countable-support product gives Pearl's P18 verbatim. -/
theorem sigmaProduct :
    RecentProgress3Part2.VanDouwenSigmaProductNormalityDependsOnBasePoint ↔
      PearlTopologyProceedings1.PearlP18SigmaProductNormalityDependsBasePoint :=
  Iff.rfl

end TopologyByExample.OpenProblems.Resolved.SigmaProductBasePoint
