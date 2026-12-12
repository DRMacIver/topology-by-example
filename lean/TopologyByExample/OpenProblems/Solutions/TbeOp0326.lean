/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.TopologicalGroups
import TopologyByExample.OpenProblems.Solutions.TbeOp0326.Blocks
import TopologyByExample.OpenProblems.Solutions.TbeOp0326.Color
import TopologyByExample.OpenProblems.Solutions.TbeOp0326.Group

/-!
# A countably tight topological group whose square fails countable tightness

We answer Comfort's Question 1A.15 in *Open Problems in Topology* and the
paratopological group question of Arhangel'skii and Tkachenko (Problem 5.2.8).

Moore's simultaneous oscillations on finite blocks give a coloring with a finite degree
bound on each row. For rectangles respecting these bounds, we can prescribe a matrix of
colors. We use the nonzero binary vectors of length two as colors. Linear tests using
these vectors, together with the degree filtration, define a Hausdorff group topology
on the direct sum of the binary planes. The matrix property gives countable tightness.
The two generators in each plane witness its failure in the square.

The oscillation argument follows J. T. Moore, *A solution to the L space problem and
related ZFC constructions*, arXiv version, Lemma 4.1 (1)–(2). See also A. Shani,
*On Moore's partition*, Theorem 9, and the fixed-width coloring in Section 5.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0326

/-- TBE-OP-0326. There exists a countably tight Hausdorff topological group whose
square fails countable tightness. -/
public theorem comfort :
    TopologicalGroups.ComfortCountablyTightGroupNonCountablyTightSquare := by
  obtain ⟨_, _, hc⟩ := exists_rowPattern Color exists_blockOsc
  exact comfort_of_rowPattern hc

/-- TBE-OP-1930. The same group gives an example among paratopological groups. -/
public theorem paratopological :
    ArhangelskiiTkachenkoGroups1.At528ZfcParaCountablyTightNonCountablyTightSquare := by
  obtain ⟨G, g, t, hG, hT, hC, hP⟩ := comfort
  exact ⟨G, g, t, continuous_mul, hT, hC, hP⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0326
