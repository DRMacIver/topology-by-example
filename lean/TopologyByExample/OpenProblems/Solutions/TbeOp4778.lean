/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Solutions.AlexandroffDimensions

/-!
# Resolution of `TBE-OP-4778` (`GeorgiouAlexandroffT0ExactSmallIndAndCoveringDim`)

Proves `GeorgiouAlexandroffT0ExactSmallIndAndCoveringDim` (Georgiou–Hattori–Megaritis–Sereti,
QAGT 42(1), Question 4.35, p. 26): for all positive integers `m, n`, there exists an Alexandroff
`T₀`-space `X` with `ind(X) = m` and `dim(X) = n`.

## Proof summary

Take the disjoint union `X = ChainPoset m ⊕ FanPoset n` with the upper-set Alexandroff `T₀`
topology:

* `ChainPoset m` has `ind = m` and `dim = 0 ≤ n`.
* `FanPoset n` has `ind ≤ 1 ≤ m` and `dim = n`.

Since both `ind` and `dim` take the maximum over disjoint unions, `ind(X) = m` and `dim(X) = n`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4778

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.AlexandroffDimensions

/-- Positive resolution of `TBE-OP-4778`: for all `0 < m` and `0 < n`, `ChainPoset m ⊕ FanPoset n`
is an Alexandroff `T₀`-space with `ind = m` and `dim = n`. -/
theorem proved : GeorgiouAlexandroffT0ExactSmallIndAndCoveringDim := by
  intro m n hm hn
  let _ : TopologicalSpace (ChainPoset m) := upperSetTop (ChainPoset m)
  let _ : TopologicalSpace (FanPoset n) := upperSetTop (FanPoset n)
  have _ : T0Space (ChainPoset m) := t0Space_upperSetTop (ChainPoset m)
  have _ : T0Space (FanPoset n) := t0Space_upperSetTop (FanPoset n)
  refine ⟨ChainPoset m ⊕ FanPoset n, inferInstance,
    isAlexandroffSpace_sum (isAlexandroffSpace_upperSetTop _) (isAlexandroffSpace_upperSetTop _),
    t0Space_sum, ⟨⟨Sum.inl 0⟩, ?_, Or.inr ?_⟩, ⟨⟨Sum.inl 0⟩, ?_, Or.inr ?_⟩⟩
  · exact smallInductiveDimLe_sum (chainPoset_smallInductiveDimLe m)
      (smallInductiveDimLe_mono hm (fanPoset_smallInductiveDimLe_one n))
  · intro h
    obtain ⟨m', rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hm)
    exact chainPoset_not_smallInductiveDimLe_pred m' (smallInductiveDimLe_of_sum_left h)
  · exact coveringDimLe_sum
      (coveringDimLe_mono (Nat.zero_le n) (chainPoset_coveringDimLe_zero m))
      (fanPoset_coveringDimLe n)
  · intro h
    exact fanPoset_not_coveringDimLe_pred hn (coveringDimLe_of_sum_right h)

end TopologyByExample.OpenProblems.Solutions.TbeOp4778
