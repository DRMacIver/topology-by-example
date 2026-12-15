/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CompactOpenQuestions
import TopologyByExample.Spaces.CollapsedErdosInfinityHomeomorphisms

/-!
# Compact-open composition on the collapsed Erdős dispersion space

The collapsed set is closed and discrete, so apart from infinity it has bounded
norm. Conditional coordinate swaps restricted to points with many coordinates equal to one fix it
and descend to the collapse, and the composition argument for the complete Erdős dispersion space
goes through. The proof is `TopologyByExample.CollapsedErdosInfinity.not_compactOpenHomeoGroup`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5961

/-- TBE-OP-5961. Composition is not continuous in the compact-open homeomorphism group of the
collapsed Erdős dispersion space. -/
public theorem disproved : ¬ CompactOpenQuestions.CompactOpenGroupCollapsedErdosDispersionSpace :=
  TopologyByExample.CollapsedErdosInfinity.not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5961
