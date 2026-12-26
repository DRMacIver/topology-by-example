/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.Theorems.TinyBundle047
import TopologyByExample.Spaces.ColumnGapExamples

/-!
# The positive consistency direction of van Douwen's Question 12.6

When the bounding number equals ℵ₁ a two-sided gap partition of the regions
below a scale, with column limits added, gives a first countable locally
compact separable Tychonoff example. The closed discrete set of column
limits destroys countable compactness while leaving countable extent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.ColumnGapSolution

open ColumnGap EncyclopediaAndHandbook

/-- TBE-OP-1690 under the hypothesis that the bounding number is ℵ₁. -/
public theorem op1690 (hb : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    ZfcFirstCountablePseudocompactNonCountablyCompactOmegaOneCompact := by
  obtain ⟨C, hp⟩ := exists_pseudocompactSpace_iff.mpr hb
  exact ⟨C.Space, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    hp, C.not_countablyCompactSpace, countableExtent_iff.mp C.countableExtent⟩

end TopologyByExample.OpenProblems.Resolved.ColumnGapSolution
