/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedCoverRefinements
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.NetworkPairs

/-!
# Subparacompactness from a KC square

A σ-compact space with KC square is a countable closed union of compact
Hausdorff spaces. The separation hypothesis is needed only on compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

/-- A σ-compact space with KC square is subparacompact. -/
theorem subparacompact_of_kcSquare_of_sigmaCompact {X : Type*} [TopologicalSpace X]
    [h : KCSquare X] [SigmaCompactSpace X] : SubparacompactSpace X := by
  have hK (n : ℕ) := kcSquare_iff.mp h _ (isCompact_compactCovering X n)
  refine SubparacompactSpace.of_closed_cover (compactCovering X) (fun n ↦ (hK n).1)
    (iUnion_compactCovering X) fun n ↦ ?_
  have : CompactSpace (compactCovering X n) :=
    isCompact_iff_compactSpace.mp (isCompact_compactCovering X n)
  have : T2Space (compactCovering X n) := (hK n).2
  exact NetworkPairs.subpara_normal

end TopologyByExample
