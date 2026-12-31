/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SwapsAndSeparation
public import TopologyByExample.Theorems.FanLimits
public import TopologyByExample.Theorems.LeafBundle012
public import TopologyByExample.Spaces.OpcSequentialFan

/-!
# Homeomorphisms of the compactified sequential fan

Inversion is continuous, but composition is not. The vertex and infinity
cannot be separated and both are approximable by isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

open OnePoint

namespace TopologyByExample.OpcSequentialFan

open SequentialFan

local notation "Y" => OnePoint SequentialFan

private theorem grid_open (m n : ℕ) : IsOpen ({(pt m n : Y)} : Set Y) := by
  rw [← Set.image_singleton]
  exact OnePoint.isOpen_image_coe.mpr (isOpen_singleton_pt m n)

private theorem hits_row {U : Set Y} (hu : IsOpen U) (hv : (vertex : Y) ∈ U) (m : ℕ) :
    ∃ n : ℕ, (pt m n : Y) ∈ U := by
  obtain ⟨n, hn⟩ := ((isOpen_iff.mp hu).2 hv m).exists_notMem
  exact ⟨n, by simpa using hn⟩

/-- The isolated grid is dense at both ends. -/
theorem denseIsolatedPoints : DenseIsolatedPoints (OnePoint SequentialFan) := by
  intro x
  apply mem_closure_iff.mpr
  intro U hu hx
  induction x using OnePoint.rec with
  | infty =>
    obtain ⟨m, hm⟩ := (isOpen_iff.mp hu).1 hx
    exact ⟨_, hm m 0 le_rfl, grid_open m 0⟩
  | coe a =>
    rcases eq_vertex_or_exists_pt a with rfl | ⟨m, n, rfl⟩
    · obtain ⟨n, hn⟩ := hits_row hu hx 0
      exact ⟨_, hn, grid_open 0 n⟩
    exact ⟨_, hx, grid_open m n⟩

attribute [local instance] compactOpenHomeoTopology

/-- The inverse operation is continuous on the compactified fan. -/
theorem continuous_symm :
    Continuous (fun f : Y ≃ₜ Y ↦ f.symm) := by
  have : KCSpace Y := TailCleanup2MainClosures.onePoint_sequentialFan_kcSpace
  exact CompactOpenTests.continuous_symm_of_compact_kc

/-- Joint continuity of composition would separate the vertex from infinity. -/
theorem not_continuous_comp :
    ¬Continuous (fun f : (Y ≃ₜ Y) × (Y ≃ₜ Y) ↦ f.1.trans f.2) := by
  have : KCSpace Y := TailCleanup2MainClosures.onePoint_sequentialFan_kcSpace
  have : FrechetUrysohnSpace Y :=
    TailCleanup2MainClosures.onePoint_sequentialFan_frechetUrysohnSpace
  intro hc
  have : T2Space Y := CompactOpenTests.t2_of_continuous_comp denseIsolatedPoints hc
  obtain ⟨U, V, hu, hv, h₁, h₂, h⟩ := t2_separation (coe_ne_infty vertex)
  obtain ⟨m, hm⟩ := (isOpen_iff.mp hv).1 h₂
  obtain ⟨n, hn⟩ := hits_row hu h₁ m
  exact disjoint_left.mp h hn (hm m n le_rfl)

/-- The compact-open topology on the homeomorphisms is not a group topology. -/
theorem not_compactOpenHomeoGroup :
    ¬CompactOpenHomeoGroup (OnePoint SequentialFan) :=
  fun h ↦ not_continuous_comp h.continuous_comp

end TopologyByExample.OpcSequentialFan
