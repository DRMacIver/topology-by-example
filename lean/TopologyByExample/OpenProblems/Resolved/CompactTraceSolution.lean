/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactTraceDiamond
public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# Diamond gives the positive consistency side of TBE-OP-1060

Apply the ordinal trace example. The first uncountable ordinal
provides the system of compact neighbourhoods used on the remainder.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.CompactTraceSolution

open Cardinal RecentProgress3Part2

/-- The diamond implication, leaving ZFC existence open. -/
theorem op1060 (hd : OrdinalCombinatorics.Diamond) :
    BuzyakovaZfcPseudocompactNoncompactCountableExtentGDeltaDiagonal := by
  obtain ⟨M, ht, hp, hn, he, hg⟩ := CompactTraces.diamond_example hd
  refine ⟨M.Space, inferInstance, ht, hp, hn, csSup_le' ?_, hg⟩
  rintro _ ⟨D, hc, hd, rfl⟩
  exact (countableExtent_iff.mp he D hc hd).le_aleph0

end TopologyByExample.OpenProblems.Resolved.CompactTraceSolution
