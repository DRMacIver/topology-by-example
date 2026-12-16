/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Tactic.LinearCombination
public import Mathlib.Data.Fin.Basic

/-!
# A weighted antichain bound on the cube of three-element chains

Give the three ranks weights 3, 6 and 4, and each vertex the product of the
coordinate weights. The middle level weighs 648. An integer flow runs up the
edges, saturating the weight leaving each vertex below the middle and entering
each vertex above it. Consequently any antichain weighs at most 648.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Cardinals.Unfloored.SignRanks

/-- Half the sum over the three levels of the space of nonzero sign triples,
for a function constant on each level. -/
def weigh (f : Fin 3 → ℕ) : ℕ := 3 * f 0 + 6 * f 1 + 4 * f 2

set_option maxHeartbeats 2000000 in
-- Normalizing the 52 weighted inequalities together exceeds the default limit.
/-- The value of `p` records whether a vertex lies above a member of the
antichain. Its increase pays for the weight of any vertex in the antichain. -/
theorem grid (a p : Fin 3 → Fin 3 → Fin 3 → ℕ)
    (start : ∀ i j k, a i j k ≤ p i j k)
    (finish : ∀ i j k, p i j k ≤ 1)
    (step0 : ∀ i j k x, i < x → p i j k + a x j k ≤ p x j k)
    (step1 : ∀ i j k y, j < y → p i j k + a i y k ≤ p i y k)
    (step2 : ∀ i j k z, k < z → p i j k + a i j z ≤ p i j z) :
    weigh (fun i ↦ weigh (fun j ↦ weigh (a i j))) ≤ 648 := by
  unfold weigh
  linear_combination
    27 * step2 0 0 0 1 (by decide) +
    36 * step2 0 0 1 2 (by decide) +
    18 * step1 0 0 1 1 (by decide) +
    54 * step2 0 1 0 1 (by decide) +
    54 * step2 1 0 0 1 (by decide) +
    36 * step1 0 0 2 1 (by decide) +
    36 * step2 0 1 1 2 (by decide) +
    72 * step1 0 1 1 2 (by decide) +
    36 * step0 0 2 0 1 (by decide) +
    72 * step2 1 0 1 2 (by decide) +
    36 * step1 1 0 1 1 (by decide) +
    108 * step2 1 1 0 1 (by decide) +
    36 * step2 2 0 0 1 (by decide) +
    48 * step1 0 1 2 2 (by decide) +
    24 * step0 0 1 2 1 (by decide) +
    72 * step0 0 2 1 1 (by decide) +
    72 * step1 1 0 2 1 (by decide) +
    48 * step2 1 1 1 2 (by decide) +
    72 * step1 1 1 1 2 (by decide) +
    96 * step0 1 1 1 2 (by decide) +
    48 * step0 1 2 0 2 (by decide) +
    48 * step2 2 0 1 2 (by decide) +
    24 * step1 2 0 1 1 (by decide) +
    24 * step2 2 1 0 1 (by decide) +
    48 * step0 0 2 2 1 (by decide) +
    48 * step1 1 1 2 2 (by decide) +
    96 * step0 1 1 2 2 (by decide) +
    96 * step0 1 2 1 2 (by decide) +
    64 * step0 1 2 2 2 (by decide) +
    27 * start 0 0 0 +
    27 * start 0 0 1 +
    54 * start 0 1 0 +
    36 * start 0 1 1 +
    36 * start 0 2 0 +
    54 * start 1 0 0 +
    54 * start 1 0 1 +
    108 * start 1 1 0 +
    72 * start 1 1 1 +
    36 * start 1 2 0 +
    24 * finish 1 2 0 +
    48 * finish 1 2 1 +
    32 * finish 1 2 2 +
    36 * start 2 0 0 +
    36 * start 2 0 1 +
    48 * finish 2 0 2 +
    72 * start 2 1 0 +
    48 * finish 2 1 0 +
    144 * finish 2 1 1 +
    96 * finish 2 1 2 +
    48 * finish 2 2 0 +
    96 * finish 2 2 1 +
    64 * finish 2 2 2

end TopologyByExample.Cardinals.Unfloored.SignRanks
