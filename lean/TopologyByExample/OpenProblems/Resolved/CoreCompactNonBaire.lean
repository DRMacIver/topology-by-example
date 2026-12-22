/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.CoreCompactBaire

/-!
# Core-compact spaces that are not Baire

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample.CoreCompactBaire

namespace TopologyByExample.OpenProblems.Solutions.CoreCompactNonBaire

/-- TBE-OP-9210: a locally compact sequentially discrete space is a Baire space. -/
theorem not_curated100Frontier9210 : ¬ FrontierMined.Curated100Frontier9210 :=
  fun ⟨X, _, _, _, h⟩ ↦
    have := coreCompactSpace_of_locallyCompactSpace (X := X)
    h baireSpace_of_sequentiallyDiscreteSpace

/-- TBE-OP-9575: a core-compact sequentially discrete space is a Baire space. -/
theorem not_curated100Frontier9575 : ¬ FrontierMined.Curated100Frontier9575 :=
  fun ⟨_, _, _, _, h⟩ ↦ h baireSpace_of_sequentiallyDiscreteSpace

/-- TBE-OP-10354: a core-compact space with unique sequential limits is a Baire space. -/
theorem not_curated100Frontier10354 : ¬ FrontierMined.Curated100Frontier10354 :=
  fun ⟨_, _, _, _, h⟩ ↦ h baireSpace_of_uniqueSequentialLimitsSpace

/-- TBE-OP-10355: a core-compact space with no injective convergent sequence is a Baire space. -/
theorem not_curated100Frontier10355 : ¬ FrontierMined.Curated100Frontier10355 :=
  fun ⟨_, _, _, h, hs⟩ ↦ h (baireSpace_of_not_hasNontrivialConvergentSequence hs)

/-- TBE-OP-10362: a locally compact space with no injective convergent sequence is a Baire
space. -/
theorem not_curated100Frontier10362 : ¬ FrontierMined.Curated100Frontier10362 :=
  fun ⟨X, _, _, h, hs⟩ ↦
    have := coreCompactSpace_of_locallyCompactSpace (X := X)
    h (baireSpace_of_not_hasNontrivialConvergentSequence hs)

/-- TBE-OP-10685: a locally compact space with unique sequential limits is a Baire space. -/
theorem not_curated100Frontier10685 : ¬ FrontierMined.Curated100Frontier10685 :=
  fun ⟨X, _, _, _, h⟩ ↦
    have := coreCompactSpace_of_locallyCompactSpace (X := X)
    h baireSpace_of_uniqueSequentialLimitsSpace

end TopologyByExample.OpenProblems.Solutions.CoreCompactNonBaire
