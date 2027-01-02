/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.IntervalFan
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.Transversal.Sums
import Mathlib.Analysis.Real.Cardinality
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.CWCircleBase
import TopologyByExample.Theorems.BinaryHomology
import TopologyByExample.Theorems.HomotopyMore
import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.Transversal.Grid.Power

/-!
# A compact example and a Dowker example of Euler characteristic zero

Multiplying a circle by the continuum cube preserves its homotopy type
and embeds a space failing both transversal dichotomies. The other summand
of the Dowker example has Euler characteristic zero as well, since the
contributions of the marked Balogh fan and the figure-eight cancel.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.Alpha.Transversal.CubeExamples

open CardinalCharacteristics

/-- The product of the circle and the continuum cube. -/
abbrev CircleProduct := Circle × ContinuumCube

/-- A Dowker space obtained by adjoining the product as a disjoint summand. -/
abbrev DowkerSum := (IntervalFan MarkedBalogh.Space ⊕ FigureEight) ⊕ CircleProduct

/-- A compact Hausdorff space of Euler characteristic zero failing both dichotomies. -/
theorem circle :
    (CompactSpace CircleProduct ∧ T2Space CircleProduct) ∧
    EulerCharacteristicZeroSpace CircleProduct ∧ ¬FullTransversalDichotomy CircleProduct ∧
    ¬PartialTransversalDichotomy CircleProduct := by
  have : ContractibleSpace ContinuumCube := HomotopyMore.cube
  have h : ¬FullTransversalDichotomy ContinuumCube ∧ ¬PartialTransversalDichotomy ContinuumCube :=
    Grid.failure_power (by rw [mk_unitInterval]; exact boundingNumber_le_continuum)
  have t := transversalDichotomies_of_prod_right (X := Circle) (Y := ContinuumCube)
  exact ⟨⟨inferInstance, inferInstance⟩,
    CWComplexes.prod_eulerCharacteristicZero_iff_of_contractible_right.mpr
      CWManifolds.circle_eulerCharacteristicZero, mt t.1 h.1, mt t.2 h.2⟩

/-- A Dowker space of Euler characteristic zero failing both dichotomies. -/
theorem dowker :
    DowkerSpace DowkerSum ∧ EulerCharacteristicZeroSpace DowkerSum ∧
    ¬FullTransversalDichotomy DowkerSum ∧ ¬PartialTransversalDichotomy DowkerSum := by
  obtain ⟨_, he, hf, hp⟩ := circle
  refine ⟨?_, CWComplexes.sum_eulerZero IntervalFan.marked_sum he,
    fun h ↦ hf (full_sum_iff.mp h).2, fun h ↦ hp (partial_sum_iff.mp h).2⟩
  have : CompactSpace FigureEight := Bouquet.compactSpace
  have : NormalSpace (IntervalFan MarkedBalogh.Space) := IntervalFan.normal
  have : T1Space (IntervalFan MarkedBalogh.Space) := IntervalFan.t1
  refine ⟨⟨inferInstance, inferInstance⟩, fun h ↦ ?_⟩
  have := (countablyParacompactSpace_sum_iff.mp (countablyParacompactSpace_sum_iff.mp h).1).1
  exact MarkedBalogh.not_countablyMetacompact IntervalFan.base_countablyMetacompact

end TopologyByExample.Alpha.Transversal.CubeExamples
