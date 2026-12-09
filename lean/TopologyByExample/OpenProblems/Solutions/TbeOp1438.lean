/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.Main

/-!
# TBE-OP-1438: cofinally Polish `C_p(X, [0, 1])` is pseudocompact

Problem TBE-OP-1438 (V. V. Tkachuk, "`C_p`-theory in 2022", Quest. Answers Gen. Topology 41(2)
(2023), 75–133, Problem 87; text read) asks: if `C_p(X, [0, 1])` is cofinally Polish, must it be
pseudocompact?

The answer is yes. This is the implication (5) ⇒ (2) of Theorem 4.3 of A. V. Osipov, *On properties
close to Polish cofinality in spaces of Baire-one and continuous functions*, arXiv:2610.04487v1
(2026), an arXiv preprint (read in full), which states that the theorem answers Problems 87–90 of
the survey. Some steps of Osipov's proof cite papers we did not read (V. V. Tkachuk, RACSAM 115
(2021), Theorem 3.3; T. Banakh and O. Hryniv; T. Banakh and S. Gabriyelyan; V. V. Tkachuk, Topology
Appl. 22 (1986), Lemma 3.4). The formal proof does not follow those steps: it is the agents' own
argument (see `TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.Main`), showing that
`C(X, [0, 1])` is `ω`-full in `[0, 1]^X` and that `ω`-fullness implies pseudocompactness. The result
is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1438

open TopologyByExample.CpIntervalPseudocompact

/-- If `C_p(X, [0, 1])` is cofinally Polish, it is pseudocompact. -/
theorem proved : QagtPartQ3.TkachukCpICofinallyPolishImpliesPseudocompact :=
  fun _ _ _ h ↦ pseudocompactSpace_of_omegaFull (omegaFull_of_isCofinallyPolish h)

end TopologyByExample.OpenProblems.Solutions.TbeOp1438
