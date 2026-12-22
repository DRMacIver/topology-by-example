/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactSelectionOracle

/-!
# Finite pools sampled at recursively chosen times

The predictor must succeed even when the next observation time depends on the
current finite set and bound. Its targets are arbitrary uncountable sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order Filter

namespace TopologyByExample.LabelledLadders

/-- Finite approximations at the countable ordinals, with possible ladder points. -/
structure Pools where
  /-- Endpoint requested at a stage. -/
  tip : I → I
  /-- Earlier labels to consult. -/
  u : I → ℕ → Finset I
  /-- A lower bound for the next time. -/
  v : I → ℕ → ℕ
  /-- Candidate ladder points. -/
  L : I → ℕ → Finset I
  /-- Only earlier labels are consulted. -/
  below : ∀ a n i, i ∈ u a n → i < a
  /-- Consulted labels are retained. -/
  mono : ∀ a, Monotone (u a)
  /-- Times advance. -/
  grow : ∀ a n, n ≤ v a n
  /-- Every earlier label is eventually consulted. -/
  early : ∀ a i, i < a → ∀ᶠ n in atTop, i ∈ u a n
  /-- Prescribed finite intersections and tails can be required from the outset. -/
  seed : ∀ s : Finset I, ∀ k : ℕ, ∃ a, ∀ n, s ⊆ u a n ∧ k ≤ v a n
  /-- All candidate points are consulted. -/
  sub : ∀ a n, L a n ⊆ u a n
  /-- The candidates eventually escape every earlier index. -/
  thin : ∀ a b, b < a → ∀ᶠ n in atTop, ∀ i ∈ L a n, b < i
  /-- Empty stages include closure points of every function. -/
  quiet : ∀ f : I → I, ∃ a, IsSuccLimit a ∧ (∀ n, L a n = ∅) ∧ ∀ b < a, f b < a

namespace Pools

/-- Observation times for a rule on finite sets and bounds. -/
def times (o : Pools) (F : Finset I → ℕ → ℕ) (a : I) : ℕ → ℕ :=
  Nat.rec 0 fun _ m ↦ F (o.u a m) (o.v a m)

/-- Each time strictly exceeds the preceding time. -/
theorem strictMono_times (o : Pools) {F : Finset I → ℕ → ℕ} (hF : ∀ s m, m < F s m)
    (a : I) : StrictMono (o.times F a) :=
  strictMono_nat_of_lt_succ fun n ↦ (o.grow a (o.times F a n)).trans_lt (hF _ _)

/-- A single stage with the requested endpoint beats the bound and hits the
target at arbitrarily late observation times. -/
def Predicts (o : Pools) : Prop :=
  ∀ F : Finset I → ℕ → ℕ, (∀ s m, m < F s m) →
  ∀ (x : I) (P : ℕ → Set I) (h : ℕ → ℕ), (∀ n, ¬(P n).Countable) →
    ∃ a, o.tip a = x ∧ ∀ k, ∃ n ≥ k, let m := o.times F a n
      h m < o.v a m ∧ ∃ i ∈ o.L a m, i ∈ P m

/-- The label of a stage consists of the positive times, each common to all
the labels consulted at the preceding time. -/
structure Labels (o : Pools) (B : I → Set ℕ) (F : Finset I → ℕ → ℕ) : Prop where
  /-- The rule exceeds its input bound. -/
  step : ∀ s m, m < F s m
  /-- The positive times are precisely the label. -/
  eq : ∀ a, B a = range (fun n ↦ o.times F a (n + 1))
  /-- The next time passes all the current tests. -/
  mem : ∀ a n i, i ∈ o.u a (o.times F a n) → o.times F a (n + 1) ∈ B i

end Pools

end TopologyByExample.LabelledLadders
