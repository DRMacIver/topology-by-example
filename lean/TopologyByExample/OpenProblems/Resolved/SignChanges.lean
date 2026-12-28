/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Rainbow
import Mathlib.Tactic

/-!
# Sign changes on an infinite product of spheres

Let `Z` be the product of the spheres of the dimensions `2 ^ 3, 2 ^ 4, …`. We consider the changes
of the signs of the factors with indices in a given set, and the Walsh components of real functions
on `Z` with respect to finitely many of these factors.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.OrbitZeros

open Solutions.CantorOrbit (Sphere Block Supports antipode antipode_antipode)

/-- The product of spheres. -/
abbrev Spheres : Type := ∀ j : ℕ, Sphere (2 ^ (j + 3))

/-- Change the signs of the factors in a set of indices. -/
def act (p : ℕ → Prop) (z : Spheres) : Spheres :=
  open Classical in fun j ↦ if p j then antipode (z j) else z j

theorem act_of {p : ℕ → Prop} {j : ℕ} (h : p j) (z : Spheres) : act p z j = antipode (z j) := by
  classical exact ite_eq_left h

theorem act_of_not {p : ℕ → Prop} {j : ℕ} (h : ¬ p j) (z : Spheres) : act p z j = z j := by
  classical exact ite_eq_right h

theorem act_act (p q : ℕ → Prop) (z : Spheres) :
    act p (act q z) = act (fun j ↦ Xor (p j) (q j)) z := by
  funext j
  by_cases hp : p j <;> by_cases hq : q j
  · rw [act_of hp, act_of hq, act_of_not (by simp [hp, hq]), antipode_antipode]
  · rw [act_of hp, act_of_not hq, act_of (by simp [hp, hq])]
  · rw [act_of_not hp, act_of hq, act_of (by simp [hp, hq])]
  · rw [act_of_not hp, act_of_not hq, act_of_not (by simp [hp, hq])]

theorem act_comm (p q : ℕ → Prop) (z : Spheres) : act p (act q z) = act q (act p z) := by
  rw [act_act, act_act]
  simp only [xor_comm]

theorem act_self (p : ℕ → Prop) (z : Spheres) : act p (act p z) = z := by
  rw [act_act]
  exact funext fun j ↦ act_of_not (by simp) z

theorem continuous_antipode {d : ℕ} : Continuous (antipode : Sphere d → Sphere d) :=
  Continuous.subtype_mk continuous_subtypeVal.neg _

theorem continuous_act (p : ℕ → Prop) : Continuous (act p) := by
  refine continuous_pi fun j ↦ ?_
  by_cases h : p j
  · simp only [act_of h]
    exact continuous_antipode.comp (continuous_apply j)
  · simp only [act_of_not h]
    exact continuous_apply j

theorem antipode_ne' {d : ℕ} (x : Sphere d) : antipode x ≠ x := by
  intro h
  have h1 (i : Fin (d + 1)) : x.val i = 0 := by
    have h2 : -x.val i = x.val i := congrFun (congrArg Subtype.val h) i
    linarith
  have h3 := x.property
  simp [h1] at h3

/-- A function is odd in one factor and even in the other ones. -/
def IsOdd (k : ℕ) (s : Spheres → ℝ) : Prop :=
  (∀ z, s (act (· = k) z) = -s z) ∧ ∀ j ≠ k, ∀ z, s (act (· = j) z) = s z

/-! ### Walsh components -/

variable {N : ℕ}

/-- The indices of a finite set, shifted by one. -/
def shift (S : Finset (Fin N)) (j : ℕ) : Prop := ∃ a ∈ S, a.val + 1 = j

/-- The sign of a character. -/
def sgn (S A : Finset (Fin N)) : ℝ := ∏ a ∈ S, if a ∈ A then -1 else 1

/-- A Walsh component of a function. -/
def walsh (v : Spheres → ℝ) (S : Finset (Fin N)) (z : Spheres) : ℝ :=
  ∑ A : Finset (Fin N), sgn S A * v (act (shift A) z)

theorem continuous_walsh {v : Spheres → ℝ} (hv : Continuous v) (S : Finset (Fin N)) :
    Continuous (walsh v S) :=
  continuous_finsetSum _ fun _ _ ↦ continuous_const.mul (hv.comp (continuous_act _))

