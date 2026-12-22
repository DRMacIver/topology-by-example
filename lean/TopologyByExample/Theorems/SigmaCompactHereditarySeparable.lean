/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPerfectlyNormalSeparable
public import TopologyByExample.Theorems.LeafBundle031
public import TopologyByExample.Theorems.ConvergentFreeSequence
public import TopologyByExample.Theorems.HereditarySeparability

/-!
# Hereditary separability of perfectly normal σ-compact spaces under Martin's axiom

Perfect normality passes to the compact pieces of a countable cover. Under Martin's axiom
at ℵ₁ these pieces are hereditarily separable. In any subspace take the union of countable
dense sets in its intersections with the pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace

namespace TopologyByExample

/-- Under Martin's axiom at ℵ₁ every perfectly normal σ-compact space is hereditarily
separable, without additional separation assumptions. -/
theorem hereditarilySeparableSpace_of_sigmaCompact_perfectlyNormal_of_maAlephOne
    {X : Type*} [TopologicalSpace X] [SigmaCompactSpace X] [PerfectlyNormalSpace X]
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph.{0} 1)) :
    HereditarilySeparableSpace X := by
  refine hereditarilySeparableSpace_of_iUnion (iUnion_compactCovering X) fun n ↦ ?_
  have : CompactSpace (compactCovering X n) :=
    isCompact_iff_compactSpace.mp (isCompact_compactCovering X n)
  exact hereditarilySeparableSpace_of_compact_perfectlyNormal_of_maAlephOne hMA

end TopologyByExample
