/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Resolved.CpTagClosure
import TopologyByExample.OpenProblems.Resolved.CpTagTest

/-!
# Discrete tests for the pseudocharacter of Cₚ(K)

Combine the construction for compacta satisfying the countable chain
condition with the direct test using disjoint open sets.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.CpTag

/-- TBE-OP-1081. Countable pseudocharacter is discretely reflexive in Cₚ(K). -/
public theorem op1081 :
    QagtPartQ3.TkachukCpCompactDiscretelyCountablePseudocharImpliesCountablePseudochar :=
  from_ccc fun _ _ _ _ ↦ bad_ccc

/-- TBE-OP-3144. A Gδ diagonal on each discrete closure suffices as well. -/
public theorem op3144 : QagtPartQ3.TkachukCpCompactDiscretelyGDeltaDiagCountablePseudochar :=
  diagonal op1081

end TopologyByExample.OpenProblems.Resolved.CpTag
