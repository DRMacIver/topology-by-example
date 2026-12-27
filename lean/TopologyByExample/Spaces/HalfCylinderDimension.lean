/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfCylinderBasic
public import TopologyByExample.Theorems.StoneCechCountableDimension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Countable dimension of half-cylinder remainders

An embedding of the cross section into a finite power of the line gives
one for the entire half-cylinder. The Stone–Čech compactification then
has countable dimension, which passes to its remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.HalfCylinder

/-- The remainder has countable dimension for each Euclidean cross section. -/
theorem countableDimensional (K : Type) [TopologicalSpace K] [h : EuclideanEmbeddable K] :
    CountableDimensionalSpace (Space K) := by
  have : EuclideanEmbeddable (Base K) :=
    .prod (.of_embedding IsEmbedding.subtypeVal .real) h
  have : CountableDimensionalSpace (StoneCech (Base K)) :=
    EuclideanEmbeddable.stoneCech_countableDimensional
  exact PolishSpaces.countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal

/-- In particular one may use a cube of any finite dimension. -/
theorem countableDimensional_cube (n : ℕ) :
    CountableDimensionalSpace (Space (Fin n → unitInterval)) := by
  have : EuclideanEmbeddable (Fin n → unitInterval) :=
    ⟨Fin n, inferInstance, _, IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal⟩
  exact countableDimensional _

end TopologyByExample.HalfCylinder
