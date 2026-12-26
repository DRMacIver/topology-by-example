/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Clopen
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Constructions

/-!
# Finite tests in a product of discrete spaces

An inducing map into a product of discrete spaces supplies a clopen neighbourhood basis
of finite equality tests, also when the map identifies some points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TodorcevicPairs

variable {X J Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  {e : X → J → Y}

/-- Neighbourhood membership can be guaranteed by matching finitely many coordinates. -/
theorem finite_tests (he : IsInducing e) {x : X} {U : Set X} (hU : U ∈ 𝓝 x) :
    ∃ F : Finset J, ∀ y, (∀ j ∈ F, e y j = e x j) → y ∈ U := by
  rw [he.nhds_eq_comap, nhds_pi] at hU
  obtain ⟨V, hV, hv⟩ := mem_comap.mp hU
  obtain ⟨F, W, hW, hw⟩ := Filter.mem_pi'.mp hV
  refine ⟨F, fun y hy ↦ hv (hw fun j hj ↦ ?_)⟩
  rw [hy j hj]
  exact mem_of_mem_nhds (hW j)

/-- A single finite set of tests suffices for all components of a finite power. -/
theorem finite_power_tests {I : Type} [Finite I] (he : IsInducing e)
    {x : I → X} {U : Set (I → X)} (hU : U ∈ 𝓝 x) :
    ∃ F : Finset J, ∀ y, (∀ i j, j ∈ F → e (y i) j = e (x i) j) → y ∈ U := by
  classical
  let := Fintype.ofFinite I
  rw [nhds_pi] at hU
  obtain ⟨_, V, hV, hv⟩ := Filter.mem_pi'.mp hU
  choose T ht using fun i ↦ finite_tests he (hV i)
  refine ⟨Finset.univ.biUnion T, fun y hy ↦ hv fun i _ ↦ ht i (y i) fun j hj ↦ ?_⟩
  exact hy i j (Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ i, hj⟩)

/-- A space induced from a discrete cube is zero-dimensional. -/
theorem zeroDimensional_of_cube [DiscreteTopology Y] (he : IsInducing e) :
    ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  refine fun x ↦ ⟨fun U ↦ ⟨fun hU ↦ ?_, ?_⟩⟩
  · obtain ⟨F, h⟩ := finite_tests he hU
    let E (j : J) := {y | e y j = e x j}
    have hc (j : J) : IsClopen (E j) :=
      (isClopen_discrete {e x j}).preimage ((continuous_apply j).comp he.continuous)
    exact ⟨⋂ j ∈ F, E j, ⟨isClopen_biInter_finset fun j _ ↦ hc j,
      mem_iInter₂.mpr fun _ _ ↦ rfl⟩, fun y hy ↦ h y (mem_iInter₂.mp hy)⟩
  · rintro ⟨V, ⟨hc, hx⟩, hv⟩
    exact mem_of_superset (hc.isOpen.mem_nhds hx) hv

end TopologyByExample.TodorcevicPairs
