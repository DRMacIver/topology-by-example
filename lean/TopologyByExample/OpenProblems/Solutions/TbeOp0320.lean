/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ReflexiveRepresentability.Examples

/-!
# Not every Banach space is reflexively representable

Problem TBE-OP-0320 (Megrelishvili, Question 6.4 in *Open Problems in Topology II*) asks whether
the additive topological group of every real Banach space is reflexively representable:
topologically isomorphic to a group of linear isometries of a reflexive Banach space with the
strong operator topology. Ferri and Galindo answered in the negative: the Banach space `c₀` is a
counterexample (Theorem 2.4 of their paper; `not_isReflexivelyRep_multiplicative_cZero`).

## Main result

* `disproved`: the negation of the problem.

Ferri and Galindo's paper (Studia Math. 193 (2009), 99–108) was read directly in writing this
file; the general machinery it rests on is in `ReflexiveRepresentability/`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Opit2Ch38To55 TopologyByExample.ReflexiveRepresentability

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0320

/-- **TBE-OP-0320** fails: the Banach space `c₀` is not reflexively representable as an additive
group (Ferri and Galindo). -/
theorem disproved : ¬ MegrelishviliEveryBanachSpaceReflexivelyRepresentable := fun h =>
  not_isReflexivelyRep_multiplicative_cZero
    (h cZeroSubmodule inferInstance (Multiplicative cZeroSubmodule) inferInstance
      ⟨Homeomorph.ofAdd.symm, fun _ _ => rfl⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0320
