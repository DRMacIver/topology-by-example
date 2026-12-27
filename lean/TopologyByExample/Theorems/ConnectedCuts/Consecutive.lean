/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.BasisBlock

/-!
# Subspaces on consecutive basis intervals

Arbitrarily far out in the basis, every infinite subspace has a nonzero
vector supported in some finite block. For any finite list of nonzero
vectors, sufficiently late blocks miss the entire list.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

/-- Vectors supported on the inclusive interval from j to n. -/
def interval (j n : ℕ) : Window := block (Finset.Icc j n)

theorem interval_mono {j n m : ℕ} (h : n ≤ m) :
    (interval j n).val ≤ (interval j m).val :=
  block_mono (Finset.Icc_subset_Icc_right h)

theorem interval_avoids {D : Set V} (h : D.Finite) (hz : 0 ∉ D) :
    ∃ j, ∀ n, Disjoint ((interval j n).val : Set V) D := by
  obtain ⟨j, hj⟩ := finite_subset_initial h
  refine ⟨j, fun n ↦ disjoint_left.mpr fun x hx hd ↦ hz ?_⟩
  have he : x = 0 := eq_zero_of_early_late (hj hd) fun i hi ↦ mem_block.mp hx i
    (fun h' ↦ hi.not_ge (Finset.mem_Icc.mp h').1)
  exact he ▸ hd

theorem exists_late {L : Flat} (hL : (L : Set V).Infinite) (j : ℕ) :
    ∃ x ∈ L, x ≠ 0 ∧ ∀ i < j, x i = 0 := by
  by_contra hn
  push Not at hn
  let r := fun (x : V) (i : Fin j) ↦ x i
  apply hL
  apply Set.finite_univ.of_injOn (f := r) fun _ _ ↦ trivial
  intro x hx y hy he
  by_contra hxy
  obtain ⟨i, hi, hne⟩ := hn (x - y) (L.sub_mem hx hy) (sub_ne_zero.mpr hxy)
  apply hne
  rw [Finsupp.sub_apply]
  exact sub_eq_zero.mpr (congrFun he ⟨i, hi⟩)

theorem meets_interval {L : Flat} (hL : (L : Set V).Infinite) (j : ℕ) :
    ∃ n ≥ j, ∃ x ∈ L, x ≠ 0 ∧ x ∈ (interval j n).val := by
  obtain ⟨x, hx, h0, ht⟩ := exists_late hL j
  obtain ⟨m, hm⟩ := exists_initial x
  refine ⟨max j m, le_max_left _ _, x, hx, h0, mem_block.mpr ?_⟩
  intro i hi
  rcases lt_or_ge i j with h | h
  · exact ht i h
  · apply mem_initial.mp hm
    rw [Finset.mem_Icc] at hi
    omega

end TopologyByExample.ConnectedCuts.Boolean
