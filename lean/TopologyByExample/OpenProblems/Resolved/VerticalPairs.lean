/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.Spaces.VerticalPairs.Example

/-!
# Erdős's vertical-line two-point problem

B. D. Garrett's paper on connected sets containing no nondegenerate
connected simple graph (Proc. Amer. Math. Soc. 113 (1991), 451–459)
is reported to settle this question. The proof here is independent.
It uses a binary tree of marked verticals and Mycielski's theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.VerticalPairs

/-- TBE-OP-2525. -/
theorem proved :
    PearlTopologyProceedings2.RudinG1ErdosTwoPointVerticalLineConnectedPlaneSet :=
  TopologyByExample.VerticalPairs.exists_vertical_pairs

end TopologyByExample.OpenProblems.Solutions.VerticalPairs
