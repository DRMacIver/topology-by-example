/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Separation.Ideals
public import TopologyByExample.Theorems.AlphaControl.Neighbourhood
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Removing the kernel of the neighbourhood filter

In a Fréchet–Urysohn space the finite-intersection tests for
convergence are exactly the sets which miss a neighbourhood
after a finite deletion. This works even when distinct points
cannot be separated.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation

open Control

variable {X : Type*} [TopologicalSpace X] {x : X} {A : Set X}

/-- The converging sets, on the whole space. -/
def limitIdeal (x : X) : Set (Set X) := {A | Converges x A}

/-- The sets missing a neighbourhood, on the whole space. -/
def avoidance (x : X) : Set (Set X) := {A | x ∉ closure A}

/-- Avoidance can be tested by taking the complement. -/
theorem mem_avoidance : A ∈ avoidance x ↔ Aᶜ ∈ 𝓝 x := by
  rw [← mem_interior_iff_mem_nhds, interior_compl]
  rfl

/-- Testing convergence against the complements of neighbourhoods. -/
theorem limitIdeal_eq (x : X) : limitIdeal x = orth (avoidance x) := by
  ext B
  constructor
  · intro hb A ha
    have h := hb Aᶜ (mem_avoidance.mp ha)
    rwa [sdiff_compl] at h
  intro hb U hu
  exact hb Uᶜ (mem_avoidance.mpr (by rwa [compl_compl]))

/-- The convergence ideal is always bipolar. -/
theorem bipolar_limitIdeal (x : X) : Bipolar (limitIdeal x) := by
  rw [limitIdeal_eq]
  exact bipolar_orth _

/-- Every set missing a neighbourhood is a finite-intersection test. -/
theorem avoidance_subset (x : X) : avoidance x ⊆ orth (limitIdeal x) := by
  rw [limitIdeal_eq]
  exact subset_bipolar _

/-- The kernel belongs to the convergence ideal. -/
theorem ker_mem_limitIdeal (x : X) : (𝓝 x).ker ∈ limitIdeal x :=
  fun U hu ↦ finite_empty.subset fun _ hy ↦ (hy.2 (mem_ker.mp hy.1 U hu)).elim

variable [FrechetUrysohnSpace X]

/-- A test avoids a neighbourhood once the kernel is omitted. -/
theorem avoidance_of_test (h : A ∈ orth (limitIdeal x)) :
    A \ (𝓝 x).ker ∈ avoidance x := by
  intro hc
  obtain ⟨B, hb, hi, ht⟩ := hasConvergentOffKernel_iff_closure.mpr hc
  exact hi ((h B ht).subset fun _ hy ↦ ⟨(hb hy).1, hy⟩)

/-- A test is a set missing some neighbourhood up to a finite error. -/
theorem test_iff_finite_deletion :
    A ∈ orth (limitIdeal x) ↔ ∃ H : Finset X, A \ ↑H ∈ avoidance x := by
  classical
  constructor
  · intro h
    have hf := h _ (ker_mem_limitIdeal x)
    refine ⟨hf.toFinset, ?_⟩
    rw [hf.coe_toFinset, inter_comm, sdiff_inter_self_eq_sdiff]
    exact avoidance_of_test h
  rintro ⟨H, hv⟩
  intro B hb
  refine Set.Finite.of_sdiff ?_ H.finite_toSet
  exact ((avoidance_subset x hv) _ hb).subset fun _ hz ↦ ⟨⟨hz.1.1, hz.2⟩, hz.1.2⟩

/-- Missing the kernel recovers the unmodified avoidance condition. -/
theorem avoidance_iff_test :
    A ∈ avoidance x ↔ A ∈ orth (limitIdeal x) ∧ Disjoint A (𝓝 x).ker := by
  refine ⟨fun h ↦ ⟨avoidance_subset x h, disjoint_left.mpr fun _ hy hk ↦
    mem_ker.mp hk _ (mem_avoidance.mp h) hy⟩, fun h ↦ ?_⟩
  have he : A \ (𝓝 x).ker = A := Subset.antisymm sdiff_subset
    (fun _ hy ↦ ⟨hy, disjoint_left.mp h.2 hy⟩)
  exact he ▸ avoidance_of_test h.1

end TopologyByExample.Alpha.Transversal.Separation
