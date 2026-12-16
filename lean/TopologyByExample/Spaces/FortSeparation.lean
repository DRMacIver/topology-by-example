/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FortRows
import all TopologyByExample.Spaces.FortRows
import all TopologyByExample.Theorems.CozeroComplements

/-!
# Two disjoint cozero sets with intersecting closures

Separate the positive rows according to the parity of their indices.
Each union is a cozero set accumulating at the extra point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.FortRows

open Space

private def rows (i : ℕ) := ⋃₀ range (fun n : ℕ ↦ row (2 * n + i))

private theorem isCozero_rows (i : ℕ) : IsCozero (rows i) :=
  isCozero_sUnion (countable_range _) (forall_mem_range.mpr
    fun _ ↦ clopen_zero (row_clopen _).compl)

private theorem tip_mem (i : ℕ) : tip ∈ closure (rows i) := by
  refine mem_closure_iff.mpr fun V hv hm ↦ ?_
  obtain ⟨n, hn⟩ := op.mp hv hm
  by_contra he
  apply not_countable_univ (α := ℝ)
  refine (hn (2 * n + i + 1) (Or.inr (by omega))).mono ?_
  intro x _ hx
  exact he ⟨_, hx, mem_sUnion.mpr ⟨_, mem_range_self n, mem_range_self x⟩⟩

/-- The two unions of alternate rows are disjoint with a common limit. -/
theorem not_f_space : ¬ FSpace Space := by
  intro h
  obtain ⟨f, hf⟩ := cozero_repr (isCozero_rows 0)
  obtain ⟨g, hg⟩ := cozero_repr (isCozero_rows 1)
  have hd : Disjoint (rows 0) (rows 1) := by
    apply disjoint_left.mpr
    intro z h₀ h₁
    obtain ⟨_, ⟨n, rfl⟩, x, rfl⟩ := mem_sUnion.mp h₀
    obtain ⟨_, ⟨m, rfl⟩, y, hy⟩ := mem_sUnion.mp h₁
    have he := (pt.inj hy).1
    omega
  have hh := h.out f g (by rwa [hf, hg])
  rw [hf, hg] at hh
  exact disjoint_left.mp hh (tip_mem 0) (tip_mem 1)

end TopologyByExample.FortRows
