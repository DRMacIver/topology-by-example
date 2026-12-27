/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanTopology

/-!
# Pairwise separation of branches

The first discrepancy of two branches specifies the only level
at which they can be on the same transversal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Data

open Set Topology TopologicalSpace Space

variable {K : Type} (M : Data K) {x y : ℕ → K}

/-- The set of branch tips. -/
def tips : Set M.Space := range tip

@[simp] theorem tip_mem_tips (x : ℕ → K) : tip x ∈ M.tips := mem_range_self _

@[simp] theorem node_notMem_tips (u : M.Node) : node u ∉ M.tips := by simp [tips]

theorem isClosed_tips : IsClosed M.tips := by
  rw [← isOpen_compl_iff, isOpen_iff]
  exact fun x hx ↦ (hx (M.tip_mem_tips x)).elim

theorem isDiscrete_tips : IsDiscrete M.tips := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  rintro _ ⟨x, rfl⟩
  refine ⟨_, M.isOpen_basic x 0, ?_⟩
  ext p
  cases p <;> simp

theorem closed_family (B : Set (ℕ → K)) : IsClosed ((tip : (ℕ → K) → M.Space) '' B) :=
  isClosed_of_subset_discrete_closed (image_subset_range _ _) M.isDiscrete_tips M.isClosed_tips

theorem avoid (h : x ≠ y) : ∃ k, ∀ l, Disjoint (M.basic x k) (M.basic y l) := by
  obtain ⟨n, hn⟩ := split_of_ne h
  refine ⟨n + 1, fun _ ↦ disjoint_left.mpr ?_⟩
  rintro (z | u) hx hy
  · exact h ((tip_mem_basic.mp hx).symm.trans (tip_mem_basic.mp hy))
  obtain ⟨hk, hu⟩ := node_mem_basic.mp hx
  have he := (u.split hu (node_mem_basic.mp hy).2 h).unique hn
  exact Nat.not_succ_le_self n (hk.trans_eq he)

theorem isClopen_basic (x : ℕ → K) (k : ℕ) : IsClopen (M.basic x k) := by
  refine ⟨?_, M.isOpen_basic x k⟩
  rw [← isOpen_compl_iff, isOpen_iff]
  intro y hy
  obtain ⟨l, hl⟩ := M.avoid (mt tip_mem_basic.mpr hy)
  exact ⟨l, disjoint_left.mp (hl k)⟩

instance : T1Space M.Space where
  t1 p := by
    cases p with
    | tip y =>
      exact isClosed_of_subset_discrete_closed
        (singleton_subset_iff.mpr (M.tip_mem_tips y)) M.isDiscrete_tips M.isClosed_tips
    | node u =>
      rw [← isOpen_compl_iff, isOpen_iff]
      intro x _
      refine ⟨u.n + 1, fun p hp he ↦ ?_⟩
      rw [mem_singleton_iff.mp he] at hp
      exact Nat.not_succ_le_self _ (node_mem_basic.mp hp).1

instance : ZeroDimensionalSpace M.Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ↦ IsClopen.isOpen) ?_
  rintro (y | u) V hp hv
  · obtain ⟨k, hk⟩ := basic_of_open hv hp
    exact ⟨_, M.isClopen_basic y k, rfl, hk⟩
  exact ⟨_, ⟨isClosed_singleton, M.isOpen_node u⟩, rfl, singleton_subset_iff.mpr hp⟩

theorem hausdorff : T2Space M.Space := by infer_instance

theorem tychonoff : T35Space M.Space := by infer_instance

end TopologyByExample.TransversalFans.Data
