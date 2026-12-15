/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerPeakApex
public import TopologyByExample.Cardinals.LargePowerPeakCone
public import TopologyByExample.Cardinals.LargePowerSingularRecipes
public import TopologyByExample.Cardinals.PlateauCoverage
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Counting the profiles that pass the countable power test

The kernel verifies disjointness from the earlier 2759 constructions and
checks the arithmetic test on the entire list.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal
open scoped Ordinal

namespace TopologyByExample.Cardinals.Coverage

/-- Further witnesses excluded by GCH. -/
def further : List Rank8 := peakApexRanks ++ peakConeRanks ++ singularGaps

/-- All witnesses under the joint hypothesis. -/
def spectrum : List Rank8 := plateauList ++ (smallDegree :: further)

theorem spectrum_length : spectrum.length = 2822 := by
  rw [spectrum, List.length_append, plateauList_length, List.length_cons, further,
    List.length_append, List.length_append, peakApexRanks_length, peakConeRanks_length,
    singularGaps_length]

set_option maxHeartbeats 3200000 in
-- Compare the 2759 earlier keys against the 63 new keys in the kernel.
private theorem disjoint_check :
    (plateauList.all fun r ↦ !((smallDegree :: further).map Rank8.key).contains r.key) = true := by
  decide +kernel

theorem spectrum_nodup : spectrum.Nodup := by
  have ht : ((smallDegree :: further).map Rank8.key).Nodup := by decide +kernel
  refine List.nodup_append.mpr ⟨plateauList_nodup, List.Nodup.of_map _ ht, ?_⟩
  rintro x hx _ hy rfl
  have hn := List.all_eq_true.mp disjoint_check x hx
  have hmem : ((smallDegree :: further).map Rank8.key).contains x.key = true :=
    List.contains_iff_mem.mpr (List.mem_map_of_mem (f := Rank8.key) hy)
  rw [hmem] at hn
  contradiction

set_option maxHeartbeats 1600000 in
-- Evaluate the countable power test on all 2822 keys.
theorem spectrum_test : (spectrum.all fun r ↦ !r.violatesSch) = true := by decide +kernel

assert_standard_axioms spectrum_nodup
assert_standard_axioms spectrum_test

end TopologyByExample.Cardinals.Coverage
