/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Extension

/-!
# Propagation through the whole matching

Disjoint open labels respecting all pairs up to a fixed row extend to
disjoint saturated open sets. No assignment at unlabelled points is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts.Fan

/-- Perform the indicated number of extensions. -/
def propagate (N : ℕ) (U : Set Source) : ℕ → Set Source
  | 0 => U
  | k + 1 => extend (N + k) (propagate N U k)

/-- Take the union of the successive labels. -/
def result (N : ℕ) (U : Set Source) := ⋃ k, propagate N U k

variable {N : ℕ} {U V : Set Source}

theorem propagate_mono (N : ℕ) (U : Set Source) : Monotone (propagate N U) :=
  monotone_nat_of_le_succ fun k _ h ↦ show _ ∈ extend (N + k) (propagate N U k) from .inl h

theorem propagate_subset (h : U ⊆ early N) (k : ℕ) : propagate N U k ⊆ early (N + k) := by
  induction k with
  | zero => exact h
  | succ k ih => exact extend_subset ih

theorem propagate_agrees (h : U ⊆ early N) (g : Agrees N U) (k : ℕ) :
    Agrees (N + k) (propagate N U k) := by
  induction k with
  | zero => exact g
  | succ k ih => exact extend_agrees (propagate_subset h k) ih

theorem subset_result (N : ℕ) (U : Set Source) : U ⊆ result N U :=
  subset_iUnion (propagate N U) 0

theorem result_open (N : ℕ) (h : IsOpen U) : IsOpen (result N U) := by
  refine isOpen_iUnion fun k ↦ ?_
  induction k with
  | zero => exact h
  | succ k ih => exact extend_open _ ih

theorem result_agrees (h : U ⊆ early N) (g : Agrees N U) (n : ℕ) (i : Index) :
    old n i ∈ result N U ↔ young n i ∈ result N U := by
  have ha (k : ℕ) := propagate_agrees h g (k + n + 1) n (by omega) i
  have hm (k : ℕ) := propagate_mono N U (show k ≤ k + n + 1 by omega)
  unfold result
  constructor
  · intro hx
    obtain ⟨k, hk⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨_, (ha k).mp (hm k hk)⟩
  · intro hx
    obtain ⟨k, hk⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨_, (ha k).mpr (hm k hk)⟩

theorem result_disjoint (hu : U ⊆ early N) (hv : V ⊆ early N) (hd : Disjoint U V) :
    Disjoint (result N U) (result N V) := by
  have h (k : ℕ) : Disjoint (propagate N U k) (propagate N V k) := by
    induction k with
    | zero => exact hd
    | succ k ih => exact extend_disjoint (propagate_subset hu k) (propagate_subset hv k) ih
  exact Set.disjoint_iUnion_left.mpr fun i ↦ Set.disjoint_iUnion_right.mpr fun j ↦
    (h (max i j)).mono (propagate_mono N U (le_max_left _ _))
      (propagate_mono N V (le_max_right _ _))

end TopologyByExample.ConnectedCuts.Fan
