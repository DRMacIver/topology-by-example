/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.AlexandroffDimension.Comb

/-!
# TBE-OP-4775: Alexandroff `T₀`-spaces with `Ind = m ≤ n = ind`

We prove `QagtPartQ3.GeorgiouAlexandroffT0ExactLargeAndSmallInd` (Question 3.9 of the source):
for all positive integers `m ≤ n` there is an Alexandroff `T₀`-space with `Ind = m` and
`ind = n`.

The space is the comb `AlexPoset.Comb (m + 1) n ℓ` with `ℓ i = i - 1`: a chain
`q 0 < ⋯ < q (n - 1)` and minimal points `p 0, p 1` below `q 0` and `p i` below `q (i - 1)` for
`2 ≤ i ≤ m`. Its height is `n`, so `ind = n`. A nonempty closed set contains a minimal point
`p i`, so the frontier of an open set containing it lies in the minimal points and
`q 0, …, q (i - 2)`, of height `≤ m - 1`; hence `Ind ≤ m`. Conversely the closed point `p m` has
the minimal neighbourhood `{p m, q (m - 1), …, q (n - 1)}`, whose frontier contains the same
configuration one size smaller; by induction `Ind ≥ m` (`AlexPoset.not_largeInd_of_config`).

The question is Question 3.9 of the survey *Dimension theory and Alexandroff topological spaces* by
D. N. Georgiou, Y. Hattori, A. C. Megaritis and F. Sereti (Questions and Answers in General Topology
42 (2024)), where it is posed for arbitrary Alexandroff `T₀`-spaces, finite ones included; the
statement was compared with that paper.
No published answer was found. The construction is the agents' own; it is not claimed as new (it may
well be known), and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.AlexPoset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4775

/-- Every pair `Ind = m ≤ n = ind` of positive integers is realised by an Alexandroff
`T₀`-space. -/
theorem proved : GeorgiouAlexandroffT0ExactLargeAndSmallInd := by
  intro m n hm hmn
  let ℓ : ℕ → ℕ := fun i => i - 1
  have h0 : ℓ 0 = 0 := rfl
  refine ⟨Comb (m + 1) n ℓ, inferInstance, isAlexandroffSpace, inferInstance,
    ⟨⟨Comb.p 0⟩, ?_, Or.inr ?_⟩, Comb.ind_exact (Nat.succ_pos m) (by omega) h0⟩
  · have := Comb.largeInd_le (b := n) (m - 1) (Nat.succ_pos m) h0
      fun i hi => by simp only [ℓ]; omega
    rwa [Nat.sub_add_cancel hm] at this
  · refine Comb.not_largeInd (m - 1) (fun i => ⟨min i m, by omega⟩)
      (fun j => ⟨min (j - 1) (n - 1), by omega⟩) ?_ ?_ ?_ ?_
    · intro i hi j hj h
      have := congrArg Fin.val h
      simp only at this
      omega
    · intro i j h1 h2 h3
      simp only [ℓ]
      omega
    · intro i j h1 h2 h3
      simp only [ℓ]
      omega
    · intro j j' h1 h2 h3
      simp only
      omega

end TopologyByExample.OpenProblems.Solutions.TbeOp4775
