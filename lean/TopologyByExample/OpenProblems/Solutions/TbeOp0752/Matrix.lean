/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1724
public import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# Matrix tests for almost disjoint families

These definitions record the scalar diagonal and uniform off-diagonal tail conditions
used in the matrix argument of Koszmider and Laustsen.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0752

open Set Filter Topology

/-- A real matrix with uniformly bounded absolute row sums. -/
def BoundedRows (M : ℕ → ℕ → ℝ) : Prop :=
  ∃ C : ℝ, ∀ k : ℕ, ∀ s : Finset ℕ, ∑ n ∈ s, |M k n| ≤ C

/-- The sum on the columns of the branch has a limit along its rows. -/
def Accepts (M : ℕ → ℕ → ℝ) (b : Set ℕ) : Prop :=
  ∃ c : ℝ, Tendsto (fun k ↦ ∑' n, b.indicator (M k) n) (atTop ⊓ 𝓟 b) (𝓝 c)

/-- Uniform control of the off-diagonal tails from one branch to another. -/
def Tails (M : ℕ → ℕ → ℝ) (rows cols : Set ℕ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ k ∈ rows, ∀ s : Finset ℕ,
    (∀ n ∈ s, n ∈ cols ∧ N ≤ n ∧ n ≠ k) → ∑ n ∈ s, |M k n| ≤ ε

/-- On this set the diagonal converges and the off-diagonal tails vanish uniformly. -/
def Good (M : ℕ → ℕ → ℝ) (b : Set ℕ) : Prop :=
  (∃ c : ℝ, Tendsto (fun k ↦ M k k) (atTop ⊓ 𝓟 b) (𝓝 c)) ∧ Tails M b b

/-- An accepted family forces a common limit for the diagonal, outside countably many branches,
and gives uniform bounds from each remaining branch to every other one. -/
def Controls (A : Set (Set ℕ)) (M : ℕ → ℕ → ℝ) : Prop :=
  ∃ (c : ℝ) (s : Set A), s.Countable ∧ ∀ a : A, a ∉ s →
    Tendsto (fun k ↦ M k k) (atTop ⊓ 𝓟 a.val) (𝓝 c) ∧
    ∀ b : A, b ∉ s → Tails M a.val b.val

/-- A family on which all but countably many acceptances imply scalar control. -/
def Few (A : Set (Set ℕ)) : Prop :=
  ∀ M : ℕ → ℕ → ℝ, BoundedRows M → {a : A | ¬ Accepts M a.val}.Countable → Controls A M

end TopologyByExample.OpenProblems.Solutions.TbeOp0752
