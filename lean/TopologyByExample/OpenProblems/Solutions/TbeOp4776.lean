/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Solutions.AlexandroffDimensions

/-!
# Resolution of `TBE-OP-4776` (`GeorgiouAlexandroffT0ExactLargeIndAndCoveringDim`)

Proves `GeorgiouAlexandroffT0ExactLargeIndAndCoveringDim` (Georgiou–Hattori–Megaritis–Sereti,
QAGT 42(1), Question 4.32, p. 26): for all positive integers `m ≤ n`, there exists an Alexandroff
`T₀`-space `X` with `Ind(X) = m` and `dim(X) = n`.

## Proof summary

Take the disjoint union `X = SimplexPoset m ⊕ FanPoset n` with the upper-set Alexandroff `T₀`
topology:

* `SimplexPoset m` has `Ind = m` and `dim ≤ m ≤ n`.
* `FanPoset n` has `Ind ≤ 1 ≤ m` and `dim = n`.

Since both `Ind` and `dim` take the maximum over disjoint unions, `Ind(X) = m` and `dim(X) = n`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4776

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.AlexandroffDimensions

/-- Positive resolution of `TBE-OP-4776`: for all `0 < m ≤ n`, `SimplexPoset m ⊕ FanPoset n` is an
Alexandroff `T₀`-space with `Ind = m` and `dim = n`. -/
theorem proved : GeorgiouAlexandroffT0ExactLargeIndAndCoveringDim := by
  intro m n hm hmn
  let _ : TopologicalSpace (SimplexPoset m) := upperSetTop (SimplexPoset m)
  let _ : TopologicalSpace (FanPoset n) := upperSetTop (FanPoset n)
  have _ : T0Space (SimplexPoset m) := t0Space_upperSetTop (SimplexPoset m)
  have _ : T0Space (FanPoset n) := t0Space_upperSetTop (FanPoset n)
  refine ⟨SimplexPoset m ⊕ FanPoset n, inferInstance,
    isAlexandroffSpace_sum (isAlexandroffSpace_upperSetTop _) (isAlexandroffSpace_upperSetTop _),
    t0Space_sum, ⟨⟨Sum.inr FanPoset.top⟩, ?_, Or.inr ?_⟩, ⟨⟨Sum.inr FanPoset.top⟩, ?_, Or.inr ?_⟩⟩
  · exact largeInductiveDimLe_sum (simplexPoset_largeInductiveDimLe m)
      (largeInductiveDimLe_mono hm (fanPoset_largeInductiveDimLe_one n))
  · intro h
    obtain ⟨m', rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hm)
    exact simplexPoset_not_largeInductiveDimLe_pred m' (largeInductiveDimLe_of_sum_left h)
  · exact coveringDimLe_sum (coveringDimLe_mono hmn (simplexPoset_coveringDimLe m))
      (fanPoset_coveringDimLe n)
  · intro h
    exact fanPoset_not_coveringDimLe_pred (lt_of_lt_of_le hm hmn) (coveringDimLe_of_sum_right h)

end TopologyByExample.OpenProblems.Solutions.TbeOp4776
