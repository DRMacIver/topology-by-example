/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ReznichenkoBasic
public import TopologyByExample.Theorems.DenseSets
public import Mathlib.Topology.ExtremallyDisconnected

/-!
# The isolated points of an extremally disconnected Reznichenko space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ExtremalFan

noncomputable section

variable {X : Type*} [TopologicalSpace X] [ExtremallyDisconnected X]

/-- Reznichenko selections split into disjoint open sets accumulating
at the same point whenever all the selected points are isolated. -/
theorem isolated_closed (h : ReznichenkoSpace X) {A : Set X}
    (ha : ∀ a ∈ A, IsOpen ({a} : Set X)) : IsClosed A := by
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  by_contra hn
  obtain ⟨F, hf, hd, he⟩ := ReznichenkoSpace.iff_sets.mp h A x hx hn
  let S (k : ℕ) := ⋃ n, F (2 * n + k)
  have ho (k) : IsOpen (S k) := by
    refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    exact mem_of_superset ((ha _ ((hf _).2 hn)).mem_nhds rfl) (singleton_subset_iff.mpr hy)
  have hc (k) : x ∈ closure (S k) := by
    refine mem_closure_iff.mpr fun U hu hux ↦ ?_
    obtain ⟨n, h⟩ := eventually_atTop.mp (he U hu hux)
    obtain ⟨y, hy, hyu⟩ := h (2 * n + k) (by omega)
    exact ⟨y, hyu, mem_iUnion.mpr ⟨n, hy⟩⟩
  have dis : Disjoint (S 0) (S 1) :=
    disjoint_iUnion_left.mpr fun _ ↦ disjoint_iUnion_right.mpr fun _ ↦ hd (by omega)
  exact disjoint_left.mp (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen
    dis (ho 0) (ho 1)) (hc 0) (hc 1)

theorem discrete (h : ReznichenkoSpace X) (hd : DenseIsolatedPoints X) : DiscreteTopology X := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  exact closure_minimal (s := {x : X | IsOpen ({x} : Set X)}) Subset.rfl
    (isolated_closed h fun _ ha ↦ ha) (hd x)

end

end TopologyByExample.ExtremalFan
