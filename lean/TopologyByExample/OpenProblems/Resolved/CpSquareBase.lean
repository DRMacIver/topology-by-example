/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.PartitionOfUnity

/-!
# Sampling data for a map onto the square of a function space

The two indices have different jobs. At precision n we search successively
finer covers indexed by k. The covers do not depend on n, but we read
different pairs of samples at each precision. An input value is read through
a normalized difference, so fine spatial scales eventually give small readings.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CpSquare

/-- The two output coordinates with the maximum norm. -/
abbrev E := ℝ × ℝ

/-- Accuracy at precision n. -/
def δ (n : ℕ) : ℝ := (1 / 2 : ℝ) ^ n

theorem δ_pos (n : ℕ) : 0 < δ n := pow_pos (by norm_num) n

/-- The first precision step must be able to read unbounded functions. -/
def scale (n k : ℕ) : ℝ := if n = 0 then (k : ℝ) + 1 else δ n

theorem scale_pos (n k : ℕ) : 0 < scale n k := by
  unfold scale
  split
  · positivity
  · exact δ_pos n

/-- Open covers of F in the ambient space X, with interior plateaux
and a separate pair of samples at every precision and cell. -/
structure Grid (X : Type) [MetricSpace X] (F : Set X) (I : ℕ → Type) where
  /-- Spatial cells at refinement k. -/
  B : (k : ℕ) → I k → Set X
  /-- Only finitely many cells at a fixed refinement occur near any point. -/
  lf : ∀ k, LocallyFinite (B k)
  /-- The mesh tends to zero. -/
  diam : ∀ k i, ∀ x ∈ B k i, ∀ y ∈ B k i, dist x y < 1 / ((k : ℝ) + 1)
  /-- Bumps on the cells. -/
  ρ : (k : ℕ) → I k → C(X, ℝ)
  /-- Bumps take nonnegative values. -/
  nonneg : ∀ k i x, 0 ≤ ρ k i x
  /-- Bumps are bounded by one. -/
  le_one : ∀ k i x, ρ k i x ≤ 1
  /-- Each bump vanishes off its cell. -/
  support : ∀ k i, Function.support (ρ k i) ⊆ B k i
  /-- At each refinement the interior plateaux cover F. -/
  plateau : ∀ k (x : X), x ∈ F → ∃ i, ∀ᶠ y in 𝓝 x, ρ k i y = 1
  /-- The sample the encoder may move. -/
  p : ℕ → (k : ℕ) → I k → X
  /-- The reference sample for the difference. -/
  q : ℕ → (k : ℕ) → I k → X
  /-- Moving samples lie in the corresponding cell. -/
  hp : ∀ n k i, p n k i ∈ B k i
  /-- Reference samples lie in the corresponding cell. -/
  hq : ∀ n k i, q n k i ∈ B k i
  /-- Moving samples are globally distinct. -/
  fresh : Function.Injective (fun a : ℕ × (Σ k, I k) ↦ p a.1 a.2.1 a.2.2)
  /-- No moving sample is a reference sample. -/
  sep : ∀ n k i m l j, p n k i ≠ q m l j

namespace Grid

variable {X : Type} [MetricSpace X] {F : Set X} {I : ℕ → Type}

/-- The normalized reading at one cell. -/
def diff (d : Grid X F I) (n k : ℕ) (i : I k) (g : CpSpace X) : ℝ :=
  (g.val (d.p n k i) - g.val (d.q n k i)) / δ n

/-- A closed set on which the encoder is required to preserve the input.
All samples that may still need to move lie outside this set. -/
def Lock (d : Grid X F I) (n : ℕ) (P : Set X) : Prop :=
  IsClosed P ∧ ∀ m ≥ n, ∀ k i, d.p m k i ∉ P

end Grid
end TopologyByExample.OpenProblems.Resolved.CpSquare
