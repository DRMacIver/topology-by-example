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
# TBE-OP-1083: not every `C_p(X)` has a dense functionally countable subspace

We disprove `QagtPartQ3.TkachukCpHasDenseFuncCountableSubspace`. The question is
V. V. Tkachuk's, Problem 21 of his survey "`C_p`-theory in 2022", Questions and Answers in
General Topology 41 (2023), 75–133 (journal p. 87): does `C_p(X)` have a dense functionally
countable subspace for every Tychonoff space `X`? Problem 22 of the same survey (TBE-OP-3145) asks
this for compact `X`, so the compact counterexample `X = βℕ` (here `Ultrafilter ℕ`) of
`TopologyByExample.OpenProblems.Solutions.TbeOp3145` answers Problem 21 in the negative as well.

*Sources.* The survey was read. As for TBE-OP-3145, the negative answer follows from Theorem 3.21
of V. V. Tkachuk, "A compact space `K` is Corson compact if and only if `C_p(K)` has a dense
lc-scattered subspace", J. Math. Anal. Appl. 533 (2024) 127992, as quoted in R.
Hernández-Gutiérrez and S. Spadaro, "Comparing functional countability and exponential
separability" (arXiv:2403.15552v2, 2024; read), Theorem 18: for a zero-dimensional countably
compact Tychonoff space `X`, `C_p(X)` has a dense functionally countable subspace if and only if
`X` is `ω`-monolithic, and `βℕ` is not `ω`-monolithic. Neither source that was read mentions `βℕ`
or the problem in this connection. Tkachuk's 2024 paper was not read.

*Proof.* The argument is the agents' own, as in TBE-OP-3145: since `βℕ` is separable, a dense
functionally countable subspace of `C_p(βℕ)` would make `βℕ` second countable
(`CpFunctionalCountability.secondCountableTopology_of_dense_functionallyCountable`), hence
sequentially compact, which it is not. It has not been checked by a human and is not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1083

open TopologyByExample.OpenProblems QagtPartQ3 CpFunctionalCountability

/-- **TBE-OP-1083 is refuted.** Not every Tychonoff space `X` has a dense functionally countable
subspace of `C_p(X)`: for `X = βℕ` such a subspace would make the separable compactum `βℕ`
second countable and hence sequentially compact. -/
theorem disproved : ¬ TkachukCpHasDenseFuncCountableSubspace := by
  intro h
  obtain ⟨D, hD, hfc⟩ := h (Ultrafilter ℕ) inferInstance
  have := StoneCechNaturals.separableSpace
  have := secondCountableTopology_of_dense_functionallyCountable hD hfc
  exact StoneCechNaturals.not_seqCompactSpace inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp1083
