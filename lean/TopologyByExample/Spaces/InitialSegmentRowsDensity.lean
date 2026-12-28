/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialSegmentRowsCompact
public import TopologyByExample.Theorems.VolterraSpaces
public import TopologyByExample.Theorems.CompactBounded
import Mathlib.Tactic.TypeStar

/-!
# Dense subsets of the space of initial segments

A diagonal sequence gives a dense compact subset. The even and odd
rows also give disjoint dense sets, both countable intersections of open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.InitialSegmentRows

/-- The intersection of successive cuts, with the smaller one complemented,
is a singleton. -/
theorem td : TDSpace Space := by
  constructor
  rintro ⟨i, j⟩
  refine ⟨cut i (j+1), (cut i j)ᶜ, open_cut _ _, (open_cut _ _).isClosed_compl, ?_⟩
  ext ⟨a, b⟩
  by_cases h : a = i
  · subst a
    simp [cut]
    omega
  · simp [cut, h]

/-- The diagonal consisting of the first column is compact and dense. -/
theorem compactBounded : CompactBoundedSpace Space := by
  refine CompactBoundedSpace.of_compact_dense
    (tendsto_diagonal (fun _ ↦ 0) ⟨0, 0⟩).isCompact_insert_range ?_
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  obtain ⟨n, ht⟩ := hu.2 hn
  exact ⟨_, ht n le_rfl 0, mem_insert_of_mem _ (mem_range_self n)⟩

/-- The unions of the even and the odd rows give disjoint dense Gδ sets. -/
theorem not_weaklyVolterra : ¬ WeaklyVolterraSpace Space := by
  have ho (i : ℕ) : IsOpen {x : Space | x.row ≠ i} := by
    convert open_cut i 0 using 1
    ext x
    simp [cut]
  let A (k : ℕ) := ⋂ i : ℕ, {z : Space | z.row ≠ 2 * i + k}
  have hg (k : ℕ) : IsGδ (A k) := IsGδ.iInter_of_isOpen fun _ ↦ ho _
  have hd (k : ℕ) (hk : k ≤ 1) : Dense (A k) := by
    refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
    obtain ⟨n, ht⟩ := hu.2 hn
    refine ⟨_, ht (2 * n + 1 - k) (by omega) 0, mem_iInter.mpr fun i ↦ ?_⟩
    change 2 * n + 1 - k ≠ 2 * i + k
    omega
  intro h
  obtain ⟨z, h₀, h₁⟩ := h _ _ (hd 0 (by decide)) (hg 0) (hd 1 (by decide)) (hg 1)
  have he : z.row ≠ 2 * (z.row / 2) + 0 := mem_iInter.mp h₀ (z.row / 2)
  have ho : z.row ≠ 2 * (z.row / 2) + 1 := mem_iInter.mp h₁ (z.row / 2)
  omega

end TopologyByExample.InitialSegmentRows
