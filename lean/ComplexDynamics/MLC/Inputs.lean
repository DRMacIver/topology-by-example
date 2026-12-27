/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Charts

@[expose] public section

/-! # The current frontier

`mlc_of_inputs`: MLC from accepted results and the present list of unproved NEW statements,
* `SizeBase.copy_sub` and `ChartsAt`: Sections 1-8 of [Jas26a] (which rest on linear amplification),
* `FirstStep`: Sections 2-12 of [Jas26b],
* `Crossing.RecordInputs`: Sections 2 and 14-21 of [Jas26b].

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric

namespace MLC

/-- [Jas26a, Section 8]: for each `y ≠ 0` in `M` there are finitely many charts, the same for all primitive
copies. NEW. -/
def ChartsAt (T : TuningData) (Ω : List T.P → T.P → Set ℂ) : Prop :=
  ∀ y : M, (y : ℂ) ≠ 0 → ∃ (a : ℕ) (n : Fin a → ℕ) (O : List T.P → T.P → Fin a → Set ℂ)
    (Ψ : List T.P → T.P → Fin a → ℂ → ℂ) (J : List T.P → T.P → ∀ j, Fin (n j) → ℂ → ℂ)
    (e : ∀ j, Fin (n j) → ℂ) (S R δ K : ℝ), 0 < δ ∧
      Charts T Ω y (n := fun j => Fin (n j)) O Ψ J e S R δ K

/-- The field `NewClaims.firstStep`. NEW. -/
def FirstStep (T : TuningData) (rot : T.P → ℝ) (θ : ℝ) : Prop :=
  ∃ A C : ℝ, ∃ p₀ : ℕ, 0 ≤ A ∧ ∀ l : ℕ → T.P, (∀ n, T.satellite (l n)) →
    ∀ n, 1 ≤ n → p₀ ≤ T.period (l n) → (∀ k < n, T.period (l k) < T.period (l n)) →
    (T.period (l (n - 1)) < (T.period (l n) : ℝ) ^ θ ∨ (T.period (l n) : ℝ) ^ (-θ) < |rot (l n)|) →
    ∀ ψ, Unif ψ (T.main (T.pre l n)) (T.center (T.pre l n)) →
    ∃ (μ Ψ : ℂ → ℂ) (ζ : ℂ), ContinuousOn μ (Subtype.val '' T.copy (T.pre l (n + 1))) ∧
      μ (T.root (T.pre l (n + 1))) = ζ ∧
      (∀ w ∈ closedBall ζ ((T.period (l n) : ℝ) ^ (-(1 / 4) : ℝ) / 2), DifferentiableAt ℂ Ψ w ∧
        ‖deriv Ψ w‖ ≤ C * ‖deriv ψ 0‖) ∧
      ∀ c ∈ connectedComponentIn {c ∈ Subtype.val '' T.copy (T.pre l (n + 1)) |
          ‖μ c - ζ‖ ≤ (T.period (l n) : ℝ) ^ (-(1 / 4) : ℝ) / 2} (T.root (T.pre l (n + 1))),
        c = Ψ (μ c) ∧ (c ≠ T.root (T.pre l (n + 1)) →
          ‖μ c - ζ‖ ≤ Real.exp (A * (T.period (l n) : ℝ) ^ (1 / 10 : ℝ) / T.period (l n)) - 1)

variable {T : TuningData} {rot : T.P → ℝ} {θ : ℝ} {Ω : List T.P → T.P → Set ℂ} {B : List T.P → T.P → ℂ → ℂ}
  {L : ℝ} {Φ : ℂ → ℂ}

end MLC
