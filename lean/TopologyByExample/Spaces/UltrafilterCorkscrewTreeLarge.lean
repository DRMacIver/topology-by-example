/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.WithTopology
public import TopologyByExample.Theorems.UltrafilterCorkscrewTree

/-!
# Ultrafilter corkscrew tree over a discrete space of cardinality `2 ^ (2 ^ 𝔠)`

The ultrafilter corkscrew tree over the discrete space `Set (Set ℝ)` is Urysohn, strongly
connected, and has cardinality strictly exceeding `2 ^ 𝔠`.

Extracted from `TopologyByExample.OpenProblems.Solutions.TbeOp8887` (written by Claude Opus 5.5
under the direction of Deklan Webster) by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal

namespace TopologyByExample.UltrafilterCorkscrewTreeLarge

/-- Discrete base of cardinality `2 ^ (2 ^ 𝔠)`. -/
abbrev Base : Type := WithDiscreteTopology (Set (Set ℝ))

/-- The ultrafilter corkscrew tree over `Base`. -/
abbrev Space : Type := UltrafilterCorkscrewTree Base

/-- The space is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace Space :=
  UltrafilterCorkscrewTree.stronglyConnectedSpace

/-- The space is Urysohn (`T₂.₅`). -/
theorem t25Space : T25Space Space :=
  UltrafilterCorkscrewTree.t25Space

/-- The space has cardinality strictly greater than `2 ^ 𝔠`. -/
theorem not_cardinalityAtMostTwoToContinuum : ¬ #Space ≤ 2 ^ 𝔠 := by
  intro hle
  have hB : #Base ≤ #Space := mk_le_of_injective UltrafilterCorkscrewTree.base_injective
  rw [mk_congr (WithTopology.equiv (Set (Set ℝ)) ⊥), mk_set, mk_set, mk_real] at hB
  exact (cantor (2 ^ 𝔠)).not_ge (hB.trans hle)

end TopologyByExample.UltrafilterCorkscrewTreeLarge
