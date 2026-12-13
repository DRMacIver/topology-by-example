/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0502.Scalar

/-!
# A single adjustment of an expanding map

In the perturbation argument of Minc, §2, a Lipschitz map is adjusted to obtain
crookedness at one prescribed scale. We work with lifts on the real line.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

/-- The symmetry, expansion and regularity maintained at each finite stage. -/
structure Stage (f : ℝ → ℝ) : Prop where
  /-- A finite global Lipschitz bound. -/
  lip : ∃ s, LipschitzWith s f
  /-- Point symmetry about zero. -/
  odd : ∀ x, f (-x) = -f x
  /-- Translation rule for a degree-two lift. -/
  period : ∀ (k : ℤ) (x : ℝ), f (2 * k + x) = 4 * k + f x
  /-- Uniform stretching of intervals. -/
  expands : ∀ I : Set ℝ, IsCompact I → IsConnected I → (3 / 2) * diam I ≤ diam (f '' I)

/-- Crookedness in terms of approximate nesting. -/
def Bends (f : ℝ → ℝ) (μ δ : ℝ) : Prop :=
  ∀ I J : Set ℝ, IsCompact I → IsConnected I → IsCompact J → IsConnected J →
    (I ∩ J).Nonempty → diam (f '' (I ∪ J)) ≤ μ →
      (∀ x ∈ f '' I, ∃ y ∈ f '' J, |x - y| ≤ δ) ∨
        (∀ x ∈ f '' J, ∃ y ∈ f '' I, |x - y| ≤ δ)

/-- The single-scale approximation theorem for expanding lifts. -/
def Adjustment : Prop :=
  ∀ (f : ℝ → ℝ), Stage f → ∀ μ δ η : ℝ, 0 < μ → 0 < δ → 0 < η →
    ∃ (g : ℝ → ℝ) (n : ℕ), Stage g ∧ (∀ x, |g x - f x| ≤ η) ∧ Bends (g^[n]) μ δ

end TopologyByExample.OpenProblems.Solutions.TbeOp0502
