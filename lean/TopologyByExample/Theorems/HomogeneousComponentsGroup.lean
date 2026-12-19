/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.HalfLineCharts
import TopologyByExample.Theorems.PeanoRecognitionDispersion
import TopologyByExample.Theorems.PolishSpacesCompactDim
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Topological groups from homogeneous spaces with open components

In a locally connected homogeneous space each component is an open copy of any
chosen one. The component quotient is discrete, so these identifications assemble
into a product decomposition. In a separable space the quotient is countable and
admits a group structure whenever nonempty.

For a second-countable Hausdorff one-manifold, the chosen component is a line
or a circle. This also handles homogeneous locally connected Polish spaces with
a countable dispersion set and no isolated points. An isolated point forces the
whole space to be discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X] [HomogeneousSpace X]

/-- A homogeneous space with open components is a product of its discrete component
quotient with any one of its components. -/
public theorem homogeneous_homeomorph_components_prod [DiscreteTopology (ConnectedComponents X)]
    (x : X) : Nonempty (X ≃ₜ ConnectedComponents X × connectedComponent x) := by
  have hex (i : ConnectedComponents X) : ∃ e : X ≃ₜ X, ConnectedComponents.mk (e x) = i := by
    obtain ⟨y, rfl⟩ := ConnectedComponents.surjective_coe i
    obtain ⟨e, he⟩ := HomogeneousSpace.out x y
    exact ⟨e, congrArg ConnectedComponents.mk he⟩
  choose e he using hex
  let f : ConnectedComponents X × connectedComponent x → X := fun z ↦ e z.1 z.2
  have hf (i) (y : connectedComponent x) : ConnectedComponents.mk (f (i, y)) = i :=
    (ConnectedComponents.coe_eq_coe'.mpr
      ((e i).continuous.mapsTo_connectedComponent x y.property)).trans (he i)
  have hbij : Function.Bijective f := by
    constructor
    · rintro ⟨i, y⟩ ⟨j, z⟩ h
      have hij := (hf i y).symm.trans ((congrArg ConnectedComponents.mk h).trans (hf j z))
      subst j
      exact Prod.ext rfl (Subtype.ext ((e i).injective h))
    · intro y
      let i := ConnectedComponents.mk y
      have hy : y ∈ connectedComponent (e i x) :=
        ConnectedComponents.coe_eq_coe'.mp (he i).symm
      have hx : (e i).symm y ∈ connectedComponent x := by
        simpa using (e i).symm.continuous.mapsTo_connectedComponent (e i x) hy
      exact ⟨(i, ⟨_, hx⟩), (e i).apply_symm_apply y⟩
  have hcont : Continuous f := continuous_prod_of_discrete_left.mpr fun i ↦
    (e i).continuous.comp continuous_subtypeVal
  have ho : IsOpen (connectedComponent x) :=
    ConnectedComponents.discreteTopology_iff.mp inferInstance x
  have hopen : IsOpenMap f := isOpenMap_prod_of_discrete_left.mpr fun i ↦
    (e i).isOpenMap.comp ho.isOpenMap_subtypeVal
  exact ⟨((Equiv.ofBijective f hbij).toHomeomorphOfContinuousOpen hcont hopen).symm⟩

/-- In a separable locally connected homogeneous space, a topological group structure
on one component gives one on the whole space. -/
public theorem homogeneous_admitsTopologicalGroupStructure_of_component
    [SeparableSpace X] [LocallyConnectedSpace X] (x : X)
    (hg : AdmitsTopologicalGroupStructure (connectedComponent x)) :
    AdmitsTopologicalGroupStructure X := by
  have : Nonempty X := ⟨x⟩
  have : SeparableSpace (ConnectedComponents X) :=
    ConnectedComponents.isQuotientMap_coe.separableSpace
  have : Countable (ConnectedComponents X) := separableSpace_iff_countable.mp inferInstance
  have : AdmitsTopologicalGroupStructure (ConnectedComponents X) :=
    discrete_countable_nonempty_admitsTopologicalGroupStructure
  obtain ⟨e⟩ := homogeneous_homeomorph_components_prod x
  exact (Homeomorph.admitsTopologicalGroupStructure_iff e).mpr prod_admitsTopologicalGroupStructure

/-- Every nonempty homogeneous second-countable Hausdorff one-manifold admits
a topological group structure. -/
public theorem homogeneous_oneManifold_admitsTopologicalGroupStructure
    [SecondCountableTopology X] [T2Space X] (hch : LocalModels.Charts X ℝ) (hne : ¬IsEmpty X) :
    AdmitsTopologicalGroupStructure X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  have : LocallyPathConnectedSpace X := hch.locally_path_connected
  have : ConnectedSpace (connectedComponent x) :=
    isConnected_iff_connectedSpace.mp isConnected_connectedComponent
  have hc : LocalModels.Charts (connectedComponent x) ℝ :=
    ⟨fun y ↦ LocalModels.At.pull isOpen_connectedComponent.isOpenEmbedding_subtypeVal
      (hch.out y.val)⟩
  apply homogeneous_admitsTopologicalGroupStructure_of_component x
  rcases Characterisations.connected_oneManifold hc (not_isEmpty_of_nonempty _) with h | h
  · obtain ⟨e⟩ := h
    exact (Homeomorph.admitsTopologicalGroupStructure_iff e).mpr
      realLine_admitsTopologicalGroupStructure
  · obtain ⟨e⟩ := h
    exact (Homeomorph.admitsTopologicalGroupStructure_iff e).mpr ⟨inferInstance, inferInstance⟩

/-- A nonempty homogeneous locally connected Polish space with a countable
dispersion set admits a topological group structure. -/
public theorem homogeneous_dispersion_admitsTopologicalGroupStructure
    [PolishSpace X] [LocallyConnectedSpace X] [HasCountableDispersionSet X] (hne : ¬IsEmpty X) :
    AdmitsTopologicalGroupStructure X := by
  by_cases h : HasIsolatedPoint X
  · have : Nonempty X := not_isEmpty_iff.mp hne
    have : DiscreteTopology X := homogeneous_hasIsolatedPoint_discrete
    have : Countable X := separableSpace_iff_countable.mp inferInstance
    exact discrete_countable_nonempty_admitsTopologicalGroupStructure
  exact homogeneous_oneManifold_admitsTopologicalGroupStructure
    (charts_of_homogeneous_dispersion h) hne

end TopologyByExample.PolishSpaces
