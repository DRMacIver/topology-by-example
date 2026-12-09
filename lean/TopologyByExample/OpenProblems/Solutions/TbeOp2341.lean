/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Solutions.SeparateContinuity.Powers

/-!
# TBE-OP-2341: paratopological groups homeomorphic to `ℝ^I` are topological groups

Problem TBE-OP-2341 (Arhangel'skii–Tkachenko, *Topological Groups and Related Structures*,
Open Problem 3.7.4, the `ℝ^τ` case) asks whether a Hausdorff paratopological group homeomorphic
to `ℝ^I` for an uncountable `I` must be a topological group. The answer is yes, and neither the
Hausdorff property nor uncountability of `I` is needed. This was proved by W. B. Moors,
*Any semitopological group that is homeomorphic to a product of Čech-complete spaces is a
topological group*, Set-Valued Var. Anal. 21 (2013) 627–633 (read directly), and again by
E. Reznichenko, *Continuity of the inverse*, Moscow Univ. Math. Bull. 77 (2022) 199–203,
Theorems 1 and 3 (read directly). M. Tkachenko, *Report on solutions to open problems from the
book "Topological groups and related structures"*, Questions Answers Gen. Topology 37 (2019),
item 24, records the answer, citing Moors (read directly); the book itself was not read.

The formal proof is `isTopologicalGroup_of_homeomorph_pi_real`; see that file for the route.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2341

open TopologyByExample.SeparateContinuity

/-- **TBE-OP-2341.** A Hausdorff paratopological group homeomorphic to `ℝ^I`, `I` uncountable,
is a topological group. -/
theorem proved : ArhangelskiiTkachenkoGroups1.At374ParaHomeoUncountableRealPowerIsGroup := by
  intro I G _ _ _ hpara _ ⟨e⟩
  have : ContinuousMul G := ⟨hpara⟩
  exact isTopologicalGroup_of_homeomorph_pi_real e

end TopologyByExample.OpenProblems.Solutions.TbeOp2341
