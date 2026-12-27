/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.UniformAnnihilation

/-!
# Homogeneity on a punctured affine subspace reaches the missing point

A coordinate limit of a null sequence has vanishing coset sums on an
appropriate finite sample in every infinite subspace. A single exceptional
value on an affine subspace would violate this parity condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

theorem Window.sum_constant {T : Window} {v : V} (hv : v ∈ T.val) (hn : v ≠ 0)
    (c : Scalar) : (∑ _t ∈ T.property.toFinset, c) = 0 := by
  classical
  apply Finset.sum_involution (fun t _ ↦ t + v)
  · exact fun _ _ ↦ ZModModule.add_self c
  · intro t _ _ he
    exact hn (add_left_cancel (he.trans (add_zero t).symm))
  · exact fun t ht ↦ T.property.mem_toFinset.mpr (T.val.add_mem (T.property.mem_toFinset.mp ht) hv)
  · intro t _
    rw [add_assoc, ZModModule.add_self, add_zero]

/-- A null limit constant off one point in an infinite affine subspace is
constant throughout that affine subspace. -/
theorem NullLimit.origin {A : Full} (h : NullLimit A) {W : Flat}
    (hw : (W : Set V).Infinite) {a : V} {c : Scalar}
    (hc : ∀ x ∈ W, x ≠ 0 → A (a + x) = c) : A a = c := by
  classical
  obtain ⟨T, ht, _, hz⟩ := h.hereditary hw a finite_empty (notMem_empty _)
  have h₀ := hz 0 W.zero_mem
  rw [add_zero] at h₀
  have he : (∑ t ∈ T.property.toFinset, (A (a + t) + c)) = A a + c := by
    rw [Finset.sum_eq_single_of_mem 0 (T.property.mem_toFinset.mpr T.val.zero_mem), add_zero]
    intro t hm hn
    rw [hc t (ht (T.property.mem_toFinset.mp hm)) hn, ZModModule.add_self]
  by_cases hv : ∃ v ∈ T.val, v ≠ 0
  · obtain ⟨v, hv, hn⟩ := hv
    rw [Finset.sum_add_distrib, Window.sum_constant hv hn c,
      show (∑ t ∈ T.property.toFinset, A (a + t)) = 0 from h₀, add_zero] at he
    exact add_right_cancel (he.symm.trans (ZModModule.add_self c).symm)
  have hn (y : V) : T.norm A y = A y := by
    rw [Window.norm_apply, Finset.sum_eq_single_of_mem 0
      (T.property.mem_toFinset.mpr T.val.zero_mem), add_zero]
    exact fun t hm hne ↦ (hv ⟨t, T.property.mem_toFinset.mp hm, hne⟩).elim
  obtain ⟨x, hx, hx'⟩ := hw.exists_notMem_finite (finite_singleton 0)
  have h₁ := hz x hx
  rw [hn, hc x hx hx'] at h₁
  rw [hn] at h₀
  exact h₀.trans h₁.symm

end TopologyByExample.ConnectedCuts.Boolean
