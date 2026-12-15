/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CompactOpenQuestions
import TopologyByExample.Spaces.ErdosNormExtensionHomeomorphisms

/-!
# Compact-open composition on the Erdős norm-graph extension

Conditional coordinate swaps of complete dyadic Erdős space are the identity
near the adjoined point, so they act on the extension. A swap of two far coordinates is uniformly
close to the identity in the product uniformity, and a second swap of the first coordinate with a
far one fixes any prescribed compact set, but their composite moves a fixed point out of a fixed
neighbourhood. The proof is `TopologyByExample.ErdosNormExtension.not_compactOpenHomeoGroup`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5973

/-- TBE-OP-5973. Composition is not continuous in the compact-open homeomorphism group of the
Erdős norm-graph extension. -/
public theorem disproved : ¬ CompactOpenQuestions.CompactOpenGroupErdosNormExtension :=
  TopologyByExample.ErdosNormExtension.not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5973
