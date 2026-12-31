/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedPointCompactness
public import TopologyByExample.Theorems.ComponentCozero
public import TopologyByExample.Theorems.Refinements
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Disjoint covers from open components and closed specialisations

Under strong zero-dimensionality the closed-point retraction is
constant on connected sets. If components are open, its fibres form
a disjoint open cover which refines every open cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ClosedPointRetraction

variable {X : Type*} [TopologicalSpace X] [WeaklyLocallyCompactSpace X]
  [StronglyZeroDimensionalSpace X] (r : ClosedPointRetraction X)

include r

theorem constant_component {x y : X} (h : y ∈ connectedComponent x) : r.r y = r.r x := by
  have := r.t2
  have : T35Space (Points X) := @T35Space.mk _ _ inferInstance r.completelyRegular
  by_contra he
  obtain ⟨f, hf, hne⟩ := separatesPoints_continuous_of_t35Space he
  exact hne (eq_on_preconnected_of_stronglyZeroDimensional
    ((show Continuous f from hf).comp r.continuous) isPreconnected_connectedComponent
    h mem_connectedComponent)

theorem ultra_open (ho : LocalHomotopy.OpenComponents X) : UltraparacompactSpace X := by
  let F (x : X) := {y | r.r y = r.r x}
  have hF (x : X) : IsOpen (F x) := by
    refine isOpen_iff_mem_nhds.mpr fun y hy ↦ Filter.mem_of_superset
      ((LocalHomotopy.components_iff.mp ho y).mem_nhds mem_connectedComponent) ?_
    exact fun _ hz ↦ (r.constant_component hz).trans hy
  constructor
  intro U hu hc
  refine ⟨fun _ ↦ range F, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact hF x
  · exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨F x, mem_range_self _, rfl⟩
  · rintro _ ⟨x, rfl⟩
    obtain ⟨V, hv, hp⟩ := mem_sUnion.mp (show (r.r x).val ∈ ⋃₀ U by rw [hc]; trivial)
    refine ⟨V, hv, fun y (hy : r.r y = r.r x) ↦ (r.specializes y).mem_open (hu _ hv) ?_⟩
    rwa [hy]
  rintro y _ ⟨⟨x, rfl⟩, hx⟩ _ ⟨⟨z, rfl⟩, hz⟩
  change r.r y = r.r x at hx
  change r.r y = r.r z at hz
  simp only [F, hx.symm.trans hz]

omit r [WeaklyLocallyCompactSpace X] in
theorem cwh_open [T0Space X] [LocallyRelativelyCompactSpace X]
    [CollectionwiseHausdorffSpace X] (ho : LocalHomotopy.OpenComponents X) :
    UltraparacompactSpace X :=
  (of_t0_collectionwiseHausdorff (X := X)).some.ultra_open ho

end TopologyByExample.ClosedPointRetraction
