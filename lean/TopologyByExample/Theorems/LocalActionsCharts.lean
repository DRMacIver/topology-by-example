/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.OrderExtra
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.GoodManifoldPairs
import TopologyByExample.Theorems.LeafBundle031
import TopologyByExample.Theorems.PuncturedPlane
import TopologyByExample.Theorems.SparseTwin021

/-!
# Local motions on products with locally Euclidean spaces

If adjoining any finite number of real coordinates gives a strongly locally
homogeneous space, then taking a product with a regular locally Euclidean
space does so too, assuming regularity of the first factor. This applies
in particular to every real topological vector space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.HomeoGroups

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A chart in one factor reduces local motions on a product to motions
after adjoining real coordinates to the other factor. -/
theorem slh_prod_of_charts [RegularSpace X] [RegularSpace Y]
    (hx : ∀ n, StronglyLocallyHomogeneousSpace (X × (Fin n → ℝ)))
    (hy : LocalModels.Variable false Y) : StronglyLocallyHomogeneousSpace (X × Y) := by
  apply StronglyLocallyHomogeneousSpace.of_open_cover
  rintro ⟨x, y⟩
  obtain ⟨n, hn⟩ := hy.out y
  obtain ⟨e, he⟩ := (LocalModels.self x).prod
    (show LocalModels.At y (Fin n → ℝ) from hn)
  have := hx n
  exact ⟨e.source, e.open_source, he,
    (Homeomorph.stronglyLocallyHomogeneousSpace_iff e.toHomeomorphSourceTarget).mpr
      (slh_open e.open_target)⟩

/-- Products with a real topological vector space on the left. -/
theorem vector_prod_slh (hx : RealVectorTopologySpace X) (hy : RegularSpace Y)
    (h : LocalModels.Variable false Y) : StronglyLocallyHomogeneousSpace (X × Y) := by
  have : AdmitsTopologicalGroupStructure X := group_of_vector
  have : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
  refine slh_prod_of_charts (fun n ↦ ?_) h
  have : RealVectorTopologySpace (Fin n → ℝ) := vectorTopology
  have : RealVectorTopologySpace (X × (Fin n → ℝ)) := vector_prod
  exact RealVectorTopologySpace.slh

/-- Products with a real topological vector space on the right. -/
theorem prod_vector_slh (hx : RegularSpace X) (h : LocalModels.Variable false X)
    (hy : RealVectorTopologySpace Y) : StronglyLocallyHomogeneousSpace (X × Y) :=
  (Homeomorph.stronglyLocallyHomogeneousSpace_iff (_root_.Homeomorph.prodComm X Y)).mpr
    (vector_prod_slh hy hx h)

end TopologyByExample.HomeoGroups
