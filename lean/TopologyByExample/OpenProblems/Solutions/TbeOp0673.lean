/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ReflexiveRepresentability.Examples

/-!
# The additive group of `c₀` is not reflexively representable

Problem TBE-OP-0673 (Megrelishvili, Question 6.7(a) in *Open Problems in Topology II*) asks whether
the additive group of the Banach space `c₀`, realized as the continuous real functions on
`OnePoint ℕ` vanishing at infinity, is reflexively representable: topologically isomorphic to a
group of linear isometries of a reflexive Banach space with the strong operator topology. Ferri
and Galindo answered in the negative (Theorem 2.4 of their paper). The proof is
`not_isReflexivelyRep_multiplicative_cZero`: a shuffle property of groups of isometries of
reflexive spaces, obtained from limits in the weak operator topology, fails for the alternating
sums of the indicators of initial segments of `ℕ`.

## Main result

* `disproved`: the negation of the problem.

Ferri and Galindo's paper (Studia Math. 193 (2009), 99–108) was read directly in writing this
file; the general machinery it rests on is in `ReflexiveRepresentability/`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Opit2Ch38To55 TopologyByExample.ReflexiveRepresentability

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0673

/-- **TBE-OP-0673** fails: `c₀` is not reflexively representable (Ferri and Galindo). -/
theorem disproved : ¬ MegrelishviliCZeroReflexivelyRepresentable := fun h =>
  not_isReflexivelyRep_multiplicative_cZero
    (h (Multiplicative cZeroSubmodule) inferInstance ⟨Homeomorph.ofAdd.symm, fun _ _ => rfl⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0673
