/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanAverage

/-!
# A parametrized homeomorphism on pointwise null sequences

The three bounds let us combine countably many scalar encodings. Continuity is
for the subspace topology from the product, including in the weight parameter.

This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section
open Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.Carry

/-- Real null sequences, with the subspace topology from the product. -/
abbrev Null := {a : ℕ → ℝ // Tendsto a atTop (𝓝 0)}
/-- The weight at one cell of the current row. -/
abbrev Weight := {b : ℝ // 0 < b ∧ b ≤ 1}
/-- A column in a finite row of length n + 1. -/
abbrev Cell := Σ n : ℕ, Fin (n + 1)
/-- Null sequences indexed by cells, uniformly small on late rows. -/
abbrev Aux := {x : Cell → Null // ∀ ε : ℝ, 0 < ε →
  ∀ᶠ n in atTop, ∀ m : Fin (n + 1), ∀ i, |(x ⟨n, m⟩).val i| < ε}

/-- One real number and an auxiliary null sequence go into a single null sequence. -/
structure Codec where
  /-- Forward map for given scale and weight. -/
  enc : ℝ → Weight → ℝ → Null → Null
  /-- Inverse map for given scale and weight. -/
  dec : ℝ → Weight → Null → ℝ × Null
  left : ∀ {δ : ℝ}, 0 < δ → ∀ b t x, dec δ b (enc δ b t x) = (t, x)
  right : ∀ {δ : ℝ}, 0 < δ → ∀ b y, enc δ b (dec δ b y).1 (dec δ b y).2 = y
  continuous_enc : ∀ {δ : ℝ}, 0 < δ →
    Continuous (fun z : Weight × ℝ × Null ↦ enc δ z.1 z.2.1 z.2.2)
  continuous_dec : ∀ {δ : ℝ}, 0 < δ →
    Continuous (fun z : Weight × Null ↦ dec δ z.1 z.2)
  upper : ∀ {δ : ℝ}, 0 < δ → ∀ (b : Weight) (t : ℝ) (x : Null) (M : ℝ),
    0 ≤ M → (∀ i, |x.val i| ≤ M) →
    ∀ i, |(enc δ b t x).val i| ≤ 3 * M + 5 * δ + 2 * b.val * FanAverage.q t
  lower : ∀ {δ : ℝ}, 0 < δ → ∀ (b : Weight) (y : Null) (M : ℝ),
    0 ≤ M → (∀ i, |y.val i| ≤ M) → ∀ i, |(dec δ b y).2.val i| ≤ 2 * M + δ
  detect : ∀ {δ : ℝ}, 0 < δ → ∀ (b : Weight) (y : Null),
    b.val * FanAverage.q (dec δ b y).1 ≤ 2 * |y.val 0|

end TopologyByExample.OpenProblems.Solutions.Carry
