/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RootedFork
public import TopologyByExample.Theorems.FiniteNeighbourhoods

/-!
# The compact-open topology for finite point closures

A homeomorphism preserves the size of each point closure. When these
are finite, comparable points of one orbit are indistinguishable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

/-- Comparable points in the same orbit have equal finite closures. -/
theorem compactOpen_of_finite_point_closures {X : Type*} [TopologicalSpace X]
    [AlexandrovDiscrete X] (h : ∀ x : X, (closure {x}).Finite) : CompactOpenHomeoGroup X := by
  apply compactOpen_of_comparable_orbits
  intro e x hx
  have he : e '' closure {x} = closure {e x} := by rw [e.image_closure, image_singleton]
  have hs : closure {x} ⊆ e '' closure {x} := by
    rw [he]
    exact closure_minimal (singleton_subset_iff.mpr (specializes_iff_mem_closure.mp hx))
      isClosed_closure
  have eq := eq_of_subset_of_ncard_le hs (ncard_image_of_injective _ e.injective).le
    ((h x).image e)
  exact specializes_iff_mem_closure.mpr (eq.symm ▸
    (show e x ∈ e '' closure {x} from mem_image_of_mem _ (subset_closure (mem_singleton _))))

/-- Every principal lower set in the rooted fork is finite. -/
theorem RootedFork.compactOpen : CompactOpenHomeoGroup RootedFork := by
  apply compactOpen_of_finite_point_closures
  intro x
  refine (show ({x, root, fork false, fork true} : Set RootedFork).Finite by simp).subset ?_
  intro y hy
  have h : below y x := Topology.IsUpperSet.specializes_iff_le.mp
    (specializes_iff_mem_closure.mpr hy)
  cases y with
  | root => simp
  | fork i => cases i <;> simp
  | tip i => cases x <;> simp_all [below]
  | shared n => cases x <;> simp_all [below]

end TopologyByExample
