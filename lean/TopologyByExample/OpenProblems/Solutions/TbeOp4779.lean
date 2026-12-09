/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Solutions.AlexandroffDimensions

/-!
# Resolution of `TBE-OP-4779` (`GeorgiouAlexandroffT0ExactSmallIndAndQuasiDim`)

Proves `GeorgiouAlexandroffT0ExactSmallIndAndQuasiDim` (Georgiou–Hattori–Megaritis–Sereti,
QAGT 42(1), Question 6.12, p. 36): for all positive integers `m, n`, there exists an Alexandroff
`T₀`-space `X` with `ind(X) = m` and `dim_q(X) = n`.

## Proof summary

Take the disjoint union `X = ChainPoset m ⊕ FanPoset n` with the upper-set Alexandroff `T₀`
topology:

* `ChainPoset m` has `ind = m` and `dim_q = 0 ≤ n`.
* `FanPoset n` has `ind ≤ 1 ≤ m` and `dim_q = n`.

Since both `ind` and `dim_q` take the maximum over disjoint unions, `ind(X) = m` and
`dim_q(X) = n`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4779

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.AlexandroffDimensions

/-- Positive resolution of `TBE-OP-4779`: for all `0 < m` and `0 < n`, `ChainPoset m ⊕ FanPoset n`
is an Alexandroff `T₀`-space with `ind = m` and `dim_q = n`. -/
theorem proved : GeorgiouAlexandroffT0ExactSmallIndAndQuasiDim := by
  intro m n hm hn
  let _ : TopologicalSpace (ChainPoset m) := upperSetTop (ChainPoset m)
  let _ : TopologicalSpace (FanPoset n) := upperSetTop (FanPoset n)
  have _ : T0Space (ChainPoset m) := t0Space_upperSetTop (ChainPoset m)
  have _ : T0Space (FanPoset n) := t0Space_upperSetTop (FanPoset n)
  refine ⟨ChainPoset m ⊕ FanPoset n, inferInstance,
    isAlexandroffSpace_sum (isAlexandroffSpace_upperSetTop _) (isAlexandroffSpace_upperSetTop _),
    t0Space_sum, ⟨⟨Sum.inl 0⟩, ?_, Or.inr ?_⟩, ?_, ?_⟩
  · exact smallInductiveDimLe_sum (chainPoset_smallInductiveDimLe m)
      (smallInductiveDimLe_mono hm (fanPoset_smallInductiveDimLe_one n))
  · intro h
    obtain ⟨m', rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hm)
    exact chainPoset_not_smallInductiveDimLe_pred m' (smallInductiveDimLe_of_sum_left h)
  · exact quasiCoveringDimLe_sum
      (quasiCoveringDimLe_mono (Nat.zero_le n) (chainPoset_quasiCoveringDimLe_zero m))
      (fanPoset_quasiCoveringDimLe n)
  · intro h
    exact fanPoset_not_quasiCoveringDimLe_pred hn (quasiCoveringDimLe_of_sum_right h)

end TopologyByExample.OpenProblems.Solutions.TbeOp4779
