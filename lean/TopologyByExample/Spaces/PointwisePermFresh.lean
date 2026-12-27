/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermDiscrete

/-!
# Fresh transpositions in cylinders

A cylinder on fewer than all coordinates can be moved by a swap in
its complement. For a family of fewer than |I| finite tests, choose
one swap avoiding every test simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Cardinal Equiv

namespace Data

variable (d : Data)

theorem fresh_pair {J : Type} {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) (hj : #J ≤ κ)
    (hl : κ < #d.I) (F : J → Finset d.I) :
    ∃ x y : d.I, x ≠ y ∧ ∀ j, x ∉ F j ∧ y ∉ F j := by
  classical
  have fresh (z : d.I) : ∃ y : d.I, y ≠ z ∧ ∀ j, y ∉ F j := by
    let S := (⋃ j, (F j : Set d.I))
    have hs : #S ≤ κ := (mk_iUnion_le _).trans (mul_le_of_le hk hj (ciSup_le' fun j ↦
      (F j).finite_toSet.countable.le_aleph0.trans hk))
    have hc : #(S ∪ {z} : Set d.I) < #d.I := ((mk_union_le _ _).trans
      (add_le_of_le hk hs ((finite_singleton z).countable.le_aleph0.trans hk))).trans_lt hl
    obtain ⟨y, hy⟩ : ∃ y, y ∉ S ∪ {z} := by
      by_contra! h
      rw [eq_univ_of_forall h, mk_univ] at hc
      exact lt_irrefl _ hc
    exact ⟨y, fun he ↦ hy (Or.inr he), fun j hj ↦ hy (Or.inl (mem_iUnion.mpr ⟨j, hj⟩))⟩
  obtain ⟨x, -, hx⟩ := fresh (Classical.arbitrary _)
  obtain ⟨y, hy, hy'⟩ := fresh x
  exact ⟨x, y, hy.symm, fun j ↦ ⟨hx j, hy' j⟩⟩

theorem swap_mem {x y : d.I} {F : Finset d.I} (hx : x ∉ F) (hy : y ∉ F)
    (g : d.Space) : g * d.transposition x y ∈ d.cyl g F := by
  classical
  intro z hz
  have hz' : z ≠ x := fun h ↦ hx (h ▸ hz)
  have hz'' : z ≠ y := fun h ↦ hy (h ▸ hz)
  simp only [act_mul, Perm.mul_apply, act_transposition, swap_apply_of_ne_of_ne hz' hz'']

theorem prescribed {x y : d.I} {F : Finset d.I} {g : d.Space}
    (h : d.cyl g F ⊆ d.window x y) : x ∈ F := by
  by_contra hx
  obtain ⟨z, hz⟩ := (F.finite_toSet.insert x).exists_notMem
  have h1 : d.act g x = y := h (d.mem_cyl g F)
  have h2 : d.act (g * d.transposition x z) x = y := h (d.swap_mem hx (mt Or.inr hz) g)
  rw [act_mul, Perm.mul_apply, transposition_apply] at h2
  exact hz (Or.inl ((d.act g).injective (h2.trans h1.symm)))

end Data

end TopologyByExample.PointwisePerm
