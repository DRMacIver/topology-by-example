/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0051.Main
public import TopologyByExample.OpenProblems.TopologicalGroups

/-!
# TBE-OP-0051: a single countably compact group with non-countably-compact square in ZFC

Problem TBE-OP-0051 asks whether there is, in ZFC, a Hausdorff countably compact topological group
`G` whose square `G × G` is not countably compact (the case `α = 2` of Comfort's Question 1A.3).
The answer is yes. On the account of A. H. Tomita, *A van Douwen-like ZFC theorem for small powers
of countably compact groups without non-trivial convergent sequences*, Topology Appl. 259 (2019)
347–364 (arXiv:1909.03357), the ZFC answer follows from the Boolean countably compact group
without non-trivial convergent sequences of Hrušák, van Mill, Ramos-García and Shelah, combined
with Tomita's Theorem 20 for groups of prime order (Example 22 of that paper). The introduction of
that paper also recalls Tomita's earlier theorem (Topology Appl. 153 (2005) 107–122) that a
countably compact abelian group without non-trivial convergent sequences yields a countably
compact abelian group whose square is not countably compact.

The formal proof takes a different route through the same paper: it proves the case `M = 1` of
Tomita's Theorem 10 (the non-torsion case) for torsion-free groups and applies it to the countably
compact group topology on the free abelian group of rank continuum without nontrivial convergent
sequences constructed in `TopologyByExample.Wallace` (a port of the Lean companion of J. T. Fraga
and V. de O. Rodrigues, arXiv:2608.17317, preprint). This combination is not stated in Tomita's
paper, and the ZFC existence proved here depends on that formalized but unrefereed construction.
See `TopologyByExample.Tomita` for the departures from Tomita's argument. The resulting group is
free abelian and is written multiplicatively here. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0051

open TopologyByExample.OpenProblems.TopologicalGroups

/-- There is a Hausdorff countably compact topological group whose square is not countably
compact. -/
theorem proved : HartVanMillSingleCountablyCompactGroupNonCCSquare := by
  obtain ⟨G, _, _, _, hG2, hcc, hsq⟩ :=
    TopologyByExample.Tomita.exists_countablyCompact_group_not_countablyCompact_sq
  exact ⟨Multiplicative G, inferInstance, inferInstance, inferInstance, hG2, hcc, hsq⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0051
