/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CirclePowerCylinder
public import TopologyByExample.Spaces.Sphere
import TopologyByExample.Theorems.LocalActionsCharts
import TopologyByExample.Theorems.PuncturedPlane

/-!
# Products of the sphere with large powers

For a finite-dimensional chart one can use finitely many extra circle factors
to embed the chart openly. This gives strong local homogeneity of a product
with a circle power. The countable dense set obstruction for continuum powers
still applies with the sphere as an additional factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SpherePowerProducts

/-- The ordinary two-dimensional sphere. -/
noncomputable abbrev S := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1

variable {ι : Type*}

private theorem add_coordinates (n : ℕ) :
    StronglyLocallyHomogeneousSpace ((ι → Circle) × (Fin n → ℝ)) := by
  obtain ⟨e⟩ := Circle.nonempty_onePoint_real_homeomorph
  let f := _root_.Homeomorph.sumPiEquivProdPi ι (Fin n) (fun _ ↦ Circle)
  have : StronglyLocallyHomogeneousSpace ((ι → Circle) × (Fin n → Circle)) :=
    (Homeomorph.stronglyLocallyHomogeneousSpace_iff f).mp LargeCirclePower.slh
  have hi : IsOpenEmbedding (fun t : ℝ ↦ e t) :=
    e.isOpenEmbedding.comp OnePoint.isOpenEmbedding_coe
  have h := (IsOpenEmbedding.id (X := ι → Circle)).prodMap
    (IsOpenEmbedding.piMap fun _ : Fin n ↦ hi)
  exact (Homeomorph.stronglyLocallyHomogeneousSpace_iff h.isEmbedding.toHomeomorph).mpr
    (HomeoGroups.slh_open h.isOpen_range)

/-- A circle power times the sphere is strongly locally homogeneous. -/
theorem slh : StronglyLocallyHomogeneousSpace ((ι → Circle) × S) :=
  HomeoGroups.slh_prod_of_charts add_coordinates LocalModels.sphere.variable

/-- A circle power times a line and the sphere remains strongly locally homogeneous. -/
theorem cylinder : StronglyLocallyHomogeneousSpace (CirclePowerCylinder.Space ι × S) := by
  obtain ⟨e⟩ := Circle.nonempty_onePoint_real_homeomorph
  let f : (ι ⊕ Unit → Circle) ≃ₜ (ι → Circle) × Circle :=
    (_root_.Homeomorph.sumPiEquivProdPi ι Unit (fun _ ↦ Circle)).trans
      ((_root_.Homeomorph.refl _).prodCongr (_root_.Homeomorph.funUnique Unit Circle))
  have : StronglyLocallyHomogeneousSpace (((ι → Circle) × Circle) × S) :=
    (Homeomorph.stronglyLocallyHomogeneousSpace_iff
      (f.prodCongr (_root_.Homeomorph.refl S))).mp slh
  have he : IsOpenEmbedding (Prod.map (id : (ι → Circle) → _) (fun t : ℝ ↦ e t)) :=
    IsOpenEmbedding.id.prodMap (e.isOpenEmbedding.comp OnePoint.isOpenEmbedding_coe)
  have h := he.prodMap (IsOpenEmbedding.id (X := S))
  exact (Homeomorph.stronglyLocallyHomogeneousSpace_iff h.isEmbedding.toHomeomorph).mpr
    (HomeoGroups.slh_open h.isOpen_range)

/-- The continuum power of the circle times the sphere is not CDH. -/
theorem circle_not_cdh : ¬CountableDenseHomogeneousSpace ((unitInterval → Circle) × S) := by
  have := Circle.nontrivial
  have := Sphere.nonempty
  exact CirclePowerCylinder.product_not_cdh

/-- The continuum power of the real line times the sphere is not CDH. -/
theorem real_not_cdh : ¬CountableDenseHomogeneousSpace ((unitInterval → ℝ) × S) := by
  have := Sphere.nonempty
  exact CirclePowerCylinder.product_not_cdh

/-- The cylinder over the continuum power of the circle times the sphere is not CDH. -/
theorem cylinder_not_cdh :
    ¬CountableDenseHomogeneousSpace (CirclePowerCylinder.Space unitInterval × S) := by
  have := Circle.nontrivial
  have := Sphere.nonempty
  rw [Homeomorph.countableDenseHomogeneousSpace_iff
    (_root_.Homeomorph.prodAssoc (unitInterval → Circle) ℝ S)]
  exact CirclePowerCylinder.product_not_cdh

end TopologyByExample.SpherePowerProducts
