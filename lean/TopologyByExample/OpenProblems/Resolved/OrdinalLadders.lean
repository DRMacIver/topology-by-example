/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Order.Interval.Set.Basic

/-!
# Ladders that locate an unbounded set

For each unbounded set one ladder has a point of the set between any two
of its steps. Using intervals here lets us work with club guessing to handle
arbitrary unbounded sets.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.OrdinalTests

/-- An increasing ladder at each active point, with the interval guessing property. -/
public structure System (K W : Type) [LinearOrder K] [LinearOrder W] where
  /-- The points that carry a ladder. -/
  active : Set K
  /-- Ladder entries. Values at inactive points are immaterial. -/
  step : K → W → K
  /-- The entries increase strictly. -/
  mono : ∀ d ∈ active, StrictMono (step d)
  /-- Each ladder stays below its point. -/
  below : ∀ d ∈ active, ∀ i, step d i < d
  /-- Each ladder is cofinal below its point. -/
  cofinal : ∀ d ∈ active, ∀ x < d, ∃ i, x < step d i
  /-- Some ladder hits the unbounded set in every interval between steps. -/
  guess : ∀ A : Set K, (∀ a : K, ∃ b ∈ A, a < b) →
    ∃ d ∈ active, ∀ i j : W, i < j → ∃ a ∈ A, step d i < a ∧ a ≤ step d j

end TopologyByExample.OpenProblems.Resolved.OrdinalTests
