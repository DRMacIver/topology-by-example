/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Instances.Discrete
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Cantor codes for pairs of points

Each code is used by two points. Initial binary strings provide
countably many clopen tests for the projections of compact patches.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches

open Set Filter PiNat Topology TopologicalSpace Cardinal

/-- Cantor space, indexing the pairs. -/
abbrev Code := ℕ → Bool

/-- The underlying set of a space of paired patches. -/
abbrev Point := Code × Bool

theorem code_size : #Code = 𝔠 := by
  change #(ℕ → Bool) = 𝔠
  rw [mk_arrow, mk_bool, mk_nat, lift_id, lift_id, two_power_aleph0]

theorem point_size : #Point = 𝔠 := by
  change #(Code × Bool) = 𝔠
  rw [mk_prod, code_size, mk_bool]
  simp

theorem cyl_mem {x : Code} {U : Set Code} (h : U ∈ 𝓝 x) :
    ∃ n, cylinder x n ⊆ U := by
  obtain ⟨_, ⟨y, n, rfl⟩, hx, hsub⟩ :=
    (isTopologicalBasis_cylinders (fun _ ↦ Bool)).mem_nhds_iff.mp h
  exact ⟨n, (mem_cylinder_iff_eq.mp hx).subset.trans hsub⟩

theorem cyl_clopen (x : Code) (n : ℕ) : IsClopen (cylinder x n) := by
  refine ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_), isOpen_cylinder _ _ _⟩
  intro y hy
  refine mem_of_superset ((isOpen_cylinder _ y n).mem_nhds (self_mem_cylinder y n)) ?_
  intro z hz hx
  exact hy (mem_cylinder_iff_eq.mpr
    ((mem_cylinder_iff_eq.mp hz).symm.trans (mem_cylinder_iff_eq.mp hx)))

theorem cylinders_countable :
    {s : Set Code | ∃ x : Code, ∃ n, s = cylinder x n}.Countable := by
  refine (countable_range (fun l : List Bool ↦ {y : Code | res y l.length = l})).mono ?_
  rintro s ⟨x, n, rfl⟩
  exact ⟨res x n, by dsimp; rw [res_length, cylinder_eq_res]⟩

end TopologyByExample.TwinPatches
