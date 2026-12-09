/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.AlexandroffDimension.Comb

/-!
# TBE-OP-4776: Alexandroff `T₀`-spaces with `Ind = m ≤ n = dim`

We prove `QagtPartQ3.GeorgiouAlexandroffT0ExactLargeIndAndCoveringDim` (Question 4.32 of the
source): for all positive integers `m ≤ n` there is an Alexandroff `T₀`-space with `Ind = m`
and `dim = n`.

The space is the comb `AlexPoset.Comb (n + 1) m ℓ` with `ℓ i = i - (n - m) - 1`: a chain
`q 0 < ⋯ < q (m - 1)` and `n + 1` minimal points, the first `n - m + 1` of them below `q 0` and
the point `p (n - m + i)` below `q (i - 1)` for `1 ≤ i ≤ m`. All minimal points lie below
`q (m - 1)`, so `dim = n`. A nonempty closed set contains a minimal point `p i`, so the frontier
of an open set containing it lies in the minimal points and `q 0, …, q (ℓ i - 1)`, of height
`≤ m - 1`; hence `Ind ≤ m`. Conversely the closed point `p n` has the minimal neighbourhood
`{p n, q (m - 1)}`, whose frontier contains the same configuration one size smaller; by
induction `Ind ≥ m` (`AlexPoset.not_largeInd_of_config`).

The question is Question 4.32 of the survey *Dimension theory and Alexandroff topological spaces* by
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

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4776

/-- Every pair `Ind = m ≤ n = dim` of positive integers is realised by an Alexandroff
`T₀`-space. -/
theorem proved : GeorgiouAlexandroffT0ExactLargeIndAndCoveringDim := by
  intro m n hm hmn
  let ℓ : ℕ → ℕ := fun i => i - (n - m) - 1
  have h0 : ℓ 0 = 0 := by simp [ℓ]
  refine ⟨Comb (n + 1) m ℓ, inferInstance, isAlexandroffSpace, inferInstance,
    ⟨⟨Comb.p 0⟩, ?_, Or.inr ?_⟩, Comb.dim_exact n hm h0 fun i hi => by simp only [ℓ]; omega⟩
  · have := Comb.largeInd_le (b := m) (m - 1) (Nat.succ_pos n) h0
      fun i hi => by simp only [ℓ]; omega
    rwa [Nat.sub_add_cancel hm] at this
  · refine Comb.not_largeInd (m - 1) (fun i => ⟨min (i + (n - m)) n, by omega⟩)
      (fun j => ⟨min (j - 1) (m - 1), by omega⟩) ?_ ?_ ?_ ?_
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

end TopologyByExample.OpenProblems.Solutions.TbeOp4776
