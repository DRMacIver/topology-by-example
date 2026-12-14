/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CompactOpenQuestions
import TopologyByExample.Spaces.DispersionDoubleHomeomorphisms

/-!
# Compact-open composition on the two-point Erdős dispersion double

Norm-preserving conditional coordinate swaps of complete dyadic Erdős space, extended over the
point at infinity, preserve the displacement defining the double and so act on both copies at
once. The composition argument for the complete Erdős dispersion space then applies. The proof
is `TopologyByExample.DispersionDouble.not_compactOpenHomeoGroup`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5971

/-- TBE-OP-5971. Composition is not continuous in the compact-open homeomorphism group of the
two-point Erdős dispersion double. -/
public theorem disproved : ¬ CompactOpenQuestions.CompactOpenGroupDispersionPointDouble :=
  DispersionDouble.not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5971
