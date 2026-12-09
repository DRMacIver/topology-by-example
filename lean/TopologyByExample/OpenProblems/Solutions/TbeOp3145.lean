/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Solutions.CpFunctionalCountability
public import TopologyByExample.Spaces.StoneCechNaturals

/-!
# TBE-OP-3145: `C_p(βℕ)` has no dense functionally countable subspace

We disprove `QagtPartQ3.TkachukCpCompactHasDenseFuncCountableSubspace`. The question is
V. V. Tkachuk's, Problem 22 of his survey "`C_p`-theory in 2022", Questions and Answers in
General Topology 41 (2023), 75–133 (journal p. 87): does `C_p(K)` have a dense functionally
countable subspace for every compact space `K`? The answer is no, with `K = βℕ` (here
`Ultrafilter ℕ`).

*Sources.* The survey was read. R. Hernández-Gutiérrez and S. Spadaro, "Comparing functional
countability and exponential separability" (arXiv:2403.15552v2, 2024; read), Theorem 18, quote
Theorem 3.21 of V. V. Tkachuk, "A compact space `K` is Corson compact if and only if `C_p(K)` has a
dense lc-scattered subspace", J. Math. Anal. Appl. 533 (2024) 127992: for a zero-dimensional
countably compact Tychonoff space `X`, `C_p(X)` has a dense functionally countable subspace if and
only if `X` is `ω`-monolithic. Since `βℕ` is zero-dimensional, compact and not `ω`-monolithic,
that theorem answers the problem in the negative; neither source that was read mentions `βℕ` or
the problem in this connection. Tkachuk's 2024 paper was not read.

*Proof.* The argument formalized here is the agents' own and does not follow Tkachuk's paper:
since `βℕ` is separable, a dense functionally countable subspace of `C_p(βℕ)` would make `βℕ`
second countable
(`CpFunctionalCountability.secondCountableTopology_of_dense_functionallyCountable`), hence
sequentially compact, which it is not. It has not been checked by a human and is not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3145

open TopologyByExample.OpenProblems QagtPartQ3 CpFunctionalCountability

/-- **TBE-OP-3145 is refuted.** `C_p(βℕ)` has no dense functionally countable subspace: such a
subspace would make the separable compactum `βℕ` second countable and hence sequentially
compact. -/
theorem disproved : ¬ TkachukCpCompactHasDenseFuncCountableSubspace := by
  intro h
  obtain ⟨D, hD, hfc⟩ := h (Ultrafilter ℕ) inferInstance inferInstance
  have := StoneCechNaturals.separableSpace
  have := secondCountableTopology_of_dense_functionallyCountable hD hfc
  exact StoneCechNaturals.not_seqCompactSpace inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp3145
