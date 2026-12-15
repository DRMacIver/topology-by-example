/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.SigmaMetacompact
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.NotLindelof

/-!
# TBE-OP-4148: hereditarily `σ`-metacompact `C_p(X)`, `X` compact, need not be hereditarily Lindelöf

Problem TBE-OP-4148 (V. V. Tkachuk, *A `C_p`-Theory Problem Book. Special Features of Function
Spaces*, Springer 2014, Open Problem 4.5.17 (compact case)) asks: if `X` is compact Hausdorff and
`C_p(X)` is hereditarily `σ`-metacompact, must `C_p(X)` be hereditarily Lindelöf? The book itself
was not consulted; the question is taken from the catalogue's statement.

The answer is no. The witness is `[0, ω₁]`, the one-point compactification of the countable
ordinals, a compact Hausdorff space. Every subspace of its pointwise function space is
`σ`-metacompact: this is a special case of Corollary 1.7 of A. Dow, H. Junnila and J. Pelant, *Weak
covering properties of weak topologies*, Proc. London Math. Soc. (3) 75 (1997), 349–368 (read in the
authors' manuscript), proved here by a direct argument proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean (see
`TopologyByExample.CpOrdinal.isSigmaMetacompact_cpSpace_subset`). The function space is not
Lindelöf, because the indicators of the initial intervals `[0, i]`, `i < ω₁`, form an uncountable
closed discrete set. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4148

/-- A compact Hausdorff space whose hereditarily `σ`-metacompact function space is not
hereditarily Lindelöf. -/
theorem disproved : ¬ CompactCpHereditarilySigmaMetacompactImpliesHereditarilyLindelof :=
  fun h ↦ by
    have := h (OnePoint OmegaOne) inferInstance inferInstance inferInstance
      CpOrdinal.isSigmaMetacompact_cpSpace_subset
    exact CpOrdinal.not_lindelofSpace_cpSpace
      (inferInstance : LindelofSpace (CpSpace (OnePoint OmegaOne)))

end TopologyByExample.OpenProblems.Solutions.TbeOp4148
