/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SevenSphere.Powers
import TopologyByExample.Theorems.CompactGroup.ThirdHomology

/-!
# No group structures on the square and fourth power of the seven-sphere

These products are compact and simply connected. Both have positive-dimensional
charts and vanishing third integral homology, which obstructs a compatible
topological group structure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Module Topology

namespace TopologyByExample.SevenSphere

open CWComplexes CWGMV

local notation "V" => EuclideanSpace ℝ (Fin 7)

/-- The local model of the square of the seven-sphere. -/
abbrev SquareModel := V × V

/-- The local model of the fourth power of the seven-sphere. -/
abbrev FourthModel := SquareModel × SquareModel

/-- Product charts on the square. -/
@[instance_reducible]
def squareCharts : ChartedSpace SquareModel Square :=
  prodChartedSpace V (EuclSphere 7) V (EuclSphere 7)

/-- Product charts on the fourth power. -/
@[instance_reducible]
def fourthCharts : ChartedSpace FourthModel FourthPower :=
  let _ := squareCharts
  prodChartedSpace SquareModel Square SquareModel Square

theorem square_dim : finrank ℝ SquareModel = 14 := by
  rw [finrank_prod, finrank_euclideanSpace_fin]

theorem fourth_dim : finrank ℝ FourthModel = 28 := by
  rw [finrank_prod, square_dim]

private theorem obstruction {X F : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X]
    [CWComplexSpace X] [SimplyConnectedSpace X] [NormedAddCommGroup F] [NormedSpace ℝ F]
    [FiniteDimensional ℝ F] [ChartedSpace F X] (hd : 0 < finrank ℝ F)
    (h : Subsingleton (H X 3)) : ¬AdmitsTopologicalGroupStructure X := by
  have : FiniteDimensionalSpace X := cw_compact_finiteDimensional
  intro hg
  obtain ⟨f, hf⟩ := CompactGroup.third_contains_int_of_chart hd hg
  exact zero_ne_one (hf (Subsingleton.elim (f 0) (f 1)))

/-- The product of two seven-spheres is not a topological group. -/
theorem square_not_group : ¬AdmitsTopologicalGroupStructure Square := by
  have := square_cw
  have := square_simply
  let _ := squareCharts
  exact obstruction (show 0 < finrank ℝ SquareModel by rw [square_dim]; decide) square_third

/-- The product of four seven-spheres is not a topological group. -/
theorem fourth_not_group : ¬AdmitsTopologicalGroupStructure FourthPower := by
  have := fourth_cw
  have := fourth_simply
  let _ := fourthCharts
  exact obstruction (show 0 < finrank ℝ FourthModel by rw [fourth_dim]; decide) fourth_third

end TopologyByExample.SevenSphere