theorem sgn_symmDiff (S A : Finset (Fin N)) (a : Fin N) :
    sgn S (symmDiff A {a}) = sgn S A * if a ∈ S then -1 else 1 := by
  have h : ∏ b ∈ S, (if b = a then (-1 : ℝ) else 1) = if a ∈ S then -1 else 1 :=
    Finset.prod_ite_eq' _ _ _
  rw [sgn, sgn, ← h, ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun b _ ↦ ?_
  by_cases hb : b = a <;> by_cases hA : b ∈ A <;> simp [Finset.mem_symmDiff, hb, hA] <;>
    simp_all

theorem shift_symmDiff (A : Finset (Fin N)) (a : Fin N) (z : Spheres) :
    act (shift A) (act (· = a.val + 1) z) = act (shift (symmDiff A {a})) z := by
  rw [act_act]
  congr 1
  funext j
  refine propext ⟨?_, ?_⟩
  · rintro (⟨⟨b, hb, rfl⟩, h⟩ | ⟨rfl, h⟩)
    · exact ⟨b, Finset.mem_symmDiff.2 (Or.inl ⟨hb, fun h1 ↦ h (by
        rw [Finset.mem_singleton.1 h1])⟩), rfl⟩
    · exact ⟨a, Finset.mem_symmDiff.2 (Or.inr ⟨Finset.mem_singleton_self a,
        fun h1 ↦ h ⟨a, h1, rfl⟩⟩), rfl⟩
  · rintro ⟨b, hb, rfl⟩
    rcases Finset.mem_symmDiff.1 hb with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · refine Or.inl ⟨⟨b, h1, rfl⟩, fun h3 ↦ h2 (Finset.mem_singleton.2 (Fin.ext ?_))⟩
      have h3 : b.val + 1 = a.val + 1 := h3
      omega
    · obtain rfl := Finset.mem_singleton.1 h1
      refine Or.inr ⟨rfl, fun ⟨c, hc, h3⟩ ↦ h2 ?_⟩
      rwa [show b = c from Fin.ext (by omega)]

theorem walsh_act (v : Spheres → ℝ) (S : Finset (Fin N)) (a : Fin N) (z : Spheres) :
    walsh v S (act (· = a.val + 1) z) = if a ∈ S then -walsh v S z else walsh v S z := by
  have hinv : Function.Involutive fun A : Finset (Fin N) ↦ symmDiff A {a} :=
    fun A ↦ symmDiff_symmDiff_cancel_right _ _
  have h1 : walsh v S (act (· = a.val + 1) z) = (if a ∈ S then -1 else 1) * walsh v S z := by
    unfold walsh
    rw [← Equiv.sum_comp hinv.toPerm, Finset.mul_sum]
    refine Finset.sum_congr rfl fun A _ ↦ ?_
    change sgn S (symmDiff A {a}) * v (act (shift (symmDiff A {a})) _) = _
    rw [shift_symmDiff, sgn_symmDiff, symmDiff_symmDiff_cancel_right]
    ring
  rw [h1]
  split <;> ring

theorem walsh_act_zero {v : Spheres → ℝ} (hv : ∀ z, v (act (· = 0) z) = -v z)
    (S : Finset (Fin N)) (z : Spheres) : walsh v S (act (· = 0) z) = -walsh v S z := by
  unfold walsh
  rw [← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun A _ ↦ ?_
  rw [act_comm, hv]
  ring

/-- A function vanishes where all its Walsh components vanish. -/
theorem eq_zero_of_walsh {v : Spheres → ℝ} {z : Spheres}
    (h : ∀ S : Finset (Fin N), walsh v S z = 0) : v z = 0 := by
  have h1 (A : Finset (Fin N)) : ∑ S : Finset (Fin N), sgn S A = if A = ∅ then 2 ^ N else 0 := by
    have h2 := Finset.prod_one_add (s := (Finset.univ : Finset (Fin N)))
      (f := fun a ↦ if a ∈ A then (-1 : ℝ) else 1)
    rw [Finset.powerset_univ] at h2
    unfold sgn
    rw [← h2]
    split_ifs with hA
    · subst hA
      norm_num
    · obtain ⟨a, ha⟩ := Finset.ne_empty_iff_nonempty.1 hA
      exact Finset.prod_eq_zero (Finset.mem_univ a) (by simp [ha])
  have h2 : ∑ S : Finset (Fin N), walsh v S z = 2 ^ N * v (act (shift (∅ : Finset (Fin N))) z) := by
    unfold walsh
    rw [Finset.sum_comm]
    simp only [← Finset.sum_mul, h1, ite_mul, zero_mul]
    rw [Finset.sum_ite_eq' Finset.univ ∅, ite_eq_left (Finset.mem_univ _)]
  rw [Finset.sum_eq_zero fun S _ ↦ h S, show act (shift (∅ : Finset (Fin N))) z = z from
    funext fun j ↦ act_of_not (by simp [shift]) z] at h2
  exact (mul_eq_zero.1 h2.symm).resolve_left (by positivity)

end TopologyByExample.OpenProblems.Resolved.OrbitZeros
