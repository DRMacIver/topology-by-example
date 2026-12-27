/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Quotient

/-!
# Separations on finite collections of rows

We can separate any two inequivalent points by a set which is clopen
on each row and takes the same value at the ends of every pair. Only
its restriction to finitely many rows is used for separation by open
sets of the source.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts.Fan

/-- A saturated set whose trace on each individual row is clopen. -/
structure Gate (W : Set Source) : Prop where
  /-- The endpoints of a pair have the same label. -/
  agree : ∀ n i, old n i ∈ W ↔ young n i ∈ W
  /-- Both traces are closed. -/
  closed : ∀ n, IsClosed (row n ∩ W) ∧ IsClosed (row n \ W)

variable {x y : Source} {n m : ℕ} {i : Index} {W : Set Source}

theorem Gate.compl (h : Gate W) : Gate Wᶜ where
  agree n i := not_congr (h.agree n i)
  closed n := ⟨(h.closed n).2, by rw [Set.sdiff_compl]; exact (h.closed n).1⟩

private theorem closed_of_disjoint (h : Disjoint (row n) W) :
    IsClosed (row n ∩ W) ∧ IsClosed (row n \ W) := by
  rw [h.inter_eq, h.sdiff_eq_left]
  exact ⟨isClosed_empty, row_closed n⟩

theorem gate_pair (n : ℕ) (i : Index) : Gate (pair n i) where
  agree m j := by
    constructor
    · intro h
      obtain ⟨rfl, rfl⟩ := pair_unique h (old_mem_pair m j)
      exact young_mem_pair _ _
    · intro h
      obtain ⟨rfl, rfl⟩ := pair_unique h (young_mem_pair m j)
      exact old_mem_pair _ _
  closed m := by
    by_cases h : m = n
    · subst m
      rw [inter_eq_self_of_subset_right (pair_subset_row n i)]
      exact ⟨pair_closed _ _, row_sdiff_pair_closed _ _⟩
    · exact closed_of_disjoint (Set.disjoint_left.mpr fun _ hm hn ↦
        h (row_unique hm (pair_subset_row n i hn)))

theorem gate_row (n : ℕ) : Gate (row n) where
  agree m j := by
    have ho := pair_subset_row m j (old_mem_pair _ _)
    have hy := pair_subset_row m j (young_mem_pair _ _)
    exact ⟨fun h ↦ row_unique ho h ▸ hy, fun h ↦ row_unique hy h ▸ ho⟩
  closed m := by
    by_cases h : m = n
    · subst m
      rw [inter_self, sdiff_self]
      exact ⟨row_closed _, isClosed_empty⟩
    · exact closed_of_disjoint (Set.disjoint_left.mpr fun _ hm hn ↦ h (row_unique hm hn))

theorem gate_outside (h : ∀ n, x ∉ row n) : Gate {x} where
  agree n i := by
    have hn : ∀ y ∈ pair n i, y ∉ ({x} : Set Source) :=
      fun _ hy he ↦ h n ((mem_singleton_iff.mp he) ▸ pair_subset_row n i hy)
    exact iff_of_false (hn _ (old_mem_pair _ _)) (hn _ (young_mem_pair _ _))
  closed n := closed_of_disjoint (Set.disjoint_left.mpr fun _ hn he ↦
    h n ((mem_singleton_iff.mp he) ▸ hn))

theorem exists_gate (h : project x ≠ project y) :
    ∃ W : Set Source, Gate W ∧ x ∈ W ∧ y ∉ W := by
  by_cases hx : ∃ n i, x ∈ pair n i
  · obtain ⟨n, i, hi⟩ := hx
    exact ⟨_, gate_pair n i, hi, fun hy ↦ h (project_eq.mpr (.inr ⟨_, _, hi, hy⟩))⟩
  by_cases hy : ∃ n i, y ∈ pair n i
  · obtain ⟨n, i, hi⟩ := hy
    exact ⟨_, (gate_pair n i).compl, fun hx ↦ h (project_eq.mpr (.inr ⟨_, _, hx, hi⟩)),
      fun hc ↦ hc hi⟩
  by_cases hn : ∃ n, x ∈ row n
  · obtain ⟨n, hn⟩ := hn
    refine ⟨_, gate_row n, hn, fun hm ↦ ?_⟩
    have ex := (mem_row.mp hn).resolve_right (fun e ↦ hx ⟨n, e⟩)
    have ey := (mem_row.mp hm).resolve_right (fun e ↦ hy ⟨n, e⟩)
    exact h (congrArg project (ex.trans ey.symm))
  · exact ⟨_, gate_outside (fun n e ↦ hn ⟨n, e⟩), rfl, fun he ↦
      h (congrArg project (mem_singleton_iff.mp he).symm)⟩

end TopologyByExample.ConnectedCuts.Fan
