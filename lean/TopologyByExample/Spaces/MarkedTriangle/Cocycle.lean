/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Subgroup
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Sigma

/-!
# Additive labels on paths between sheets

A label is assigned to a group element with a specified initial
sheet. Summing over all initial sheets always gives zero, because
the rotation group is perfect. Restricting to words returning to
the marked sheet gives a character of the stabilizer.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Equiv Function

namespace TopologyByExample.TriangleGroups.Marked

open Signature

/-- An additive cocycle for the action on sheets. -/
structure Labels (A : Type*) [AddCommGroup A] where
  /-- Value on the path starting at a given sheet. -/
  val : first.D → Sheet → A
  /-- Concatenation adds values. -/
  mul : ∀ g h i, val (g * h) i = val g (sheets h i) + val h i

namespace Labels

variable {A B : Type*} [AddCommGroup A] [AddCommGroup B] (l : Labels A)

theorem one (i : Sheet) : l.val 1 i = 0 := by
  have h := l.mul 1 1 i
  simpa using h

theorem inv (g : first.D) (i : Sheet) :
    l.val g⁻¹ i = -l.val g (sheets g⁻¹ i) := by
  have h := l.mul g g⁻¹ i
  rw [mul_inv_cancel, l.one] at h
  exact eq_neg_of_add_eq_zero_left (add_comm _ _ |>.trans h.symm)

/-- Restrict to the marked sheet. -/
def restrict : H →* Multiplicative A where
  toFun g := Multiplicative.ofAdd (l.val g 1)
  map_one' := congrArg Multiplicative.ofAdd (l.one 1)
  map_mul' g h := by
    apply Multiplicative.toAdd.injective
    change l.val (g.val * h.val) 1 = l.val g 1 + l.val h 1
    rw [l.mul, (mem_H _).mp h.property]

/-- Sum over initial sheets. -/
def total : first.D →* Multiplicative A where
  toFun g := Multiplicative.ofAdd (∑ i, l.val g i)
  map_one' := by simp [l.one]
  map_mul' g h := by
    apply Multiplicative.toAdd.injective
    change (∑ i, l.val (g * h) i) = (∑ i, l.val g i) + ∑ i, l.val h i
    simp only [l.mul, Finset.sum_add_distrib, Equiv.sum_comp]

theorem sum_zero (g : first.D) : ∑ i, l.val g i = 0 := by
  have he : l.total = 1 :=
    first.hom_ext (first.abelian_trivial _ _) (first.abelian_trivial _ _)
  exact congrArg Multiplicative.toAdd (DFunLike.congr_fun he g)

/-- Change the coefficient group. -/
def map (p : A →+ B) : Labels B where
  val g i := p (l.val g i)
  mul g h i := by rw [l.mul, map_add]

theorem agrees {r : Labels A}
    (h₀ : ∀ i, l.val (first.rot 0) i = r.val (first.rot 0) i)
    (h₁ : ∀ i, l.val (first.rot 1) i = r.val (first.rot 1) i) (g : first.D) (i : Sheet) :
    l.val g i = r.val g i := by
  let S : Subgroup first.D :=
    { carrier := {g | ∀ i, l.val g i = r.val g i}
      one_mem' := fun i ↦ by rw [l.one, r.one]
      mul_mem' := fun {g h} hg hh i ↦ by rw [l.mul, r.mul, hg, hh]
      inv_mem' := fun {g} hg i ↦ by rw [l.inv, r.inv, hg] }
  have he : S = ⊤ := first.generated h₀ h₁
  have hg : g ∈ S := he.symm ▸ Subgroup.mem_top g
  exact hg i

end Labels

end TopologyByExample.TriangleGroups.Marked
