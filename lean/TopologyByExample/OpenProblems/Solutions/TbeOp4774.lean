/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Solutions.AlexandroffDimensions

/-!
# Resolution of `TBE-OP-4774` (`GeorgiouAlexandroffT0ExactCoveringAndQuasiDim`)

Proves `GeorgiouAlexandroffT0ExactCoveringAndQuasiDim` (Georgiou–Hattori–Megaritis–Sereti,
QAGT 42(1), Question 6.11, p. 36): for all positive integers `m < n`, there exists an Alexandroff
`T₀`-space `X` with `dim(X) = m` and `dim_q(X) = n`.

## Proof summary

Take the disjoint union `X = FanPoset m ⊕ BotFan n` with the upper-set Alexandroff `T₀` topology:

* `FanPoset m` has `dim = m` and `dim_q = m ≤ n`.
* `BotFan n` has a bottom element, so `dim = 0 ≤ m`, while its dense open subspace `FanPoset n`
  forces `dim_q = n`.

Since both `dim` and `dim_q` take the maximum over disjoint unions, `dim(X) = m` and
`dim_q(X) = n`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4774

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.AlexandroffDimensions

/-- Positive resolution of `TBE-OP-4774`: for all `0 < m < n`, `FanPoset m ⊕ BotFan n` is an
Alexandroff `T₀`-space with `dim = m` and `dim_q = n`. -/
theorem proved : GeorgiouAlexandroffT0ExactCoveringAndQuasiDim := by
  intro m n hm hmn
  let _ : TopologicalSpace (FanPoset m) := upperSetTop (FanPoset m)
  let _ : TopologicalSpace (BotFan n) := upperSetTop (BotFan n)
  have _ : T0Space (FanPoset m) := t0Space_upperSetTop (FanPoset m)
  have _ : T0Space (BotFan n) := t0Space_upperSetTop (BotFan n)
  refine ⟨FanPoset m ⊕ BotFan n, inferInstance,
    isAlexandroffSpace_sum (isAlexandroffSpace_upperSetTop _) (isAlexandroffSpace_upperSetTop _),
    t0Space_sum, ⟨⟨Sum.inl FanPoset.top⟩, ?_, Or.inr ?_⟩, ?_, ?_⟩
  · exact coveringDimLe_sum (fanPoset_coveringDimLe m)
      (coveringDimLe_mono (Nat.zero_le m) (botFan_coveringDimLe_zero n))
  · intro h
    exact fanPoset_not_coveringDimLe_pred hm (coveringDimLe_of_sum_left h)
  · exact quasiCoveringDimLe_sum
      (quasiCoveringDimLe_mono (le_of_lt hmn) (fanPoset_quasiCoveringDimLe m))
      (botFan_quasiCoveringDimLe n)
  · intro h
    exact botFan_not_quasiCoveringDimLe_pred (lt_trans hm hmn) (quasiCoveringDimLe_of_sum_right h)

end TopologyByExample.OpenProblems.Solutions.TbeOp4774
