/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ReflexiveRepresentability.Examples

/-!
# The additive group of `C([0, 1])` is not reflexively representable

Problem TBE-OP-0672 (Megrelishvili, Question 6.7(b) in *Open Problems in Topology II*) asks whether
the additive group of the Banach space `C([0, 1])` is reflexively representable: topologically
isomorphic to a group of linear isometries of a reflexive Banach space with the strong operator
topology. The answer is no. Ferri and Galindo proved it for `c₀` (Theorem 2.4 of their paper),
and `c₀` is isometric to a subspace of `C([0, 1])`. We apply their argument directly to
`C([0, 1])` (`not_isReflexivelyRep_of_continuousMap_unitInterval`), with increasing ramp
functions in place of the indicators of initial segments of `ℕ`.

## Main result

* `disproved`: the negation of the problem.

Ferri and Galindo's paper (Studia Math. 193 (2009), 99–108) was read directly in writing this
file; the general machinery it rests on is in `ReflexiveRepresentability/`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Opit2Ch38To55 TopologyByExample.ReflexiveRepresentability

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0672

/-- **TBE-OP-0672** fails: `C([0, 1])` is not reflexively representable. -/
theorem disproved : ¬ MegrelishviliCUnitIntervalReflexivelyRepresentable := fun h =>
  not_isReflexivelyRep_of_continuousMap_unitInterval
    (G := Multiplicative C(Set.Icc (0 : ℝ) 1, ℝ)) Multiplicative.toAdd
    Homeomorph.ofAdd.symm.isEmbedding (fun _ _ => rfl) Multiplicative.toAdd.surjective
    (h _ inferInstance ⟨Homeomorph.ofAdd.symm, fun _ _ => rfl⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0672
