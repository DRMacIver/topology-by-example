/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinDiagonal.Example
public import TopologyByExample.Theorems.ChartDiagonal.Compression
public import TopologyByExample.Theorems.RegularDiagonalCriteria

/-!
# The square of the translated Rudin surface

Closing the diagonal neighbourhoods, even just section by section,
destroys the point separation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

/-- On this surface no sequence of open diagonal neighbourhoods
isolates every point by the closures of its sections. -/
theorem not_closed_sections : ¬ ChartDiagonal.ClosedSections Surface := by
  have := ChartDiagonal.connected_models euclidean.withBoundary.variable
  exact fun h ↦ not_submetrizable h.submetrizable

/-- The Gδ diagonal cannot be regular. -/
theorem not_regular_diagonal : ¬ RegularGDeltaDiagonal Surface :=
  fun h ↦ not_closed_sections (ChartDiagonal.closedSections h)

/-- The square of the normal surface fails normality. -/
theorem not_normal_square : ¬ NormalSpace (Surface × Surface) := by
  intro h
  exact not_regular_diagonal (RegularGDeltaDiagonal.of_normal_square gdelta)

end TopologyByExample.RudinDiagonal
