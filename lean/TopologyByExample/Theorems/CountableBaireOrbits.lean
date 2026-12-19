/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PseudoProperties
import TopologyByExample.Theorems.SparseTwin021
import Mathlib.Tactic.TypeStar

/-!
# Open orbits in locally countable spaces

Every nonmeagre open set contains a point whose singleton closure is a neighbourhood
of that point. This property is constant on homeomorphism orbits. If all orbits are
open and the space is Baire, it holds everywhere, so all closed sets are open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every nonmeagre open set in a locally countable space contains a point lying in
the interior of its own closure. -/
theorem LocallyCountableSpace.exists_mem_interior_closure_singleton [LocallyCountableSpace X]
    {U : Set X} (ho : IsOpen U) (hm : ¬ IsMeagre U) :
    ∃ x ∈ U, x ∈ interior (closure ({x} : Set X)) := by
  let S := {V : Set X | IsOpen V ∧ V.Countable ∧ V ⊆ U}
  have hcov : U ⊆ ⋃₀ S := by
    intro x hx
    obtain ⟨s, hs, hc⟩ := LocallyCountableSpace.out x
    exact mem_sUnion.mpr ⟨U ∩ interior s, ⟨ho.inter isOpen_interior,
      hc.mono (inter_subset_right.trans interior_subset), inter_subset_left⟩,
      hx, mem_interior_iff_mem_nhds.mpr hs⟩
  by_contra h
  apply hm
  refine (isMeagre_sUnion_open S (fun _ hv ↦ hv.1) ?_).mono hcov
  intro V hv
  rw [← biUnion_of_singleton V]
  refine isMeagre_biUnion hv.2.1 fun x hx ↦ IsNowhereDense.isMeagre ?_
  rw [IsNowhereDense, eq_empty_iff_forall_notMem]
  intro y hy
  have hxy : x ⤳ y := specializes_iff_mem_closure.mpr (interior_subset hy)
  exact h ⟨x, hv.2.2 hx, hxy.mem_open isOpen_interior hy⟩

private theorem interior_closure_singleton_of_image (e : X ≃ₜ X) {x : X}
    (hx : e x ∈ interior (closure ({e x} : Set X))) :
    x ∈ interior (closure ({x} : Set X)) := by
  simpa only [e.symm.image_interior, e.symm.image_closure, image_singleton,
    e.symm_apply_apply] using mem_image_of_mem e.symm hx

variable [OpenOrbitsSpace X] [LocallyCountableSpace X]

/-- A locally countable Baire space with open homeomorphism orbits has a partition topology. -/
theorem OpenOrbitsSpace.partition_of_baire_locallyCountable [BaireSpace X] :
    PartitionTopologySpace X := by
  constructor
  intro U ho
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)
  have hop := OpenOrbitsSpace.out x
  obtain ⟨_, ⟨e, rfl⟩, he⟩ := LocallyCountableSpace.exists_mem_interior_closure_singleton hop
    (not_isMeagre_of_isOpen hop ⟨x, Homeomorph.refl X, rfl⟩)
  exact mem_of_superset (mem_interior_iff_mem_nhds.mp (interior_closure_singleton_of_image e he))
    (closure_minimal (singleton_subset_iff.mpr hx) ho.isClosed_compl)

/-- In a locally countable T₀ space of second category with open orbits, some point
is isolated. -/
theorem OpenOrbitsSpace.isolated_of_secondCategory_locallyCountable_t0 [T0Space X]
    (h : ¬ IsMeagre (univ : Set X)) : HasIsolatedPoint X := by
  obtain ⟨x, _, hx⟩ := LocallyCountableSpace.exists_mem_interior_closure_singleton isOpen_univ h
  have hc : closure ({x} : Set X) = {x} := by
    refine Subset.antisymm (fun y hy ↦ ?_) subset_closure
    have hxy : x ⤳ y := specializes_iff_mem_closure.mpr hy
    obtain ⟨e, he⟩ := hxy.mem_open (OpenOrbitsSpace.out y) ⟨Homeomorph.refl X, rfl⟩
    have hy' : y ∈ interior (closure ({y} : Set X)) :=
      interior_closure_singleton_of_image e (by rwa [he])
    have hyx : y ⤳ x := specializes_iff_mem_closure.mpr
      (interior_subset (hxy.mem_open isOpen_interior hy'))
    exact (hyx.antisymm hxy).eq
  rw [hc] at hx
  exact ⟨x, subset_interior_iff_isOpen.mp (singleton_subset_iff.mpr hx)⟩

end TopologyByExample
