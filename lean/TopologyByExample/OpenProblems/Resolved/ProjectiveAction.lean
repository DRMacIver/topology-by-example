/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.GroupTheory.Perm.Basic
public import Mathlib.Algebra.Group.Action.End
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.Algebra.QuadraticDiscriminant
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The projective line over a countable algebraically closed field

Represent infinity by none and use two homogeneous coordinates. Every nonidentity
projective permutation has at most two fixed points. Over an algebraically
closed field each permutation has at least one, including the translations,
which fix infinity.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public section
open Set

namespace TopologyByExample.OpenProblems.Resolved.ProjectiveAction

variable {K : Type} [Field K]

/-- First homogeneous coordinate. -/
def u : Option K → K
  | none => 1
  | some x => x

/-- Second homogeneous coordinate. -/
def v : Option K → K
  | none => 0
  | some _ => 1

/-- The projective graph of the matrix. -/
def graph (a b c d : K) (x y : Option K) : Prop :=
  (a * u x + b * v x) * v y = (c * u x + d * v x) * u y

/-- Composition of the graphs is contained in the graph of the matrix product. -/
theorem compose {a b c d e f g h : K} {x y z : Option K}
    (h₁ : graph a b c d x y) (h₂ : graph e f g h y z) :
    graph (e * a + f * c) (e * b + f * d) (g * a + h * c) (g * b + h * d) x z := by
  unfold graph at *
  cases y with
  | none =>
    change (a * u x + b * v x) * 0 = (c * u x + d * v x) * 1 at h₁
    change (e * 1 + f * 0) * v z = (g * 1 + h * 0) * u z at h₂
    linear_combination (a * u x + b * v x) * h₂ - (f * v z - h * u z) * h₁
  | some y =>
    change (a * u x + b * v x) * 1 = (c * u x + d * v x) * y at h₁
    change (e * y + f * 1) * v z = (g * y + h * 1) * u z at h₂
    linear_combination (e * v z - g * u z) * h₁ + (c * u x + d * v x) * h₂

/-- A nonsingular matrix induces a single-valued graph. -/
theorem graph_unique {a b c d : K} (hdet : a * d - b * c ≠ 0) {x y z : Option K}
    (hy : graph a b c d x y) (hz : graph a b c d x z) : y = z := by
  let A := a * u x + b * v x
  let C := c * u x + d * v x
  change A * v y = C * u y at hy
  change A * v z = C * u z at hz
  have hne (ha : A = 0) (hc : C = 0) : False := by
    apply hdet
    dsimp only [A, C] at ha hc
    cases x <;> simp only [u, v] at ha hc
    · linear_combination d * ha - b * hc
    · linear_combination a * hc - c * ha
  cases y <;> cases z <;>
    simp only [u, v, mul_zero, mul_one, reduceCtorEq, Option.some.injEq] at hy hz ⊢
  · exact hne (by rw [hz, ← hy, zero_mul]) hy.symm
  · exact hne (by rw [hy, ← hz, zero_mul]) hz.symm
  · exact mul_left_cancel₀ (show C ≠ 0 from fun h ↦ hne (by rw [hy, h, zero_mul]) h)
      (hy.symm.trans hz)

/-- Permutations represented by nonsingular two by two matrices. -/
def projective (K : Type) [Field K] : Subgroup (Equiv.Perm (Option K)) where
  carrier := {g | ∃ a b c d : K, a * d - b * c ≠ 0 ∧ ∀ x, graph a b c d x (g x)}
  one_mem' := ⟨1, 0, 0, 1, by simp, fun _ ↦ by simp [graph, mul_comm]⟩
  mul_mem' := by
    rintro p q ⟨e, f, g, h, hp, hp'⟩ ⟨a, b, c, d, hq, hq'⟩
    refine ⟨e * a + f * c, e * b + f * d, g * a + h * c, g * b + h * d, ?_, fun x ↦ ?_⟩
    · convert mul_ne_zero hp hq using 1
      ring
    · exact compose (hq' x) (hp' (q x))
  inv_mem' := by
    rintro p ⟨a, b, c, d, hp, hp'⟩
    refine ⟨d, -b, -c, a, ?_, fun y ↦ ?_⟩
    · convert hp using 1
      ring
    · have h := hp' (p⁻¹ y)
      rw [show p (p⁻¹ y) = y from p.apply_symm_apply y] at h
      unfold graph at h ⊢
      linear_combination -h

