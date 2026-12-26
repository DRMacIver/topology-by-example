/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
import TopologyByExample.OpenProblems.Resolved.CpTagTest
import TopologyByExample.OpenProblems.Resolved.QagtPartQ3Part03

/-!
# The separability formulation for arbitrary domains

Tkachuk, A Cₚ-Theory Problem Book, Vol. 4, Problem 4.7.10.
This is a direct corollary of Deklan Webster's counterexample to
TBE-OP-0831. Its discrete closures have countable pseudocharacter,
but its domain cannot be separable, since that would give countable
pseudocharacter on the entire function space.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.CpTag

/-- TBE-OP-2324, negative in ZFC by Deklan Webster's TBE-OP-0831. -/
public theorem op2324 :
    ¬ TkachukCpVol4.DiscretelyCountablePseudocharacterCpImpliesSeparable := by
  intro h
  exact TierA.Op0831.not_discretely_countable_pseudocharacter fun X _ ht hd ↦
    of_separable (h X ht hd)

end TopologyByExample.OpenProblems.Resolved.CpTag
