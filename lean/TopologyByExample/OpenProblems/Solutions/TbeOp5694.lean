/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ

/-!
# TBE-OP-5694: the oscillatory punctiform graph is punctiform

We prove `FrontierMined.PartialMatchOscillatoryPunctiformGraphHasPunctiform`: every compact
connected subset of the oscillatory graph has at most one point. This is the library's
`OscillatoryGraph.subsingleton_of_isCompact_of_isPreconnected`: a compact connected subset of the
graph projects to a compact interval on which the oscillating function would have to be
continuous, which it is not on any nondegenerate interval.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5694

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5694 holds: the oscillatory punctiform graph is punctiform. -/
theorem proved : FrontierMined.PartialMatchOscillatoryPunctiformGraphHasPunctiform :=
  ⟨fun _ hK hKc ↦ OscillatoryGraph.subsingleton_of_isCompact_of_isPreconnected hK hKc⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5694
