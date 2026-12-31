/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneWeakCases
public import TopologyByExample.Theorems.CompactRefinementSequences
import all TopologyByExample.Theorems.CompactRefinementSequences
import TopologyByExample.Theorems.CompactSplitting
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.FilteredCompactSequences
import TopologyByExample.Theorems.OpenProblemTheorems

/-!
# Sequential compactness tests for selections at infinity

Use scatteredness, refinements or a bound on the cardinality to make all
ordinary compact sets sequentially compact. With unique sequential limits
on the compactification, each such set meets every row at infinity finitely.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OnePointTests

variable {X : Type*} [TopologicalSpace X] [UniqueSequentialLimitsSpace (OnePoint X)]

/-- Compact scattered subspaces are sequentially compact. -/
theorem avoids_scattered [ScatteredSpace X] : AvoidsCompacts X := by
  refine avoids_of_seqCompact fun K hk ↦ isSeqCompact_iff_seqCompactSpace.mpr ?_
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : ScatteredSpace K := ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
  exact OpenProblemTheorems.seqCompactSpace_of_compact_scattered

/-- Use the compact refinement test in a Δ-space or a σ-discrete space. -/
theorem avoids_refinements (h : DeltaSetSpace X ∨ SigmaDiscreteSpace X) : AvoidsCompacts X :=
  avoids_of_seqCompact fun K hk ↦
    isSeqCompact_iff_seqCompactSpace.mpr (CompactRefinements.compact_subsets h K hk)

/-- The splitting argument applies to each compact subset smaller than the continuum. -/
theorem avoids_small (h : Cardinal.mk X < Cardinal.continuum) : AvoidsCompacts X := by
  refine avoids_of_seqCompact fun K hk ↦ isSeqCompact_iff_seqCompactSpace.mpr ?_
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  exact CompactSplitting.sequential ((Cardinal.mk_set_le K).trans_lt h)

/-- At size ℵ₁ every compact subspace is sequentially compact. -/
theorem avoids_alephOne (h : Cardinal.mk X = Cardinal.aleph 1) : AvoidsCompacts X :=
  avoids_of_seqCompact (seqCompact_of_alephOne h)

end TopologyByExample.OnePointTests
