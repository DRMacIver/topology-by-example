/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.Solutions.TbeOp1328.Example

/-!
# No continuous splitting of Minkowski sums in Banach spaces

We disprove `RepovsSemenovMinkowskiSumContinuousSplittingBanach`:
closed convex subsets of a Banach space need not admit continuous splitting maps
`a : A + B → A`, `b : A + B → B` with `c = a(c) + b(c)`. The counterexample lives in
`Fin 3 → ℝ` with its sup norm, which is a Banach space.

The answer is negative by M. V. Balashov and D. Repovš, "On the splitting problem for selections",
J. Math. Anal. Appl. 355 (2009), 277–287 (arXiv:0807.3104), Example 1.1, where compact convex sets
in `ℝ³` built from an upper unit half-circle at height `0`, a lower half-circle at height `1` and a
vertical unit segment are shown to admit no continuous splitting, by an exposed-point argument. The
exposed-point idea is the source's. The sets formalized here are a simplified variant of that
example (a closed convex hull of two planar regions at heights `0` and `1`, with test points at
constant height `1`): the reference and this variant were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. In the
formalization the half-disks are further replaced by parabolic regions `v₀ + v₁² ≤ 1`, so that the
exposing functionals are polynomial; see `TbeOp1328.not_exists_continuous`. The set `A` is then
closed and convex but unbounded, whereas the source's sets are compact; the question asks only for
closed convex sets, so both examples answer it. Only the continuity of `a` is used.

Not claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1767

open TopologyByExample.OpenProblems.RecentProgress3Part2
open TopologyByExample.OpenProblems.Solutions.TbeOp1328 (setA setB isClosed_setA convex_setA
  isClosed_setB convex_setB not_exists_continuous)

/-- A convex set in the sense of Mathlib is convex in the sense of `IsRealConvex`. -/
theorem isRealConvex_of_convex {S : Set (Fin 3 → ℝ)} (hS : Convex ℝ S) : IsRealConvex S :=
  fun _ hx _ hy t ht0 ht1 => hS hx hy (sub_nonneg.2 ht1) ht0 (by ring)

/-- The continuous splitting problem for Minkowski sums of closed convex sets
(Banach case) has a negative answer. -/
theorem disproved : ¬ RepovsSemenovMinkowskiSumContinuousSplittingBanach := by
  intro h
  obtain ⟨a, b, ha, -, hab⟩ := h (Fin 3 → ℝ) setA setB inferInstance isClosed_setA
    (isRealConvex_of_convex convex_setA) isClosed_setB (isRealConvex_of_convex convex_setB)
  exact not_exists_continuous ⟨a, ha, fun c => by rw [hab c]; simp⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1767
