/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import Mathlib.Data.Set.Countable

/-!
# Unbounded scales and fast approximation levels

In the chained-level construction of a compact L-space, a scale prescribes lower bounds
on the gaps between consecutive approximation levels. For a fixed monotone test function,
only countably many indices can have all sufficiently late gaps bounded by that test.
This is the counting argument of §1.5 of `perfect-normality-26.md`.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

namespace TopologyByExample.Forcing.CompactLSpaces

/-- For a fixed starting position and level, all sequences which are subsequently slow
have their indices bounded by one member of the scale. -/
theorem exists_bound_for_slow_levels {ι : Type*} [LinearOrder ι]
    (f a : ι → ℕ → ℕ) (g : ℕ → ℕ) (hf : ∀ i, Monotone (f i))
    (hfmono : ∀ i j, i ≤ j → ∃ k, ∀ n ≥ k, f i n ≤ f j n)
    (hunbounded : ∀ H : ℕ → ℕ, ∃ i, ∀ k, ∃ n ≥ k, H n < f i n)
    (ha : ∀ i n, n ≤ a i n) (hstep : ∀ i n, f i (a i n) ≤ a i (n + 1))
    (hg : Monotone g) (k m : ℕ) :
    ∃ i, ∀ j, a j k = m → (∀ n ≥ k, a j (n + 1) ≤ g (a j n)) → j ≤ i := by
  let bound (t : ℕ) : ℕ := Nat.rec m (fun _ z => g z) t
  let H : ℕ → ℕ := fun n => bound (n - k + 1)
  obtain ⟨i, hi⟩ := hunbounded H
  refine ⟨i, fun j hj₀ hj₁ => ?_⟩
  by_contra! hji
  obtain ⟨d, hd⟩ := hfmono i j hji.le
  obtain ⟨n, hn, hgt⟩ := hi (max k d)
  have hkj : k ≤ n := (le_max_left k d).trans hn
  have hdj : d ≤ n := (le_max_right k d).trans hn
  have hb (t : ℕ) : a j (k + t) ≤ bound t := by
    induction t with
    | zero => exact hj₀.le
    | succ t ih =>
      exact (hj₁ (k + t) (Nat.le_add_right k t)).trans (hg ih)
  have hnext : a j (n + 1) ≤ H n := by
    simpa only [H, show k + (n - k + 1) = n + 1 by omega] using hb (n - k + 1)
  exact (not_lt_of_ge ((hd n hdj).trans (((hf j) (ha j n)).trans
    ((hstep j n).trans hnext)))) hgt

/-- If initial segments of the index order are countable, only countably many level sequences
can have every sufficiently late next level bounded by one fixed monotone test. -/
theorem countable_eventually_bounded_levels {ι : Type*} [LinearOrder ι]
    (hcount : ∀ i : ι, (Set.Iic i).Countable)
    (f a : ι → ℕ → ℕ) (g : ℕ → ℕ) (hf : ∀ i, Monotone (f i))
    (hfmono : ∀ i j, i ≤ j → ∃ k, ∀ n ≥ k, f i n ≤ f j n)
    (hunbounded : ∀ H : ℕ → ℕ, ∃ i, ∀ k, ∃ n ≥ k, H n < f i n)
    (ha : ∀ i n, n ≤ a i n) (hstep : ∀ i n, f i (a i n) ≤ a i (n + 1))
    (hg : Monotone g) : {i | ∃ k, ∀ n ≥ k, a i (n + 1) ≤ g (a i n)}.Countable := by
  let group (k m : ℕ) : Set ι := {i | a i k = m ∧ ∀ n ≥ k, a i (n + 1) ≤ g (a i n)}
  have hgroup (k m : ℕ) : (group k m).Countable := by
    obtain ⟨i, hi⟩ := exists_bound_for_slow_levels f a g hf hfmono hunbounded ha hstep hg k m
    exact (hcount i).mono fun j hj => hi j hj.1 hj.2
  refine (Set.countable_iUnion fun k => Set.countable_iUnion fun m => hgroup k m).mono ?_
  rintro i ⟨k, hk⟩
  exact Set.mem_iUnion.mpr ⟨k, Set.mem_iUnion.mpr ⟨a i k, rfl, hk⟩⟩

end TopologyByExample.Forcing.CompactLSpaces
