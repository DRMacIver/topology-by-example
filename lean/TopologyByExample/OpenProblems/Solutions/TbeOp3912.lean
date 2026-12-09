/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.Main

/-!
# TBE-OP-3912: pseudocomplete `C_p(X, [0, 1])` is pseudocompact

Problem TBE-OP-3912 (V. V. Tkachuk, *A `C_p`-Theory Problem Book. Topological and Function Spaces*,
Springer 2011, Open Problem 4.2.10; the book was not available to us, and only the catalogue's
statement was read) asks: if `C_p(X, [0, 1])` is pseudocomplete, must it be pseudocompact?
Pseudocompleteness is taken in Oxtoby's sense, without a separate regularity clause, which only
weakens the hypothesis.

The answer is yes. This is the implication (1) ⇒ (2) of Theorem 4.3 of A. V. Osipov, *On properties
close to Polish cofinality in spaces of Baire-one and continuous functions*, arXiv:2610.04487v1
(2026), an arXiv preprint (read in full); the preprint does not mention the problem book. Some steps
of Osipov's proof cite papers we did not read (V. V. Tkachuk, RACSAM 115 (2021), Theorem 3.3;
T. Banakh and O. Hryniv; T. Banakh and S. Gabriyelyan; V. V. Tkachuk, Topology Appl. 22 (1986),
Lemma 3.4). The formal proof does not follow those steps: it is the agents' own argument (see
`TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.Main`), showing that
`C(X, [0, 1])` is `ω`-full in `[0, 1]^X` and that `ω`-fullness implies pseudocompactness. The result
is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3912

open TopologyByExample.CpIntervalPseudocompact

/-- If `C_p(X, [0, 1])` is pseudocomplete, it is pseudocompact. -/
theorem proved : TkachukCpOpenProblems.CpUnitIntervalPseudocompleteImpliesPseudocompact :=
  fun _ _ _ h ↦ pseudocompactSpace_of_omegaFull (omegaFull_of_isPseudocomplete h)

end TopologyByExample.OpenProblems.Solutions.TbeOp3912
