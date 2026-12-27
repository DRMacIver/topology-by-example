/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsPermute
public import TopologyByExample.Spaces.FiniteLevelsLower
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# An aperiodic coordinate permutation

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

open Cardinal

variable {D : Type} [Infinite D] {k n : ℕ}

/-- An integer height increased by one at every step. -/
theorem step : ∃ (e : Equiv.Perm D) (h : D → ℤ), ∀ i, h (e i) = h i + 1 := by
  have hc : #(D × ℤ) = #D := by
    rw [mk_prod, lift_id, lift_id, mk_eq_aleph0 ℤ, mul_aleph0_eq (aleph0_le_mk D)]
  obtain ⟨b⟩ := Cardinal.eq.mp hc.symm
  let e : Equiv.Perm (D × ℤ) := {
    toFun := fun x ↦ (x.1, x.2 + 1)
    invFun := fun x ↦ (x.1, x.2 - 1)
    left_inv := fun x ↦ by simp
    right_inv := fun x ↦ by simp }
  refine ⟨(b.trans e).trans b.symm, fun i ↦ (b i).2, fun i ↦ ?_⟩
  simp [e]

/-- Every nonempty support is moved by every positive iterate. -/
theorem shift :
    ∃ e : Point D k n ≃ₜ Point D k n, ∀ x : Point D k n, x.val.Nonempty →
      ∀ r : ℕ, 0 < r → (e : Point D k n → Point D k n)^[r] x ≠ x := by
  obtain ⟨p, h, hp⟩ := step (D := D)
  refine ⟨perm p, fun x hx r hr he ↦ ?_⟩
  obtain ⟨i, hi, hmax⟩ := Finset.exists_max_image x.val h hx
  let f := (perm p : Point D k n ≃ₜ Point D k n)
  have aux (m : ℕ) : ∃ j ∈ ((f : Point D k n → Point D k n)^[m] x).val,
      h j = h i + m := by
    induction m with
    | zero => exact ⟨i, hi, by simp⟩
    | succ m ih =>
      obtain ⟨j, hj, hje⟩ := ih
      rw [Function.iterate_succ_apply']
      refine ⟨p j, (mem_act p _ _).mpr (by simpa), ?_⟩
      rw [hp, hje]
      omega
  obtain ⟨j, hj, hje⟩ := aux r
  rw [show (f : Point D k n → Point D k n)^[r] x = x from he] at hj
  have := hmax j hj
  omega

theorem not_fixed (hk : 0 < k) : ¬HomeomorphismFixedPointProperty (Point D k n) := by
  intro hf
  obtain ⟨e, he⟩ := shift (D := D) (k := k) (n := n)
  obtain ⟨x, hx⟩ := hf.out e
  exact he x (Finset.card_pos.mp (hk.trans_le x.lower)) 1 Nat.one_pos hx

theorem not_torsion (h : k ≤ n) (hp : 0 < n) :
    ¬TorsionHomeomorphismGroup (Point D k n) := by
  intro ht
  obtain ⟨e, he⟩ := shift (D := D) (k := k) (n := n)
  obtain ⟨r, hr, her⟩ := ht.out e
  obtain ⟨x, hx⟩ := exists_size (D := D) n h le_rfl
  exact he x (Finset.card_pos.mp (hp.trans_eq hx.symm)) r hr (congrFun her x)

end Point

end TopologyByExample.FiniteLevels
