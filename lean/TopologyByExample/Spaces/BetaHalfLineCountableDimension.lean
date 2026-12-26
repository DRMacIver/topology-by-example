/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.StoneCechCountableDimension

/-!
# Countable dimension of the Stone–Čech remainder of the half-line

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Topology

namespace TopologyByExample.BetaHalfLineRemainder

/-- The two rationality classes of the half-line give a countable-dimensional
compactification, and the remainder is a subspace. -/
theorem countableDimensional : CountableDimensionalSpace Space := by
  have : EuclideanEmbeddable HalfLine := .of_embedding IsEmbedding.subtypeVal .real
  have : CountableDimensionalSpace (StoneCech HalfLine) :=
    EuclideanEmbeddable.stoneCech_countableDimensional
  exact PolishSpaces.countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal

end TopologyByExample.BetaHalfLineRemainder
