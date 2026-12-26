/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Spaces.TwoSidedGapConstruction
import TopologyByExample.Spaces.TwoSidedGapRemainder

/-!
# The positive consistency direction of Vaughan's almost compact question

At tower number ℵ₁ the shifted complements of a tower of minimal length can
be split into a capturing two-sided gap. Inseparability of its tails gives
nonnormality and a singleton Stone–Čech remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.TwoSidedGapSolution

open TwoSidedGap Opit1SetTheoretic

/-- TBE-OP-3683 under the hypothesis that the tower number equals ℵ₁. -/
public theorem op3683 (ht : towerNumber = Cardinal.aleph 1) :
    VaughanSeparableFcCcNonNormalAlmostCompact := by
  obtain ⟨G, h⟩ := exists_captures_iff.mpr ht
  exact ⟨G.Space, inferInstance, inferInstance, inferInstance, inferInstance,
    G.countablyCompactSpace_of_captures h, G.not_normalSpace, G.stoneCech_remainder_iff.mpr h⟩

end TopologyByExample.OpenProblems.Resolved.TwoSidedGapSolution
