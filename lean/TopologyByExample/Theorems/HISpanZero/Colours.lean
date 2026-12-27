/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HISpanZero.Alternating

/-!
# Alternating the colours of a discrete separator

At the initial position one colour is absent. At the final position the other
is absent. Outside the region prescribed for a step, a colour is present at
both ends of that step. Alternating the order of the colours gives the two
families of holes for the finite selection theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HISpanZero

variable {X : Type*} [TopologicalSpace X]

/-- A sequence of two-coloured closed sets separating its two ends. -/
structure Colours {n : ℕ} (P : Fin n → Set X) where
  /-- The colour absent at the end of the walk. -/
  lower : ℕ → Set X
  /-- The colour absent at the start of the walk. -/
  upper : ℕ → Set X
  hl : ∀ i, IsClosed (lower i)
  hu : ∀ i, IsClosed (upper i)
  sep : ∀ i, Disjoint (lower i) (upper i)
  start : upper 0 = ∅
  finish : lower n = ∅
  step : ∀ i : Fin n, ∀ x ∉ P i,
    x ∈ lower i ∩ lower (i.val + 1) ∨ x ∈ upper i ∩ upper (i.val + 1)

/-- Swap the two colours at odd positions to get alternating membership. -/
def Colours.alternating {n : ℕ} {P : Fin n → Set X} (c : Colours P)
    (ho : n % 2 = 1) : Alternating P where
  H i := if i % 2 = 0 then c.upper i else c.lower i
  J i := if i % 2 = 0 then c.lower i else c.upper i
  hc i := by
    split
    · exact c.hu i
    · exact c.hl i
  jc i := by
    split
    · exact c.hl i
    · exact c.hu i
  sep i := by
    split
    · exact (c.sep i).symm
    · exact c.sep i
  start := c.start
  finish := by simpa only [ho, one_ne_zero, ite_false] using c.finish
  step i x hx := by
    by_cases h : i.val % 2 = 0
    · simpa [h, show (i.val + 1) % 2 ≠ 0 by omega] using (c.step i x hx).symm
    · simpa [h, show (i.val + 1) % 2 = 0 by omega] using c.step i x hx

end TopologyByExample.HISpanZero
