/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.GeorgiouZCompact.CantorCocountable

/-!
# TBE-OP-4658: the `Z`-compact-open topology can differ from the compact-open topology

We prove `GeorgiouExistsZCompactOpenDistinctCompactOpen` (Question 3.1 of D. Georgiou, A. Megaritis
and K. Papadopoulos, arXiv:1710.06878, read directly; QAGT 32 (2014)): there are spaces `Y` and `Z`
with `t_co^Z ≠ t_co` on `C(Y, Z)`. Take `Z = Bool` and for `Y` the Cantor space refined by the
cocountable topology (`GeorgiouZCompact.CantorCocountable`): its compact sets are finite, but the
whole space is `Bool`-compact, since its clopen sets are clopen in the Cantor space.

No published source recording this answer was found. The argument is the agents' own; it is not
claimed to be new, may well be known or folklore, and has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4658

open TopologyByExample.OpenProblems.QagtPartQ2 GeorgiouZCompact

/-- **TBE-OP-4658** holds: on `C(CantorCocountable, Bool)` the `Bool`-compact-open topology is
not the compact-open topology. -/
theorem proved : GeorgiouExistsZCompactOpenDistinctCompactOpen :=
  ⟨CantorCocountable, Bool, inferInstance, inferInstance,
    zCompactOpenTopology_ne (fun _ hW => isOpen_cantor_of_mem_zOpenSets_bool hW)
      (isOpen_discrete {true}) (b := false) (by decide)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4658
