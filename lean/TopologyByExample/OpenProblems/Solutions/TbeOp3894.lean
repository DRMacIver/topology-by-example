/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne.Reductions

/-!
# TBE-OP-3894: `C_p(X)` need not be hereditarily orthocompact for compact `X`

Problem TBE-OP-3894 (V. V. Tkachuk, *A `C_p`-Theory Problem Book. Topological and Function Spaces*,
Springer 2011, Open Problem 4.5.10 (hereditarily orthocompact); the book was not available to us,
and only the catalogue's statement was read) asks whether `C_p(X)` is hereditarily orthocompact for
every compact Hausdorff space `X`.

The answer is no. The witness is `βω₁`, the space of ultrafilters on the countable ordinals. Its
function space is not submetacompact (`CpBetaOmegaOne.not_isSubmetacompact`, a simplification of
Example 2.8 of A. Dow, H. Junnila and J. Pelant, *Weak covering properties of weak topologies*,
Proc. London Math. Soc. (3) 75 (1997), 349–368, read in the authors' manuscript), hence not
metacompact; and an orthocompact `C_p(X)` over a Tychonoff space is metacompact
(`TbeOp3534.metacompactSpace_of_isOrthocompact`, TBE-OP-3534). Both arguments were proposed by
an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the
agents and by Lean. Not claimed as new; not checked by a human. Already the whole space, viewed as
the subspace `univ`, fails to be orthocompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpOpenProblems
open TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3894

/-- A compact Hausdorff space whose function space is not hereditarily orthocompact. -/
theorem disproved : ¬ CompactCpHereditarilyOrthocompact := fun h ↦
  not_isOrthocompact (isOrthocompact_of_homeomorph (Homeomorph.Set.univ _)
    (h BetaOmegaOne inferInstance inferInstance inferInstance Set.univ))

end TopologyByExample.OpenProblems.Solutions.TbeOp3894
