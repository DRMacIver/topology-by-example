/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.Compactness

/-!
# Covering and compactness obstructions for three candidate spaces

The vertex space in the two edge constructions over Bing’s Example H is a closed
subspace. Its failure of first countability rules out both local compactness and
countable compactness. Uncountably many disjoint open sets rule out perfect normality
for the compact lexicographic Hilbert cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CandidateSpaceBounds

/-- Bing's Example H fails weak local compactness. -/
theorem bing_not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace BingExampleH.Space :=
  fun _ => BingExampleH.not_firstCountableTopology
    firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace

/-- Bing's Example H fails countable compactness. -/
theorem bing_not_countablyCompact : ¬ CountablyCompactSpace BingExampleH.Space :=
  fun _ => BingExampleH.not_firstCountableTopology
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

/-- The complete arc space over Bing's Example H fails weak local compactness. -/
theorem arc_not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace BingHArcSpace :=
  fun _ => bing_not_weaklyLocallyCompact
    CompleteArcSpace.isClosedEmbedding_vertex.weaklyLocallyCompactSpace

/-- The complete Bernstein space over Bing's Example H fails weak local compactness. -/
theorem bernstein_not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace BingHBernsteinSpace :=
  fun _ => bing_not_weaklyLocallyCompact
    CompleteBernsteinSpace.isClosedEmbedding_vertex.weaklyLocallyCompactSpace

/-- The complete arc space over Bing's Example H fails countable compactness. -/
theorem arc_not_countablyCompact : ¬ CountablyCompactSpace BingHArcSpace :=
  fun _ => bing_not_countablyCompact
    CompleteArcSpace.isClosedEmbedding_vertex.countablyCompactSpace

/-- The complete Bernstein space over Bing's Example H fails countable compactness. -/
theorem bernstein_not_countablyCompact : ¬ CountablyCompactSpace BingHBernsteinSpace :=
  fun _ => bing_not_countablyCompact
    CompleteBernsteinSpace.isClosedEmbedding_vertex.countablyCompactSpace

/-- The lexicographic Hilbert cube fails perfect normality. -/
theorem lexCube_not_perfectlyNormal : ¬ PerfectlyNormalSpace LexicographicHilbertCube := by
  intro _
  have := hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
    (X := LexicographicHilbertCube)
  exact LexicographicHilbertCube.not_countableChainCondition
    countableChainCondition_of_hereditarilyLindelofSpace

end TopologyByExample.OpenProblems.Solutions.CandidateSpaceBounds
