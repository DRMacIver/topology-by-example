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
# TBE-OP-4153: `C_p(ω₁ + 1)` is hereditarily `σ`-metacompact

Problem TBE-OP-4153 (V. V. Tkachuk, *A `C_p`-Theory Problem Book. Special Features of Function
Spaces*, Springer 2014, Open Problem 4.5.20 (hereditary)) asks: is the pointwise function space
`C_p(ω₁ + 1)` hereditarily `σ`-metacompact? The book itself was not consulted; the question is taken
from the catalogue's statement.

The answer is yes. This is a special case of Corollary 1.7 of A. Dow, H. Junnila and J. Pelant,
*Weak covering properties of weak topologies*, Proc. London Math. Soc. (3) 75 (1997), 349–368 (read
in the authors' manuscript): the function space of the one-point compactification of a tree whose
bounded chains have suprema is hereditarily `σ`-metacompact, and `[0, ω₁)` is such a tree. The
formal proof does not follow that paper's sheltering-base argument; it is a direct argument proposed
by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the
agents and by Lean (see `TopologyByExample.CpOrdinal`). Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4153

/-- Every subspace of `C_p(ω₁ + 1)` is `σ`-metacompact. -/
theorem proved : CpOmegaOnePlusOneHereditarilySigmaMetacompact :=
  CpOrdinal.isSigmaMetacompact_cpSpace_subset

end TopologyByExample.OpenProblems.Solutions.TbeOp4153
