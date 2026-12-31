/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneCoverTests
public import TopologyByExample.Theorems.AlphaTypeOneSequential
import all TopologyByExample.Theorems.AlphaOnePointFrechet
import TopologyByExample.Theorems.DowkerTransfers
import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal

/-!
# Additional selection tests for one-point compactification

For a complete uniformity the selection at infinity needs no
countable paracompactness. Sequentiality of the compactification of
an R₁ space is another way to verify the closed subspace hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.Alpha

variable {X : Type*} [t : TopologicalSpace X]

/-- Closed subspaces inherit Dieudonné completeness. -/
theorem transfers_dieudonne [DieudonneCompleteSpace X] : CoverTransfers X := by
  apply cover_transfers
  intro F hf hc
  have := DieudonneCompleteSpace.of_closedEmbedding hf.isClosedEmbedding_subtypeVal
  have := isCountablyCompact_iff_countablyCompactSpace.mp hc
  exact isCompact_iff_compactSpace.mpr SatV2.compactSpace_of_countablyCompact_dieudonneComplete

/-- The complete uniformity itself gives radiality at infinity. -/
theorem radial_dieudonne [DieudonneCompleteSpace X] : RadialSpace X → RadialSpace (OnePoint X) := by
  obtain ⟨u, rfl, hu⟩ := DieudonneCompleteSpace.out (X := X)
  exact radial_onePoint_of_escape fun _ h ↦ frechet_at_infty h

/-- The complete uniformity gives Fréchet selection at infinity for use
with the fourth α-property. -/
theorem fan_dieudonne [DieudonneCompleteSpace X] (r : CoverGames.Size) :
    Space .four (OnePoint X) → FanTightness r X → FanTightness r (OnePoint X) := by
  obtain ⟨u, rfl, hu⟩ := DieudonneCompleteSpace.out (X := X)
  exact fan_onePoint_of_escape fun _ h ↦ frechet_at_infty h

/-- Sequentiality gives the closed subspace test over an R₁ ground space. -/
theorem transfers_sequential [R1Space X] [SequentialSpace (OnePoint X)] : CoverTransfers X :=
  cover_transfers compact_closed_of_sequential

end TopologyByExample.Alpha
