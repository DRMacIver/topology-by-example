/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Solutions.AlexandroffDimensions

/-!
# Resolution of `TBE-OP-4775` (`GeorgiouAlexandroffT0ExactLargeAndSmallInd`)

Proves `GeorgiouAlexandroffT0ExactLargeAndSmallInd` (Georgiou–Hattori–Megaritis–Sereti,
QAGT 42(1), Question 3.9, p. 15): for all positive integers `m ≤ n`, there exists an Alexandroff
`T₀`-space `X` with `Ind(X) = m` and `ind(X) = n`.

## Proof summary

Take the disjoint union `X = SimplexPoset m ⊕ ChainPoset n` with the upper-set Alexandroff `T₀`
topology:

* `SimplexPoset m` (nonempty subsets of `Fin (m + 1)`) has `Ind = m` and `ind ≤ m ≤ n`.
* `ChainPoset n` (`Fin (n + 1)`) has a bottom element, so `Ind = 0 ≤ m`, while its chain length
  forces `ind = n`.

Since both `Ind` and `ind` take the maximum over disjoint unions, `Ind(X) = m` and `ind(X) = n`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4775

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.AlexandroffDimensions

/-- Positive resolution of `TBE-OP-4775`: for all `0 < m ≤ n`, `SimplexPoset m ⊕ ChainPoset n` is
an Alexandroff `T₀`-space with `Ind = m` and `ind = n`. -/
theorem proved : GeorgiouAlexandroffT0ExactLargeAndSmallInd := by
  intro m n hm hmn
  let _ : TopologicalSpace (SimplexPoset m) := upperSetTop (SimplexPoset m)
  let _ : TopologicalSpace (ChainPoset n) := upperSetTop (ChainPoset n)
  have _ : T0Space (SimplexPoset m) := t0Space_upperSetTop (SimplexPoset m)
  have _ : T0Space (ChainPoset n) := t0Space_upperSetTop (ChainPoset n)
  refine ⟨SimplexPoset m ⊕ ChainPoset n, inferInstance,
    isAlexandroffSpace_sum (isAlexandroffSpace_upperSetTop _) (isAlexandroffSpace_upperSetTop _),
    t0Space_sum, ⟨⟨Sum.inr 0⟩, ?_, Or.inr ?_⟩, ⟨⟨Sum.inr 0⟩, ?_, Or.inr ?_⟩⟩
  · exact largeInductiveDimLe_sum (simplexPoset_largeInductiveDimLe m)
      (largeInductiveDimLe_mono (Nat.zero_le m) (chainPoset_largeInductiveDimLe_zero n))
  · intro h
    obtain ⟨m', rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hm)
    exact simplexPoset_not_largeInductiveDimLe_pred m' (largeInductiveDimLe_of_sum_left h)
  · exact smallInductiveDimLe_sum
      (smallInductiveDimLe_mono hmn (simplexPoset_smallInductiveDimLe m))
      (chainPoset_smallInductiveDimLe n)
  · intro h
    obtain ⟨n', rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt (lt_of_lt_of_le hm hmn))
    exact chainPoset_not_smallInductiveDimLe_pred n' (smallInductiveDimLe_of_sum_right h)

end TopologyByExample.OpenProblems.Solutions.TbeOp4775
