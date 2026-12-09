/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.Main
public import TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.CountableClosed

/-!
# TBE-OP-3135: closed countable sets do not give a dense cofinally Polish subspace

Problem TBE-OP-3135 (V. V. Tkachuk, "`C_p`-theory in 2022", Quest. Answers Gen. Topology 41(2)
(2023), 75–133, Problem 90; text read) asks: if all countable subsets of a Tychonoff space `X` are
closed, must `C_p(X, [0, 1])` have a dense cofinally Polish subspace?

The answer is no. Example 6.4 of A. V. Osipov, *On properties close to Polish cofinality in spaces
of Baire-one and continuous functions*, arXiv:2610.04487v1 (2026), an arXiv preprint (read in full),
together with Osipov's Theorem 4.3, is stated there to answer Problems 89 and 90 of the survey; the
preprint attributes its space to T. Isiwata, Topology Proc. 11 (1986), Example 2 (not read). We use
the following subspace of `(ω₂ + 1) × (ω + 1)`, a variant of the space described there
(`TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.CountableClosed`): the points
`(β, n)` with `β < ω₂` a successor and `n < ω`, the points `(α, ω)` with `α < ω₂` of cofinality
`ω₁`, and the points `(ω₂, n)` with `n < ω`. All of its countable subsets are closed, but the
function equal to the parity of `n` at `(ω₂, n)` does not extend to a continuous function into
`[0, 1]`, so `C(X, [0, 1])` is not `ω`-full in `[0, 1]^X`; by
`TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.Main` (the agents' own replacement
for the steps of Osipov's proof that rest on papers we did not read) `C_p(X, [0, 1])` has no dense
cofinally Polish subspace. The proofs are the agents' own. The result is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3135

open TopologyByExample.CpIntervalPseudocompact

/-- Some Tychonoff space has all countable subsets closed while `C_p(X, [0, 1])` has no dense
cofinally Polish subspace. -/
theorem disproved : ¬ QagtPartQ3.TkachukAllCountableClosedImpliesCpIDenseCofinallyPolish :=
  fun h ↦ by
    obtain ⟨_, hD, hDc⟩ := h _ inferInstance CountableClosed.isClosed_of_countable
    exact CountableClosed.not_omegaFull (omegaFull_of_dense_isCofinallyPolish hD hDc)

end TopologyByExample.OpenProblems.Solutions.TbeOp3135
