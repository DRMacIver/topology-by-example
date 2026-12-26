/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Project
public import TopologyByExample.Forcing.Capture.Signs.Small.Compact
import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# Tests stable under finite simultaneous transfer

Each test is a sequence with uniform bounds on degree, total weight and
the sum of each coefficient over the sequence. The latter bound needs
only finite sums to state. All the bounds survive coefficientwise limits
along a common substitution.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

open Filter Topology

/-- A sequence with a summable bound at every fixed monomial. -/
structure Probe (κ : Type*) where
  /-- The series in order. -/
  tests : ℕ → Series κ
  /-- Degree bound. -/
  degree : ℕ
  /-- Weight bound. -/
  cost : ℝ
  /-- Bound on each column across the sequence. -/
  budget : ℝ
  /-- One degree and weight bound throughout. -/
  limited : ∀ n, Weight (tests n) degree cost
  /-- Absolute column sums are bounded. -/
  column : ∀ m, ∀ s : Finset ℕ, ∑ n ∈ s, |tests n m| ≤ budget

variable {α ι κ : Type*} {D : Filter α} {σ : α → Finset κ → Finset ι}

namespace Probe

/-- Evaluations on a row come arbitrarily close to nonnegative on every tail. -/
def Met (p : Probe κ) (z : κ → Bool) :=
  ∀ ε > 0, ∃ᶠ n in atTop, -ε < value (p.tests n) z

theorem tendsto (p : Probe κ) (m : Finset κ) :
    Tendsto (fun n ↦ p.tests n m) atTop (𝓝 0) := by
  have hs : Summable fun n ↦ |p.tests n m| :=
    summable_of_sum_le (fun _ ↦ abs_nonneg _) (p.column m)
  exact hs.of_abs.tendsto_atTop_zero

theorem transfer [D.NeBot] (hs : Separates D σ) {F : α → ℕ → Series ι}
    {G : ℕ → Series κ} (hp : ∀ n, Projects D σ (fun a ↦ F a n) (G n))
    {d : ℕ} {C B : ℝ} (hw : ∀ n, ∀ᶠ a in D, Weight (F a n) d C)
    (hc : ∀ s : Finset ℕ, ∀ᶠ a in D, ∀ m, ∑ n ∈ s, |F a n m| ≤ B) :
    ∃ p : Probe κ, p.tests = G ∧ p.degree = d ∧ p.cost = C ∧ p.budget = B := by
  have hh (m : Finset κ) (s : Finset ℕ) : ∑ n ∈ s, |G n m| ≤ B := by
    have ht : Tendsto (fun a ↦ ∑ n ∈ s, |F a n (σ a m)|) D (𝓝 (∑ n ∈ s, |G n m|)) :=
      tendsto_finsetSum _ fun n _ ↦ (hp n m).abs
    exact le_of_tendsto ht ((hc s).mono fun _ h ↦ h _)
  exact ⟨⟨G, d, C, B, fun n ↦ (hp n).weight hs (hw n), hh⟩, rfl, rfl, rfl, rfl⟩

end Probe

end Walsh

end TopologyByExample.Forcing.CaptureSmall
