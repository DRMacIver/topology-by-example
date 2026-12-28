/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# Two formulations of Tkachuk's question about ψ-separability

In the first volume of *A Cp-Theory Problem Book* (2011), Problem 4.3.3
asks for a dense subspace of countable pseudocharacter. Problem 6 in
*Cp-theory in 2022* asks for ψ-separability, defined by precisely that
condition. Both questions quantify over all Tychonoff spaces.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.CpPsiQuestion

/-- TBE-OP-2754 and TBE-OP-0305 are the same existence question. -/
public theorem op2754_iff_op0305 :
    TkachukCpOpenProblems.CpHasDenseCountablePseudocharacterSubspace ↔
      QagtPartQ3.TkachukCpPsiSeparableGeneral :=
  Iff.rfl

end TopologyByExample.OpenProblems.Resolved.CpPsiQuestion
