/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3534.Main

/-!
# Orthocompactness of `C_p(X)` implies metacompactness

For every Tychonoff space `X`, if `C_p(X)` is orthocompact then `C_p(X)` is metacompact
(`TopologyByExample.OpenProblems.Solutions.TbeOp3534.metacompactSpace_of_isOrthocompact`). This
answers positively, as it is stated in the problem catalogue, the metacompactness part of Open
Problem 4.5.9 of V. V. Tkachuk, *A `C_p`-Theory Problem Book. Topological and Function Spaces*
(Springer, 2011); the book itself was not read. No published source recording the answer was
found. The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean. Not claimed as new (it may well be known); not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3534

open TkachukCpOpenProblems

/-- If `C_p(X)` is orthocompact for a Tychonoff space `X`, then `C_p(X)` is metacompact. -/
theorem proved : CpOrthocompactImpliesMetacompact :=
  fun _ _ _ hX ↦ metacompactSpace_of_isOrthocompact hX

end TopologyByExample.OpenProblems.Solutions.TbeOp3534
