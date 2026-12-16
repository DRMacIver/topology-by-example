/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Irreducible
public import Mathlib.Topology.Connected.Clopen
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.Refinements

/-!
# Inseparability, connectedness and partition spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Any two distinguishable points would admit disjoint open neighbourhoods. -/
theorem indiscrete_of_r1_preirreducible [R1Space X] [PreirreducibleSpace X] :
    IndiscreteTopology X := by
  refine .of_forall_inseparable fun x y ↦ ?_
  by_contra h
  obtain ⟨u, v, hu, hv, hx, hy, hd⟩ := r1_separation h
  exact (not_disjoint_iff_nonempty_inter.mpr
    (nonempty_preirreducible_inter hu hv ⟨x, hx⟩ ⟨y, hy⟩)) hd

/-- In an R₀ space an isolated singleton is clopen. -/
theorem subsingleton_of_r0_isolated_preconnected [R0Space X] [HasIsolatedPoint X]
    [PreconnectedSpace X] : Subsingleton X := by
  obtain ⟨x, hx⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  have hc : IsClosed ({x} : Set X) := by
    refine isClosed_of_closure_subset fun y hy ↦ ?_
    exact (specializes_iff_mem_closure.mpr hy).symm.mem_open hx (mem_singleton x)
  have he := IsClopen.eq_univ ⟨hc, hx⟩ (singleton_nonempty x)
  have eq (y : X) : y = x := mem_singleton_iff.mp (he.symm ▸ mem_univ y)
  exact ⟨fun a b ↦ (eq a).trans (eq b).symm⟩

/-- The blocks refine every open cover of a partition space. -/
theorem PartitionTopologySpace.ultraparacompact [PartitionTopologySpace X] :
    UltraparacompactSpace X := by
  have := regular (X := X)
  have := alexandrov (X := X)
  refine ⟨fun U hU hcov ↦ ⟨fun _ ↦ range (fun x : X ↦ closure {x}), fun _ ↦ ?_, ?_⟩⟩
  · refine ⟨?_, ?_, ?_⟩
    · rintro _ ⟨x, rfl⟩
      change IsOpen (closure {x})
      rw [R0Space.closure_singleton, ← nhdsKer_singleton_eq_ker_nhds]
      exact isOpen_nhdsKer
    · exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr
        ⟨closure {x}, ⟨x, rfl⟩, subset_closure (mem_singleton x)⟩
    · rintro _ ⟨x, rfl⟩
      obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ x : x ∈ ⋃₀ U)
      exact ⟨u, hu, closure_minimal (singleton_subset_iff.mpr hx) (closed _ (hU u hu))⟩
  · rintro x _ ⟨⟨a, rfl⟩, ha⟩ _ ⟨⟨b, rfl⟩, hb⟩
    exact inseparable_iff_closure_eq.mp
      ((specializes_iff_mem_closure.mpr ha).inseparable.trans
        (specializes_iff_mem_closure.mpr hb).inseparable.symm)

end TopologyByExample
