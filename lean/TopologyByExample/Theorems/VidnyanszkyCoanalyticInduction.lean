/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Constructions.Polish.Basic

/-!
# Vidnyánszky's coanalytic induction principle

This file states the instance of Zoltán Vidnyánszky's transfinite induction theorem producing
coanalytic sets (Theorem 1.3 of *Transfinite inductions producing coanalytic sets*,
arXiv:1209.4267), which holds in Gödel's constructible universe `V = L`.

For an uncountable Polish space `P` and `M = ℕ → Bool` (Cantor space), we represent finite or
countably infinite sequences in `M` by elements of `ℕ → Bool × M` (where `(false, _)` denotes
an unused slot and `(true, v)` denotes an entry `v ∈ M`; this space is automatically Polish
under the product topology). Given a coanalytic relation `R ⊆ (ℕ → Bool × M) × P × M` whose
every section `{a : M | (A, p, a) ∈ R}` is cofinal in the Turing degrees — here stated with the
stronger (hence strictly weaker as an axiom) linear-slice coding condition
`∃ k m, 0 < k ∧ ∀ n, a (k * n + m) = r n`, which manifestly implies `r ≤_T a` — the principle
produces a coanalytic set `S ⊆ M` (`AnalyticSet Sᶜ`) together with a linearly ordered index
type `ι` (in `V = L`, the countable ordinals `ω₁`), a surjection `p : ι → P`, and a map
`a : ι → M` with `Set.range a = S` such that at every stage `α : ι` there is an enumeration
`A : ℕ → Bool × M` of the earlier outputs `{a β | β < α}` with `(A, p α, a α) ∈ R`.

This file was written by Antigravity (Google DeepMind's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set MeasureTheory

namespace TopologyByExample

/-- Vidnyánszky's coanalytic induction principle (Theorem 1.3 of Vidnyánszky 2014,
arXiv:1209.4267), which follows from Gödel's axiom of constructibility `V = L`. -/
def VidnyanszkyCoanalyticInduction : Prop :=
  ∀ (P : Type) [TopologicalSpace P] [PolishSpace P], ¬Countable P →
    ∀ (R : Set ((ℕ → Bool × (ℕ → Bool)) × P × (ℕ → Bool))),
      AnalyticSet Rᶜ →
      (∀ (A : ℕ → Bool × (ℕ → Bool)) (p : P) (r : ℕ → Bool),
        ∃ a : ℕ → Bool, (A, p, a) ∈ R ∧
          ∃ k m : ℕ, 0 < k ∧ ∀ n : ℕ, a (k * n + m) = r n) →
      ∃ (S : Set (ℕ → Bool)) (ι : Type) (_ : LinearOrder ι)
        (p : ι → P) (a : ι → (ℕ → Bool)),
        AnalyticSet Sᶜ ∧
        Function.Surjective p ∧
        Set.range a = S ∧
        ∀ α : ι, ∃ A : ℕ → Bool × (ℕ → Bool),
          (∀ β : ι, β < α → ∃ n : ℕ, A n = (true, a β)) ∧
          (∀ (n : ℕ) (v : ℕ → Bool), A n = (true, v) → ∃ β : ι, β < α ∧ a β = v) ∧
          (A, p α, a α) ∈ R

end TopologyByExample
