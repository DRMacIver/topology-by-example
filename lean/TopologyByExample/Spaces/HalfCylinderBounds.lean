/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfCylinderLower
public import TopologyByExample.Theorems.TinyBundle045
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.StoneCechDimension

/-!
# Finite covering dimension of half-cylinder remainders

If the compact cross section embeds in Euclidean space, the whole cylinder
does too. Its finite covering dimension bounds that of the compactification
and hence that of the closed remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.HalfCylinder

/-- Compact Euclidean cross sections give finite-dimensional remainders. -/
theorem finiteDimensional (K : Type) [TopologicalSpace K] [CompactSpace K]
    [h : EuclideanEmbeddable K] : FiniteDimensionalSpace (Space K) := by
  have : EuclideanEmbeddable (Base K) :=
    .prod (.of_embedding IsEmbedding.subtypeVal .real) h
  have : MetrizableSpace (Base K) := EuclideanEmbeddable.metrizable
  obtain ⟨d, hd⟩ := (EuclideanEmbeddable.finite_dimensional (X := Base K)).out
  exact ⟨d, PolishSpaces.coveringDimLe_of_isClosedEmbedding
    (isClosed_remainder K).isClosedEmbedding_subtypeVal (coveringDimLe_stoneCech hd)⟩

/-- In particular each remainder over a finite cube has finite covering dimension. -/
theorem finiteDimensional_cube (n : ℕ) :
    FiniteDimensionalSpace (Space (Fin n → unitInterval)) := by
  have : EuclideanEmbeddable (Fin n → unitInterval) :=
    ⟨Fin n, inferInstance, _, IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal⟩
  exact finiteDimensional _

end TopologyByExample.HalfCylinder
