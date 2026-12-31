/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BranchParity.BranchTightness
public import TopologyByExample.OpenProblems.Resolved.BranchParity.BranchLayers

/-!
# Testing a selected family of branches

Keep all finite levels of the binary tree but only the complete branch tests
at a specified set of branches. The global level tests retain Hausdorffness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.SparseBranches

open TopologicalSpace

open BranchParity

/-- A copy of the Boolean group with only the selected branch tests. -/
def R (_ : Set C) := G

variable {L : Set C}

instance : CommGroup (R L) := inferInstanceAs (CommGroup G)

/-- The identity on the underlying group. -/
def val (x : R L) : G := x

/-- A test of all levels up through n and the designated branches in S. -/
def cell (x : R L) (n : ℕ) (S : Finset C) : Set (R L) := val ⁻¹' box (val x) n S

open scoped Classical in
instance : TopologicalSpace (R L) where
  IsOpen U := ∀ x ∈ U, ∃ n, ∃ S : Finset C, (S : Set C) ⊆ L ∧ cell x n S ⊆ U
  isOpen_univ x _ := ⟨0, ∅, by simp, subset_univ _⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨n, S, hS, hs⟩ := hU x hx.1
    obtain ⟨m, T, hT, ht⟩ := hV x hx.2
    refine ⟨max n m, S ∪ T, by simpa using union_subset hS hT, ?_⟩
    intro y hy
    exact ⟨hs (shrink _ (le_max_left _ _) Finset.subset_union_left hy),
      ht (shrink _ (le_max_right _ _) Finset.subset_union_right hy)⟩
  isOpen_sUnion Us h x hx := by
    obtain ⟨U, hU, hx⟩ := mem_sUnion.mp hx
    obtain ⟨n, S, hS, hs⟩ := h U hU x hx
    exact ⟨n, S, hS, hs.trans (subset_sUnion_of_mem hU)⟩

theorem basic {U : Set (R L)} {x : R L} (hU : IsOpen U) (hx : x ∈ U) :
    ∃ n, ∃ S : Finset C, (S : Set C) ⊆ L ∧ cell x n S ⊆ U := hU x hx

theorem open_cell (x : R L) (n : ℕ) {S : Finset C} (hS : (S : Set C) ⊆ L) :
    IsOpen (cell x n S) :=
  fun _ hy ↦ ⟨n, S, hS, fun _ hz ↦ chain hy hz⟩

instance : T2Space (R L) where
  t2 x y h := by
    classical
    have hn : ¬ ∀ i, vec (val x) i = vec (val y) i := fun hi ↦ h (BranchParity.ext hi)
    obtain ⟨i, hi⟩ := not_forall.mp hn
    obtain ⟨n, hp⟩ := separate (insert i ((vec (val x)).support ∪ (vec (val y)).support))
    have he : bit n (vec (val x)) i = vec (val x) i :=
      read fun _ ha ↦ hp (Finset.mem_insert_of_mem (Finset.mem_union_left _ ha))
        (Finset.mem_insert_self ..)
    have hf : bit n (vec (val y)) i = vec (val y) i :=
      read fun _ ha ↦ hp (Finset.mem_insert_of_mem (Finset.mem_union_right _ ha))
        (Finset.mem_insert_self ..)
    refine ⟨cell x n ∅, cell y n ∅, open_cell _ _ (by simp), open_cell _ _ (by simp),
      center .., center .., Set.disjoint_left.mpr fun z hx hy ↦ hi ?_⟩
    rw [← he, ← hf, bit, bit, ← hx.1 n le_rfl, ← hy.1 n le_rfl]

instance : IsTopologicalGroup (R L) where
  continuous_mul := continuous_def.mpr fun U hU ↦ by
    apply isOpen_iff_forall_mem_open.mpr
    intro p hp
    obtain ⟨n, S, hS, hs⟩ := basic hU (show p.1 * p.2 ∈ U from hp)
    exact ⟨cell p.1 n S ×ˢ cell p.2 n S, fun _ hx ↦ hs (mul_mem hx.1 hx.2),
      (open_cell _ _ hS).prod (open_cell _ _ hS), center .., center ..⟩
  continuous_inv := continuous_def.mpr fun U hU x hx ↦ by
    obtain ⟨n, S, hS, hs⟩ := basic hU (show x⁻¹ ∈ U from hx)
    exact ⟨n, S, hS, fun _ hy ↦ hs (inv_mem hy)⟩

end TopologyByExample.OpenProblems.Resolved.SparseBranches
