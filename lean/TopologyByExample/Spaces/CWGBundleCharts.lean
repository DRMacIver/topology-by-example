/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGMVCharts
public import Mathlib.Geometry.Manifold.Instances.Sphere

/-!
# Euclidean charts for a group acting on a sphere

Use one bundle chart near the identity, with a stereographic chart in the
sphere direction. Translation carries this chart to every group element.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Module

namespace TopologyByExample.CWGBundle.Data

variable {G E F : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [MulAction G (S E)] [ContinuousSMul G (S E)]
  [TopologicalSpace F] [Nonempty F]

/-- Translate a chart from the identity to all points. -/
@[instance_reducible]
def chartsFromOne (c : OpenPartialHomeomorph G F) (hc : 1 ∈ c.source) : ChartedSpace F G where
  atlas := univ
  chartAt g := (Homeomorph.mulLeft g⁻¹).toOpenPartialHomeomorph.trans c
  mem_chart_source g := ⟨mem_univ _, show g⁻¹ * g ∈ c.source by rwa [inv_mul_cancel]⟩
  chart_mem_atlas _ := mem_univ _

variable (d : Data G E) [ChartedSpace F d.H]

/-- A sphere bundle over an n-sphere with charted stabilizer has charts in the
product of Euclidean n-space and the model space of the stabilizer. -/
@[instance_reducible]
def charts {n : ℕ} (h : finrank ℝ E = n + 1) :
    ChartedSpace (EuclideanSpace ℝ (Fin n) × F) G := by
  have : Fact (finrank ℝ E = n + 1) := ⟨h⟩
  let W : TopologicalSpace.Opens (S E) := ⟨d.U, isOpen_compl_singleton⟩
  let y : CWGMV.A d := ⟨1, show (1 : G) • d.pole ≠ -d.pole by
    rw [one_smul]
    exact ne_neg_of_mem_unit_sphere ℝ d.pole⟩
  let t := d.triv d.U d.north d.continuous_north d.north_spec
  let x : W × d.H := t y
  let c := (chartAt (EuclideanSpace ℝ (Fin n)) x.1.val).subtypeRestr
    (s := W) (show Nonempty W from ⟨x.1⟩)
  let a := t.toOpenPartialHomeomorph.trans (c.prod (chartAt F x.2))
  refine chartsFromOne (a.lift_openEmbedding (CWGMV.openA d).isOpenEmbedding_subtypeVal)
    ⟨y, ⟨mem_univ _, ?_, mem_chart_source F x.2⟩, rfl⟩
  rw [show c.source = Subtype.val ⁻¹' (chartAt (EuclideanSpace ℝ (Fin n)) x.1.val).source
      from OpenPartialHomeomorph.subtypeRestr_source _ _]
  exact mem_chart_source (EuclideanSpace ℝ (Fin n)) x.1.val

end TopologyByExample.CWGBundle.Data
