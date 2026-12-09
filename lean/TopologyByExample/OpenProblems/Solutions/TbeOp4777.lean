/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Solutions.AlexandroffDimensions

/-!
# Resolution of `TBE-OP-4777` (`GeorgiouAlexandroffT0ExactRelativeCoveringDims`)

Proves `GeorgiouAlexandroffT0ExactRelativeCoveringDims` (Georgiou–Hattori–Megaritis–Sereti,
QAGT 42(1), Question 5.17, p. 31): for all positive integers `m ≤ n ≤ k`, there exist an
Alexandroff `T₀`-space `X` and `Q ⊆ X` with `dim(Q, X) = m`, `dim*(Q, X) = n`, and
`r-dim(Q, X) = k`.

## Proof summary

Take the three-piece disjoint union `X = (FanPoset m ⊕ FanPoset n) ⊕ BotFan k` with subset `Q`
combining:

* `univ ⊆ FanPoset m`: `dim = m`, `dim* = m`, `r-dim = m`.
* `fanMins n ⊆ FanPoset n`: `dim = 0`, `dim* = n`, `r-dim = n`.
* `botFanTop k ⊆ BotFan k`: `dim = 0`, `dim* = 0`, `r-dim = k`.

Since `dim`, `dim*`, and `r-dim` each take the maximum over disjoint unions of pairs, we obtain
`dim(Q, X) = m`, `dim*(Q, X) = n`, and `r-dim(Q, X) = k`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4777

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.AlexandroffDimensions
open Set

/-- Positive resolution of `TBE-OP-4777`: for all `0 < m ≤ n ≤ k`, the disjoint union of
`(FanPoset m, univ)`, `(FanPoset n, fanMins n)`, and `(BotFan k, botFanTop k)` realizes
`dim(Q, X) = m`, `dim*(Q, X) = n`, and `r-dim(Q, X) = k`. -/
theorem proved : GeorgiouAlexandroffT0ExactRelativeCoveringDims := by
  intro m n k hm hmn hnk
  let _ : TopologicalSpace (FanPoset m) := upperSetTop (FanPoset m)
  let _ : TopologicalSpace (FanPoset n) := upperSetTop (FanPoset n)
  let _ : TopologicalSpace (BotFan k) := upperSetTop (BotFan k)
  have _ : T0Space (FanPoset m) := t0Space_upperSetTop (FanPoset m)
  have _ : T0Space (FanPoset n) := t0Space_upperSetTop (FanPoset n)
  have _ : T0Space (BotFan k) := t0Space_upperSetTop (BotFan k)
  have _ : T0Space (FanPoset m ⊕ FanPoset n) := t0Space_sum
  let Q₁₂ : Set (FanPoset m ⊕ FanPoset n) := (Sum.inl '' (univ : Set (FanPoset m))) ∪
    (Sum.inr '' fanMins n)
  let Q : Set ((FanPoset m ⊕ FanPoset n) ⊕ BotFan k) :=
    (Sum.inl '' Q₁₂) ∪ (Sum.inr '' botFanTop k)
  refine ⟨(FanPoset m ⊕ FanPoset n) ⊕ BotFan k, inferInstance, Q,
    isAlexandroffSpace_sum
      (isAlexandroffSpace_sum (isAlexandroffSpace_upperSetTop _) (isAlexandroffSpace_upperSetTop _))
      (isAlexandroffSpace_upperSetTop _),
    t0Space_sum, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact relDimLe_sum
      (relDimLe_sum (fanPoset_relDimLe m univ)
        (relDimLe_mono (Nat.zero_le m) (fanPoset_relDimLe_zero_mins n)))
      (relDimLe_mono (Nat.zero_le m) (botFan_relDimLe_zero k (botFanTop k)))
  · intro h
    exact fanPoset_not_relDimLe_pred_univ hm (relDimLe_of_sum_left (relDimLe_of_sum_left h))
  · exact relDimStarLe_sum
      (relDimStarLe_sum (relDimStarLe_mono hmn (fanPoset_relDimStarLe m univ))
        (fanPoset_relDimStarLe n (fanMins n)))
      (relDimStarLe_mono (Nat.zero_le n) (botFan_relDimStarLe_zero k (botFanTop k)))
  · intro h
    exact fanPoset_not_relDimStarLe_pred_mins (lt_of_lt_of_le hm hmn)
      (relDimStarLe_of_sum_right (relDimStarLe_of_sum_left h))
  · exact relRDimLe_sum
      (relRDimLe_sum (relRDimLe_mono (hmn.trans hnk) (fanPoset_relRDimLe m univ))
        (relRDimLe_mono hnk (fanPoset_relRDimLe n (fanMins n))))
      (botFan_relRDimLe k (botFanTop k))
  · intro h
    exact botFan_not_relRDimLe_pred_top (lt_of_lt_of_le hm (hmn.trans hnk))
      (relRDimLe_of_sum_right h)

end TopologyByExample.OpenProblems.Solutions.TbeOp4777
