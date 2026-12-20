/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.Theorems.GerlitsNagyDelta

/-!
# Reduction of the Gerlits–Nagy question to separable metrizable spaces

Both statements use the liminf property. Its preservation under images and
the countable reduction for ω-covers let us apply the metrizable case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions

open RecentProgress3Part2 SelectionPrinciples

/-- Problems 1409 and 1408 have equivalent answers. -/
public theorem op1409_iff_op1408 :
    GerlitsNagySigmaPropertyImpliesGammaSpace ↔
      GerlitsNagyMetricSigmaPropertyImpliesGammaSpace := by
  constructor
  · intro h X _ _ _
    exact h X inferInstance
  · intro h X _ _ hX
    have hδ : GerlitsNagyDelta X := hX
    apply selectionS1_of_omegaGamma
    apply omegaGamma_of_projective hδ.omegaLindelof
    intro Y _ _ _ f hf hs
    exact omegaGamma_of_selectionS1 (h Y inferInstance inferInstance (hδ.image hf hs))

end TopologyByExample.OpenProblems.Solutions
