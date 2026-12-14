/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CompactOpenQuestions
import TopologyByExample.Spaces.CompleteErdosInfinityHomeomorphisms

/-!
# Compact-open composition on the complete Erdős dispersion space

Norm-preserving conditional coordinate swaps of complete dyadic Erdős space
extend over the point at infinity. A swap of two far coordinates is uniformly small, and a second
swap of the first coordinate with a far one fixes the bounded part of any compact set, but their
composite moves a fixed point a definite distance. The proof is
`TopologyByExample.CompleteErdosInfinity.not_compactOpenHomeoGroup`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5963

/-- TBE-OP-5963. Composition is not continuous in the compact-open homeomorphism group of the
complete Erdős dispersion space. -/
public theorem disproved : ¬ CompactOpenQuestions.CompactOpenGroupCompleteErdosDispersionSpace :=
  TopologyByExample.CompleteErdosInfinity.not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5963
