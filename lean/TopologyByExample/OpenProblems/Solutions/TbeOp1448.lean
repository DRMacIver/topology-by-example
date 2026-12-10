/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne.Reductions

/-!
# TBE-OP-1448: `C_p(X)` need not be submetacompact for compact `X`

Problem TBE-OP-1448 (V. V. Tkachuk, *A `C_p`-Theory Problem Book. Special Features of Function
Spaces*, Springer 2014, Open Problem 4.5.28; the book was not available to us, and only the
catalogue's statement was read) asks whether `C_p(X)` is submetacompact for every compact Hausdorff
space `X`.

The answer is no. The witness is `βω₁`, the space of ultrafilters on the countable ordinals. Example
2.8 of A. Dow, H. Junnila and J. Pelant, *Weak covering properties of weak topologies*, Proc. London
Math. Soc. (3) 75 (1997), 349–368 (read in the authors' manuscript), shows that the function space
of a compact quotient of `βω₁` (homeomorphic to a closed subspace of `C_p(βω₁)`) is not even
`σ`-relatively metacompact, that is, weakly submetacompact; a submetacompact space is weakly
submetacompact, since each layer of a submetacompact refinement covers the space. The proof here
(`CpBetaOmegaOne.not_isSubmetacompact`) is a simplification of their argument proposed by an AI
model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the agents and
by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpOpenProblems
open TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1448

/-- A compact Hausdorff space whose function space is not submetacompact. -/
theorem disproved : ¬ CompactCpSubmetacompact := fun h ↦
  not_isSubmetacompact (h BetaOmegaOne inferInstance inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp1448
