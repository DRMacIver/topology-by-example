/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinDiagonal.Shrinkage
public import TopologyByExample.Spaces.RudinManifoldValues

/-!
# Shrinking in Rudin's original manifold is equivalent to CH

The obstruction uses only the midpoint support and the trace condition.
The converse uses countable paracompactness of the original atlas.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

namespace Original

open RudinManifold
open scoped Cardinal

/-- The original surface has the cardinality of the continuum. -/
theorem cardinality : Cardinal.mk Space = 𝔠 := RudinDiagonal.cardinality

/-- Under CH the original surface is shrinking. -/
theorem shrinking_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) : ShrinkingSpace Space := by
  have := first_countable (fun i ↦ run (sheet i)) embedding_run run_cover
  have : CountablyTightSpace Space := CompactHausdorff.sequential_countablyTight
  have := RudinManifold.countablyParacompactSpace
  exact ChartShrinking.continuum h RudinManifold.normal_hausdorff extent cardinality.le

/-- If CH fails the original surface is not shrinking. -/
theorem not_shrinking (h : ¬ (𝔠 : Cardinal.{0}) = ℵ₁) : ¬ ShrinkingSpace Space :=
  mt ch_of_shrinking h

/-- Exact characterisation of shrinking on the piecewise linear atlas. -/
theorem shrinking_iff : ShrinkingSpace Space ↔ (𝔠 : Cardinal.{0}) = ℵ₁ :=
  ⟨ch_of_shrinking, shrinking_of_ch⟩

end Original

end TopologyByExample.RudinDiagonal
