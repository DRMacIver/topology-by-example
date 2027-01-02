/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTiming.Fubini

/-!
# The strictly increasing sequence of finite Fubini powers

The square is tall, so it does not reduce to Fin. Order reflection
after appending a factor propagates this obstruction to all levels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TallIdeal

namespace TopologyByExample.Alpha.Timing

/-- The square is tall. Either one fibre suffices, or the entire
given set is already small. -/
theorem tall_square : Tall (fubini fin) := by
  intro s hs
  by_cases h : (labels index s).Nonempty
  · obtain ⟨i, hi⟩ := h
    refine ⟨{x ∈ s | index x = i}, fun _ h ↦ h.1, hi, (finite_singleton i).subset ?_⟩
    intro j hj
    obtain ⟨x, hx, he⟩ :=
      (show {x ∈ {x ∈ s | index x = i} | index x = j}.Infinite from hj).nonempty
    exact he.symm.trans hx.2
  exact ⟨s, Subset.rfl, hs, finite_empty.subset fun i hi ↦ h ⟨i, hi⟩⟩

/-- Stage n uses n + 1 copies of Fin. Stage zero means infinitely many
replies, stage one the grid rule and stage two the cube rule. -/
def stage : ℕ → Set (Set ℕ)
  | 0 => fin
  | n + 1 => fubini (stage n)

/-- Every finite Fubini power gives a proper ideal. -/
theorem law_stage (n : ℕ) : Law (stage n) := by
  induction n with
  | zero => exact law_fin
  | succ n ih => exact law_fubini ih

/-- No level admits a reduction to the preceding level. -/
theorem not_below_previous (n : ℕ) : ¬ Below (stage (n + 1)) (stage n) := by
  induction n with
  | zero => exact (tall_iff (law_stage 1)).mp tall_square
  | succ n ih => exact fun h ↦ ih ((fubini_below_iff (law_stage (n + 1)) (law_stage n)).mp h)

private theorem monotone {m n : ℕ} (h : m ≤ n) : Below (stage m) (stage n) := by
  induction h with
  | refl => exact Below.refl _
  | @step n _ ih => exact ih.trans (below_fubini (law_stage n))

/-- Finite Fubini powers are ordered exactly by their exponents. -/
theorem stage_below_iff {m n : ℕ} : Below (stage m) (stage n) ↔ m ≤ n :=
  ⟨fun h ↦ le_of_not_gt fun hn ↦ not_below_previous n ((monotone hn).trans h), monotone⟩

end TopologyByExample.Alpha.Timing
