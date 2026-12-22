/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import TopologyByExample.Cardinals.LargePowerBranchClassification
import TopologyByExample.Cardinals.LargePowerLayerSpaceRank
import TopologyByExample.Cardinals.LargePowerSingularRecipes
import TopologyByExample.Cardinals.LeafBundle001
import TopologyByExample.Cardinals.LeafBundle002
import TopologyByExample.Cardinals.LeafBundle003
import TopologyByExample.Cardinals.SpectrumRelative
import TopologyByExample.Cardinals.StandardCompact
import TopologyByExample.Cardinals.StandardLimits
import TopologyByExample.Cardinals.StandardLines
import TopologyByExample.Cardinals.StandardLong
import TopologyByExample.Cardinals.StandardOrdered
import TopologyByExample.Cardinals.StandardOrdinals
import TopologyByExample.Cardinals.StandardPlank
import TopologyByExample.Cardinals.ConsolidatedPart13

/-!
# Export the Classic Six candidate and witness lists

After building the two imported modules, run from the Lean package:

    lake env lean --run ../tools/RankExport.lean > ../data/cardinal-ranks.tsv

The site and monograph can read this file without a Lean installation. CI
compares the export directly with the lists in the compiled library.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open TopologyByExample.Cardinals

private def lists : List (String × List Rank8) := [
  ("zfcCandidates", zfcCandidates),
  ("schObstructions", schObstructions),
  ("chCandidates", chCandidates),
  ("gchCandidates", gchCandidates),
  ("zfcWitnessRanks", zfcWitnessRanks),
  ("[BranchCube.apexRank, branchFortRank]", [BranchCube.apexRank, branchFortRank]),
  ("RankedCube.ranks", RankedCube.ranks),
  ("[Coverage.firstCountable]", [Coverage.firstCountable]),
  ("IndependentCube.ranks", IndependentCube.ranks),
  ("[Coverage.high]", [Coverage.high]),
  ("IndependentCube.gaps", IndependentCube.gaps),
  ("bucketBRanksLit", bucketBRanksLit),
  ("[walkRank]", [walkRank]),
  ("[Coverage.smallDegree]", [Coverage.smallDegree]),
  ("peakChRanks", peakChRanks),
  ("peakGapRanks", peakGapRanks),
  ("plateauChRanks", plateauChRanks),
  ("plateauGapRanks", plateauGapRanks),
  ("condWitnessRanks", condWitnessRanks),
  ("gapSums", gapSums),
  ("RankedCube.gaps", RankedCube.gaps),
  ("branchGaps", branchGaps),
  ("successorGaps", successorGaps),
  ("topGaps", topGaps),
  ("largePowerRanks", largePowerRanks),
  ("mixedPowerRanks", mixedPowerRanks),
  ("peakApexRanks", peakApexRanks),
  ("peakConeRanks", peakConeRanks),
  ("Coverage.singularGaps", Coverage.singularGaps),
  ("Coverage.singleSuccObstructions", Coverage.singleSuccObstructions),
  ("Coverage.doubleSuccObstructions", Coverage.doubleSuccObstructions)]

/-- Write a tab-separated name and its eight-digit rank codes in list order. -/
def main : IO Unit := do
  for (name, rows) in lists do
    let codes := rows.map fun r ↦ String.join (r.toList.map toString)
    IO.println (name ++ "\t" ++ String.join codes)