instance [Countable K] : Countable (projective K) := by
  classical
  have h (p : projective K) :
      ∃ a b c d : K, a * d - b * c ≠ 0 ∧ ∀ x, graph a b c d x (p.val x) := p.property
  choose a b c d hd he using h
  apply Function.Injective.countable (f := fun p ↦ (a p, b p, c p, d p))
  intro p q h
  simp only [Prod.mk.injEq] at h
  refine Subtype.ext (Equiv.ext fun x ↦ graph_unique (hd p) (he p x) ?_)
  rw [h.1, h.2.1, h.2.2.1, h.2.2.2]
  exact he q x

/-- Extend an affine permutation to fix infinity. -/
def lin (a b : K) (ha : a ≠ 0) : projective K :=
  ⟨Equiv.optionCongr
    { toFun := fun x ↦ a * x + b
      invFun := fun y ↦ (y - b) / a
      left_inv := fun x ↦ by simp [ha]
      right_inv := fun y ↦ by simp [mul_div_cancel₀ _ ha] },
    a, b, 0, 1, by simpa using ha, by rintro (_ | x) <;> simp [graph, u, v]⟩

/-- Exchange zero and infinity, and invert elsewhere. -/
noncomputable def flip (K : Type) [Field K] (x : Option K) : Option K := by
  classical
  exact match x with
  | none => some 0
  | some x => if x = 0 then none else some x⁻¹

/-- Inversion is an involution. -/
theorem flip_inv : Function.Involutive (flip K) := by
  rintro (_ | x)
  · simp [flip]
  by_cases h : x = 0 <;> simp [flip, h]

/-- Inversion exchanges zero and infinity. -/
noncomputable def invLine (K : Type) [Field K] : projective K := by
  refine ⟨⟨flip K, flip K, flip_inv, flip_inv⟩, 0, 1, 1, 0, by simp, ?_⟩
  intro x
  change graph 0 1 1 0 x (flip K x)
  cases x with
  | none => simp [graph, u, v, flip]
  | some x => by_cases h : x = 0 <;> simp [h, flip, graph, u, v]

theorem flip_inf : invLine K • (none : Option K) = some 0 := by
  change flip K none = some 0
  simp [flip]

theorem flip_zero : invLine K • some (0 : K) = none := by
  change flip K (some 0) = none
  simp [flip]

theorem flip_one : invLine K • some (1 : K) = some 1 := by
  change flip K (some 1) = some 1
  simp [flip]

private theorem to_pair (x y : Option K) (hxy : x ≠ y) :
    ∃ g : projective K, g • x = none ∧ g • y = some 0 := by
  have h : ∃ p : projective K, p • x = none := by
    cases x with
    | none => exact ⟨1, one_smul _ _⟩
    | some z =>
      refine ⟨invLine K * lin 1 (-z) one_ne_zero, ?_⟩
      rw [mul_smul]
      change invLine K • some (1 * z + -z) = none
      rw [one_mul, add_neg_cancel, flip_zero]
  obtain ⟨p, hp⟩ := h
  obtain ⟨z, hz⟩ : ∃ z, p • y = some z := by
    cases he : p • y with
    | none => exact (hxy ((MulAction.injective p) (hp.trans he.symm))).elim
    | some z => exact ⟨z, rfl⟩
  refine ⟨lin 1 (-z) one_ne_zero * p, ?_, ?_⟩
  · rw [mul_smul, hp]
    rfl
  · rw [mul_smul, hz]
    change some (1 * z + -z) = some 0
    rw [one_mul, add_neg_cancel]

