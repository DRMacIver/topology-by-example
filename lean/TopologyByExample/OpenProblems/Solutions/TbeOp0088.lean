/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0088.Bing
public import TopologyByExample.OpenProblems.Solutions.TbeOp0088.Selection

/-!
# Weakly chainable hereditarily indecomposable continua

For Lewis's question, a vertical selection argument transfers arbitrarily fine
interval maps to the image. The resulting chainability gives the identification
with the pseudo-arc by Bing's chain argument.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.TierS.Op0088

open Opit2Ch18To37

/-- A weakly chainable hereditarily indecomposable continuum is homeomorphic to
the pseudo-arc. -/
theorem lewis : LewisHereditarilyIndecomposableWeaklyChainableIsPseudoArc := by
  intro X _ hi hw
  have : TopologicalSpace.MetrizableSpace X := hw.1.2
  let _ := TopologicalSpace.metrizableSpaceMetric X
  exact bing hi (chainable hi hw)

end TopologyByExample.OpenProblems.TierS.Op0088
