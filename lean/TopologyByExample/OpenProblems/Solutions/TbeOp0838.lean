/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Solutions.TbeOp0838.Match

/-!
# A function space with no dense zero-dimensional subspace

For Tkachuk's *A Cₚ-Theory Problem Book*, volume 1, Problem 4.3.1, take the
subspace of a cube consisting of the rows of an interval-valued matrix. Below
the diagonal each countable projection can be prescribed arbitrarily, so every
real-valued continuous function on the row set extends to the cube with
countable support. Above the diagonal a strong coloring based on ordinal walks
realizes countable matrices between the disjoint parts of pairs of supports.

A clopen neighborhood in a dense zero-dimensional family would force a missing
countable projection. One such obstruction for each row pair would give a family
of tests. Thinning and the strong coloring produce a member of the family that
realizes a forbidden projection.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace Filter Function
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

/-- The row set in a cube of weight the third successor of the continuum gives
a counterexample in ZFC. -/
public theorem disproved : ¬ TkachukCpOpenProblems.CpHasDenseZeroDimensionalSubspace := by
  obtain ⟨x, hx⟩ := exists_rows
  intro h
  obtain ⟨D, hd, hz⟩ := h (range x) inferInstance
  obtain ⟨w, hmiss⟩ := exists_incompatible hx hd
  obtain ⟨i, j, he⟩ := match_tests hx w
  exact hmiss i j he

end TopologyByExample.OpenProblems.Solutions.TbeOp0838
