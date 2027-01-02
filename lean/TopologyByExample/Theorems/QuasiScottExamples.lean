/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiScott
public import TopologyByExample.Theorems.ScottPairs
public import TopologyByExample.Spaces.DomainTheorySpaces

/-!
# Convergent play on two non-first-countable Scott spaces

Both have the topology of an algebraic domain. Their compact elements
provide generators of principal open neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Filter Set TopologicalSpace

namespace TopologyByExample

/-- The continuum power of Sierpiński admits convergent play. -/
theorem SierpinskiPower.convergentlyStronglyChoquet :
    ConvergentlyStronglyChoquetSpace SierpinskiPower.Space := by
  have := SierpinskiPower.bSpace
  have := SierpinskiPower.dSpace
  have := cSpace_of_bSpace (X := SierpinskiPower.Space)
  exact .of_dSpace

/-- The Scott topology of the countable ordinals with a top element admits
convergent play, even though its top has uncountable character. -/
theorem OmegaOneSuccScottSpace.convergentlyStronglyChoquet :
    ConvergentlyStronglyChoquetSpace OmegaOneSuccScottSpace := by
  have := cSpace_of_bSpace (X := OmegaOneSuccScottSpace)
  exact .of_dSpace

end TopologyByExample