/-- Double transitivity on the entire projective line. -/
theorem two (x y w z : Option K) (hxy : x ≠ y) (hwz : w ≠ z) :
    ∃ g : projective K, g • x = w ∧ g • y = z := by
  obtain ⟨p, hpx, hpy⟩ := to_pair x y hxy
  obtain ⟨q, hqw, hqz⟩ := to_pair w z hwz
  exact ⟨q⁻¹ * p, by rw [mul_smul, hpx, ← hqw, inv_smul_smul],
    by rw [mul_smul, hpy, ← hqz, inv_smul_smul]⟩

private theorem finite_linear {a b d : K} (hd : a * d - b * 0 ≠ 0)
    (g : projective K) (he : ∀ x, graph a b 0 d x (g.val x)) (hg : g ≠ 1) :
    {x : Option K | g • x = x}.Finite := by
  have ha : {x : K | g • some x = some x}.Subsingleton := by
    intro x hx y hy
    by_contra hn
    have hx' := he (some x)
    have hy' := he (some y)
    change g.val (some x) = some x at hx
    change g.val (some y) = some y at hy
    rw [hx] at hx'
    rw [hy] at hy'
    simp only [graph, u, v, mul_one, zero_mul, zero_add] at hx' hy'
    have had : a = d := by
      apply mul_right_cancel₀ (sub_ne_zero.mpr hn)
      linear_combination hx' - hy'
    subst d
    have hb : b = 0 := add_left_cancel (hx'.trans (add_zero _).symm)
    subst b
    apply hg
    refine Subtype.ext (Equiv.ext fun w ↦ graph_unique hd (he w) ?_)
    change graph a 0 0 a w w
    unfold graph
    ring
  refine ((ha.finite.image some).insert none).subset ?_
  rintro (_ | x) hx
  · exact mem_insert _ _
  · exact mem_insert_of_mem _ (mem_image_of_mem some hx)

section
variable [IsAlgClosed K] [NeZero (2 : K)]

omit [NeZero (2 : K)] in
private theorem root (a b c : K) : ∃ s, discrim a b c = s * s := by
  obtain ⟨s, hs⟩ := IsAlgClosed.exists_pow_nat_eq (discrim a b c) (by decide : 0 < 2)
  exact ⟨s, by rw [← hs, sq]⟩

/-- Every projective permutation fixes a point over an algebraically closed field. -/
theorem fixed (g : projective K) : ∃ x : Option K, g • x = x := by
  obtain ⟨a, b, c, d, hd, he⟩ := g.property
  by_cases hc : c = 0
  · subst c
    exact ⟨none, graph_unique hd (he none) (by simp [graph, u, v])⟩
  obtain ⟨x, hx⟩ := exists_quadratic_eq_zero hc (root c (d - a) (-b))
  refine ⟨some x, graph_unique hd (he _) ?_⟩
  simp only [graph, u, v, mul_one]
  linear_combination -hx

/-- A nonidentity projective permutation has at most two fixed points. -/
theorem finite_fixed (g : projective K) (hg : g ≠ 1) :
    {x : Option K | g • x = x}.Finite := by
  obtain ⟨a, b, c, d, hd, he⟩ := g.property
  by_cases hc : c = 0
  · subst c
    exact finite_linear hd g he hg
  obtain ⟨s, hs⟩ := root c (d - a) (-b)
  let r := (-(d - a) + s) / (2 * c)
  let z := (-(d - a) - s) / (2 * c)
  refine (((finite_singleton (some r)).insert (some z)).insert none).subset ?_
  rintro (_ | x) hx
  · exact mem_insert _ _
  have h := he (some x)
  change g.val (some x) = some x at hx
  rw [hx] at h
  simp only [graph, u, v, mul_one] at h
  have ht : x = r ∨ x = z :=
    (quadratic_eq_zero_iff hc hs x).mp (by linear_combination -h)
  rcases ht with rfl | rfl <;> simp

end
end TopologyByExample.OpenProblems.Resolved.ProjectiveAction
