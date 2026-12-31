/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BranchParity.Branches

/-!
# The topology of branch tests

Require agreement at finitely many levels and on finitely many complete branches.
These requirements give clopen cosets of subgroups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.BranchParity

open TopologicalSpace

/-- All levels through n and all the branch tests in S. -/
def box (x : G) (n : ℕ) (S : Finset C) : Set G :=
  {y | (∀ k ≤ n, level k (vec y) = level k (vec x)) ∧ ∀ i ∈ S, Agree i y x}

theorem center (x : G) (n : ℕ) (S : Finset C) : x ∈ box x n S :=
  ⟨fun _ _ ↦ rfl, fun _ _ ↦ Agree.refl ..⟩

theorem chain {x y z : G} {n : ℕ} {S : Finset C}
    (hy : y ∈ box x n S) (hz : z ∈ box y n S) : z ∈ box x n S :=
  ⟨fun k hk ↦ (hz.1 k hk).trans (hy.1 k hk),
    fun i hi ↦ (hz.2 i hi).trans (hy.2 i hi)⟩

theorem reverse {x y : G} {n : ℕ} {S : Finset C}
    (hy : y ∈ box x n S) : x ∈ box y n S :=
  ⟨fun k hk ↦ (hy.1 k hk).symm, fun i hi ↦ (hy.2 i hi).symm⟩

theorem shrink {n m : ℕ} {S T : Finset C} (x : G)
    (hnm : n ≤ m) (hst : S ⊆ T) : box x m T ⊆ box x n S :=
  fun _ hy ↦ ⟨fun k hk ↦ hy.1 k (hk.trans hnm), fun i hi ↦ hy.2 i (hst hi)⟩

open scoped Classical in
instance : TopologicalSpace G where
  IsOpen U := ∀ x ∈ U, ∃ n S, box x n S ⊆ U
  isOpen_univ x _ := ⟨0, ∅, subset_univ _⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨n, S, hs⟩ := hU x hx.1
    obtain ⟨m, T, ht⟩ := hV x hx.2
    exact ⟨max n m, S ∪ T, subset_inter
      ((shrink x (le_max_left _ _) Finset.subset_union_left).trans hs)
      ((shrink x (le_max_right _ _) Finset.subset_union_right).trans ht)⟩
  isOpen_sUnion Us h x hx := by
    obtain ⟨U, hU, hx⟩ := mem_sUnion.mp hx
    obtain ⟨n, S, hs⟩ := h U hU x hx
    exact ⟨n, S, hs.trans (subset_sUnion_of_mem hU)⟩

theorem basic {U : Set G} {x : G} (hU : IsOpen U) (hx : x ∈ U) :
    ∃ n S, box x n S ⊆ U := hU x hx

theorem clopen_box (x : G) (n : ℕ) (S : Finset C) : IsClopen (box x n S) where
  right _ hy := ⟨n, S, fun _ ↦ chain hy⟩
  left := isOpen_compl_iff.mp fun _ hy ↦
    ⟨n, S, fun _ hz h ↦ hy (chain h (reverse hz))⟩

instance : T2Space G where
  t2 x y h := by
    obtain ⟨i, hi⟩ := not_forall.mp (mt ext h)
    exact ⟨box x 0 {i}, box y 0 {i}, (clopen_box ..).isOpen, (clopen_box ..).isOpen,
      center .., center .., Set.disjoint_left.mpr fun _ hx hy ↦ hi
        ((chain hx (reverse hy)).2 i (Finset.mem_singleton_self _)).1.symm⟩

theorem mul_mem {x y z w : G} {n : ℕ} {S : Finset C}
    (hx : x ∈ box z n S) (hy : y ∈ box w n S) : x * y ∈ box (z * w) n S := by
  refine ⟨?_, fun i hi ↦ (hx.2 i hi).mul (hy.2 i hi)⟩
  intro k hk
  rw [vec_mul, vec_mul, map_add, map_add, hx.1 k hk, hy.1 k hk]

theorem inv_mem {x z : G} {n : ℕ} {S : Finset C}
    (hx : x ∈ box z n S) : x⁻¹ ∈ box z⁻¹ n S := by
  refine ⟨?_, fun i hi ↦ (hx.2 i hi).inv⟩
  intro k hk
  rw [vec_inv, vec_inv, map_neg, map_neg, hx.1 k hk]

instance : IsTopologicalGroup G where
  continuous_mul := continuous_def.mpr fun U hU ↦ by
    apply isOpen_iff_forall_mem_open.mpr
    intro p hp
    obtain ⟨n, S, hs⟩ := basic hU (show p.1 * p.2 ∈ U from hp)
    exact ⟨box p.1 n S ×ˢ box p.2 n S, fun _ hx ↦ hs (mul_mem hx.1 hx.2),
      (clopen_box ..).isOpen.prod (clopen_box ..).isOpen, center .., center ..⟩
  continuous_inv := continuous_def.mpr fun U hU x hx ↦ by
    obtain ⟨n, S, hs⟩ := basic hU (show x⁻¹ ∈ U from hx)
    exact ⟨n, S, fun _ hy ↦ hs (inv_mem hy)⟩

end TopologyByExample.OpenProblems.Resolved.BranchParity
