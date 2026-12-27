/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierLocal
import TauCetiPlane.Topology.ConnectedComponents
import TauCetiPlane.Topology.Frontier
import Mathlib.Data.Set.Finite.Range

/-!
# Frontiers and finitely many complementary domains

An open set with finitely many components has frontier equal to the union
of their frontiers. In a connected, locally connected space, passing from
a closed set to one of its components preserves finiteness of the number
of complementary domains.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [LocallyConnectedSpace X] {U S : Set X}

/-- The frontier of an open set with finitely many components is the union
of the component frontiers. -/
theorem frontier_eq_sUnion_frontier_connectedComponentIn
    (ho : IsOpen U) (hf : (connectedComponentIn U '' U).Finite) :
    frontier U = ⋃₀ (frontier '' (connectedComponentIn U '' U)) := by
  have hu : ⋃₀ (connectedComponentIn U '' U) = U := by
    refine Subset.antisymm ?_ ?_
    · intro x hx
      obtain ⟨_, ⟨y, _, rfl⟩, hy⟩ := mem_sUnion.mp hx
      exact connectedComponentIn_subset _ _ hy
    · exact fun x hx ↦ mem_sUnion.mpr
        ⟨_, mem_image_of_mem _ hx, mem_connectedComponentIn hx⟩
  have hc := hf.closure_sUnion
  rw [hu] at hc
  refine Subset.antisymm ?_ ?_
  · intro x hx
    rw [ho.frontier_eq, hc] at hx
    obtain ⟨_, ⟨y, hy, rfl⟩, hxy⟩ := mem_iUnion₂.mp hx.1
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem frontier (mem_image_of_mem _ hy), hxy,
      fun h ↦ hx.2 (connectedComponentIn_subset _ _ (interior_subset h))⟩
  · intro x hx
    obtain ⟨_, ⟨_, ⟨y, _, rfl⟩, rfl⟩, hy⟩ := mem_sUnion.mp hx
    exact ⟨closure_mono (connectedComponentIn_subset _ _) hy.1, fun h ↦
      TauCeti.frontier_connectedComponentIn_subset_compl ho y hy (interior_subset h)⟩

/-- A finite union of open components with locally connected frontiers
has locally connected frontier. -/
theorem locallyConnectedSpace_frontier_of_finite_components
    (ho : IsOpen U) (hf : (connectedComponentIn U '' U).Finite)
    (hl : ∀ x ∈ U, LocallyConnectedSpace (frontier (connectedComponentIn U x))) :
    LocallyConnectedSpace (frontier U) := by
  rw [frontier_eq_sUnion_frontier_connectedComponentIn ho hf]
  apply locallyConnectedSpace_sUnion_of_finite_isClosed (hf.image frontier)
  · rintro _ ⟨_, _, rfl⟩
    exact isClosed_frontier
  · rintro _ ⟨_, ⟨x, hx, rfl⟩, rfl⟩
    exact hl x hx

variable [PreconnectedSpace X]

/-- Every complementary domain of a component of a closed set meets the
complement of the entire set. Otherwise its closure would be a preconnected
subset of the set meeting, and strictly enlarging, that component. -/
theorem exists_mem_compl_connectedComponentIn_compl_component
    (hs : IsClosed S) {x y : X} (hx : x ∈ S) (hy : y ∉ connectedComponentIn S x) :
    ∃ z ∈ Sᶜ, z ∈ connectedComponentIn (connectedComponentIn S x)ᶜ y := by
  let L := connectedComponentIn S x
  let D := connectedComponentIn Lᶜ y
  have hl : IsClosed L := hs.connectedComponentIn
  have hyd : y ∈ D := mem_connectedComponentIn hy
  have hxd : x ∉ D := fun h ↦ connectedComponentIn_subset _ _ h (mem_connectedComponentIn hx)
  obtain ⟨z, -, hz⟩ := isPreconnected_univ.inter_frontier_nonempty
    ⟨y, mem_univ _, hyd⟩ ⟨x, mem_univ _, hxd⟩
  have hzl : z ∈ L := not_not.mp
    (TauCeti.frontier_connectedComponentIn_subset_compl hl.isOpen_compl y hz)
  by_contra h
  have hsub : D ⊆ S := fun w hw ↦ by
    by_contra hnot
    exact h ⟨w, hnot, hw⟩
  have hc : IsPreconnected D := isPreconnected_connectedComponentIn
  have hle := hc.closure.subset_connectedComponentIn hz.1 (closure_minimal hsub hs)
  rw [← connectedComponentIn_eq hzl] at hle
  exact hy (hle (subset_closure hyd))

/-- A component of a closed set with only finitely many complementary
domains has only finitely many complementary domains itself. -/
theorem finite_complementary_components_connectedComponentIn
    (hs : IsClosed S) (hf : (connectedComponentIn Sᶜ '' Sᶜ).Finite) {x : X} (hx : x ∈ S) :
    (connectedComponentIn (connectedComponentIn S x)ᶜ '' (connectedComponentIn S x)ᶜ).Finite := by
  let L := connectedComponentIn S x
  have hmono : Sᶜ ⊆ Lᶜ := compl_subset_compl.mpr (connectedComponentIn_subset _ _)
  obtain ⟨T, -, hT, hc⟩ := hf.exists_subset_finite_image_eq
    (f := connectedComponentIn Sᶜ) (s := Sᶜ) Subset.rfl
  refine (hT.image (connectedComponentIn Lᶜ)).subset ?_
  rintro _ ⟨y, hy, rfl⟩
  obtain ⟨z, hz, hzy⟩ := exists_mem_compl_connectedComponentIn_compl_component hs hx hy
  have hzm : connectedComponentIn Sᶜ z ∈ connectedComponentIn Sᶜ '' T := by
    rw [hc]
    exact mem_image_of_mem _ hz
  obtain ⟨t, ht, he⟩ := hzm
  have hzt : z ∈ connectedComponentIn Sᶜ t := he.symm ▸ mem_connectedComponentIn hz
  exact ⟨t, ht, (connectedComponentIn_eq (connectedComponentIn_mono t hmono hzt)).trans
    (connectedComponentIn_eq hzy).symm⟩

end TopologyByExample
