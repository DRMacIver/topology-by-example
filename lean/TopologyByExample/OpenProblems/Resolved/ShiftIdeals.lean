/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftIdeals.Maximal
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# Shift orbit closures in the remainder of the integers

Zelenyuk's negative answer to the increasing chain question also
gives the covering by maximal orbit closures. See Hart and van Mill,
Problems on βℕ, arXiv:2205.11204v5, Problems 31–32 and the following
comment. We apply a proof for countable groups using distances to
clopen sets and a backwards recursion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.ShiftIdeals

/-- TBE-OP-2114. No infinite strictly increasing sequence exists. -/
theorem no_chain :
    ¬ Opit1SetTheoretic.HartVanMillStrictlyIncreasingShiftOrbitClosures :=
  TopologyByExample.ShiftIdeals.no_chain (G := ℤ)

/-- TBE-OP-3735. The same result applies to the expanded formulation. -/
theorem no_chain_pearl :
    ¬ PearlTopologyProceedings1.PearlS03ShiftOrbitClosuresBetaIntAscending :=
  no_chain

/-- TBE-OP-2594. Every point lies in a maximal orbit closure. -/
theorem no_outside :
    ¬ BetaNatAndUltrafilters.ExistsUltrafilterOutsideMaximalShiftOrbitClosure := by
  rintro ⟨p, hp⟩
  obtain ⟨q, hq, hm⟩ := TopologyByExample.ShiftIdeals.exists_maximal p
  obtain ⟨r, hr⟩ := hp q hq
  exact hm r hr

end TopologyByExample.OpenProblems.Solutions.ShiftIdeals
