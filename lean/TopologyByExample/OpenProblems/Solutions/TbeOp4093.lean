/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.OpenProblems.Solutions.SelectionAdditivity.IncreasingUnion

/-!
# `S_fin(Γ, Ω)` is hereditary for `F_σ` subsets

Problem TBE-OP-4093 (Tsaban's Problem 6.2, `S_fin` part) asks whether the selection property
`S_fin(Γ, Ω)` of a set of reals passes to its relatively `F_σ` subsets. Orenshtein and Tsaban
answered this positively (Trans. Amer. Math. Soc. 363 (2011), Corollary 2.4): the property is
hereditary for closed subsets and preserved by increasing countable unions, and an `F_σ` subset
is the increasing union of finitely many of its closed pieces at a time.

The general results, for arbitrary topological spaces, are in
`TopologyByExample.OpenProblems.Solutions.SelectionAdditivity.IncreasingUnion`; this file only
specializes them. Section 2 of the paper of Orenshtein and Tsaban was read directly in writing
these files; the statement of Tsaban's problem was checked only through an OpenAI Codex literature
search.

## Main results

* `proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.SelectionPrinciples

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4093

/-- `S_fin(Γ, Ω)` is hereditary for `F_σ` subsets of sets of reals. -/
theorem proved : SelectionAndReals.SfinGammaOmegaFsigmaHereditary :=
  fun _ _ hF hX => selectionSfin_gamma_omega_iUnion_isClosed hF hX

end TopologyByExample.OpenProblems.Solutions.TbeOp4093
