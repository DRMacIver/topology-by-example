/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OctonionProducts.Exceptional
public import TopologyByExample.Spaces.SevenSphere.PowerCharts

/-!
# A simply connected 42-manifold with cyclic third homology

Take the compact octonion automorphism group times four seven-spheres.
Its second homology vanishes and its third homology is infinite cyclic,
so adjoining a circle preserves the third homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology Module

namespace TopologyByExample.CWGTwo.SevenProduct

open CWComplexes

/-- The product of the compact octonion automorphism group and four seven-spheres. -/
abbrev Space := G × SevenSphere.FourthPower

/-- Local coordinates for the product. -/
abbrev Model := LocalModel × SevenSphere.FourthModel

/-- The local product charts. -/
@[instance_reducible]
def atlas : ChartedSpace Model Space :=
  let _ := charts
  let _ := SevenSphere.fourthCharts
  prodChartedSpace LocalModel G SevenSphere.FourthModel SevenSphere.FourthPower

theorem dim : finrank ℝ Model = 42 := by
  rw [finrank_prod, chart_dim, SevenSphere.fourth_dim]

attribute [local instance] simply cw SevenSphere.fourth_cw

theorem connected : SimplyConnectedSpace Space :=
  prod_simplyConnected_iff.mpr ⟨simply, SevenSphere.fourth_simply⟩

theorem cells : CWComplexSpace Space := prod_cwComplex_of_locallyCompact_left

theorem second : Subsingleton (CWGMV.H Space 2) :=
  have := second_zero
  (SevenSphere.fourthLow G (show 2 < 7 by decide)).toEquiv.subsingleton

/-- An integral generator in dimension three comes from the final stabilizer. -/
def thirdEquiv : CWGMV.H Space 3 ≃ₗ[ℤ] ℤ :=
  (SevenSphere.fourthLow G (show 3 < 7 by decide)).trans third

attribute [local instance high] Prod.instModule

/-- Adjoining a circle leaves the third homology infinite cyclic. -/
def circleThirdEquiv : CWGMV.H (Circle × Space) 3 ≃ₗ[ℤ] ℤ := by
  let _ : Unique (CWGMV.H Space 2) := ⟨⟨0⟩, fun _ ↦ second.elim _ _⟩
  exact (singularHomologyCircleProdSuccEquiv ℤ Space 2).trans
    (LinearEquiv.prodUnique.trans thirdEquiv)

end TopologyByExample.CWGTwo.SevenProduct
