/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottComponents
public import TopologyByExample.Theorems.GridProperties
import all TopologyByExample.Theorems.ScottComponents
import all TopologyByExample.Theorems.LeafBundle026

/-!
# Least specialisations in a subparacompact space

In a Scott space or a C-space the upper sets of these minima form a compact
open partition refining every open cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [SubparacompactSpace X]

/-- The closure of each singleton has a least point in the specialisation preorder. -/
theorem SubparacompactSpace.exists_least (x : X) : ∃ m, x ⤳ m ∧ ∀ y, x ⤳ y → y ⤳ m := by
  let U := {u : Set X | IsOpen u ∧ ∃ y, x ⤳ y ∧ y ∉ u}
  have h : ⋃₀ U ≠ univ := by
    intro hc
    obtain ⟨u, ⟨_, y, hxy, hy⟩, hu⟩ :=
      Refinements.closure_in_member (U := U) (fun _ hu ↦ hu.1) hc x
    exact hy (hu y hxy)
  obtain ⟨m, hm⟩ := not_forall.mp (mt eq_univ_of_forall h)
  have hl (y : X) (hy : x ⤳ y) : y ⤳ m := by
    refine specializes_iff_forall_open.mpr fun u ho hmu ↦ ?_
    exact by_contra fun hn ↦ hm (mem_sUnion.mpr ⟨u, ⟨ho, y, hy, hn⟩, hmu⟩)
  exact ⟨m, hl x (specializes_refl _), hl⟩

private def minimumCone (m : X) : Set X := {x | x ⤳ m}

private theorem cone_invariant {m : X} (hm : ∀ y, m ⤳ y → y ⤳ m) (x y : X) (h : x ⤳ y) :
    x ∈ minimumCone m ↔ y ∈ minimumCone m := by
  constructor
  · intro hx
    obtain ⟨z, hmz, hyz⟩ := SubparacompactSpace.common_specialization (show x ⤳ m from hx) h
    exact hyz.trans (hm z hmz)
  · exact fun hy ↦ h.trans hy

section

variable (hop : ∀ {S : Set X}, (∀ x y : X, x ⤳ y → (x ∈ S ↔ y ∈ S)) → IsOpen S)

include hop

private theorem ultra_of_minima : UltraparacompactSpace X := by
  constructor
  intro U ho hc
  let V := {v : Set X | ∃ m, (∀ y, m ⤳ y → y ⤳ m) ∧ v = minimumCone m}
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨m, hm, rfl⟩
    exact hop (cone_invariant hm)
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨m, hxm, hm⟩ := SubparacompactSpace.exists_least x
    exact mem_sUnion.mpr ⟨_, ⟨m, fun y h ↦ hm y (hxm.trans h), rfl⟩, hxm⟩
  · rintro _ ⟨m, _, rfl⟩
    obtain ⟨u, hu, hmu⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ m : m ∈ ⋃₀ U)
    exact ⟨u, hu, fun x (hx : x ⤳ m) ↦ hx.mem_open (ho u hu) hmu⟩
  · rintro x _ ⟨⟨m, hm, rfl⟩, hx⟩ _ ⟨⟨n, hn, rfl⟩, hy⟩
    have hmn : m ⤳ n := (cone_invariant hn x m hx).mp hy
    have hnm := hm n hmn
    exact Set.ext fun y ↦ ⟨fun (h : y ⤳ m) ↦ h.trans hmn, fun (h : y ⤳ n) ↦ h.trans hnm⟩

private theorem local_of_minima : LocallyRelativelyCompactSpace X := by
  refine locallyRelativelyCompactSpace_iff_closed.mpr fun x ↦ ?_
  obtain ⟨m, hxm, hm⟩ := SubparacompactSpace.exists_least x
  have hc := clopen_of_specializes_iff hop
    (cone_invariant (m := m) fun y h ↦ hm y (hxm.trans h))
  refine ⟨minimumCone m, hc.2.mem_nhds hxm, hc.1, ?_⟩
  have he : minimumCone m = saturation {m} := by
    ext y
    rw [saturation_singleton_eq]
    exact specLE_iff_specializes.symm
  rw [he]
  exact isCompact_saturation_singleton _

end

/-- The minimum cones give a disjoint open refinement in a subparacompact Scott space. -/
theorem ScottTopologySpace.ultra_of_subpara [ScottTopologySpace X] : UltraparacompactSpace X :=
  ultra_of_minima ScottTopologySpace.open_of_specializes_iff

/-- Subparacompact Scott spaces have compact closed neighbourhoods. -/
theorem ScottTopologySpace.local_of_subpara [ScottTopologySpace X] :
    LocallyRelativelyCompactSpace X :=
  local_of_minima ScottTopologySpace.open_of_specializes_iff

/-- The minimum cones give a disjoint open refinement in a subparacompact C-space. -/
theorem CSpace.ultra_of_subpara [CSpace X] : UltraparacompactSpace X :=
  ultra_of_minima CSpace.open_of_specializes_iff

/-- Subparacompact C-spaces have compact closed neighbourhoods. -/
theorem CSpace.local_of_subpara [CSpace X] : LocallyRelativelyCompactSpace X :=
  local_of_minima CSpace.open_of_specializes_iff

end TopologyByExample
