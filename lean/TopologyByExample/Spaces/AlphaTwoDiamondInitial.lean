/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondState

/-!
# The starting chart

The initial countably many compact rows occupy disjoint coordinate sets.
All but finitely many are rich with respect to any one finite block.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

/-- The initial row characters are coordinate projections. -/
def proj (k : ℕ) : P →ₜ+ F where
  toFun p := p k
  map_zero' := rfl
  map_add' _ _ := rfl
  continuous_toFun := continuous_apply _

/-- Each initial row is an independent copy of the Cantor group. -/
def initial : State where
  rows := range Sum.inl
  cols := range Sum.inl
  req := ∅
  M r j := match r,j with
    | .inl n,.inl (i,k) => if n = i then proj k else 0
    | _,_ => 0

theorem initial_basis (n k i j : ℕ) :
    spike initial.M n k (.inl (i,j)) = if n = i ∧ k = j then 1 else 0 := by
  by_cases h : n = i
  · subst i
    change (if n = n then proj j else 0) (unit k) = _
    rw [ite_eq_left rfl]
    change (if j = k then (1 : F) else 0) = _
    simp [eq_comm]
  · change (if n = i then proj j else 0) (unit k) = _
    simp [h]

theorem initial_good : Good initial := by
  refine ⟨fun n ↦ ⟨n,rfl⟩,fun n k ↦ ⟨(n,k),rfl⟩,initial_basis,?_,?_,
    fun _ ho ↦ (notMem_empty _ ho).elim, fun _ ho ↦ (notMem_empty _ ho).elim⟩
  · rintro _ ⟨n,rfl⟩ (j | j) hj p
    · exact (hj ⟨j,rfl⟩).elim
    · rfl
  · intro d hd
    have h : {n : ℕ | (.inl n : R) ∈ d}.Finite :=
      d.finite_toSet.preimage Sum.inl_injective.injOn
    refine h.infinite_compl.mono ?_
    intro n hn k
    refine ⟨k,le_rfl,coordinate (.inl (n,k)),supports_coordinate ⟨(n,k),rfl⟩,?_,?_⟩
    · rintro _ ⟨c,hc,rfl⟩
      refine val_zero ?_ hc
      intro r hr p
      obtain ⟨m,rfl⟩ := hd hr
      have hm : m ≠ n := by rintro rfl; exact hn hr
      change (if m = n then proj k else 0) p = _
      simp [hm]
    · change spike initial.M n k (.inl (n,k)) ≠ _
      simp [initial_basis]

end TopologyByExample.Alpha.DiamondGroup
