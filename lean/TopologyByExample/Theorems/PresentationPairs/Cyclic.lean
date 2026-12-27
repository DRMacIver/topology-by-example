/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PresentationAsphericity.Examples
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Group

/-!
# A cyclic-by-cyclic group with a balanced presentation

The relation pair bbABabA and abAABa presents a semidirect product of a
group of order five by an infinite cyclic group. We give inverse maps by
specifying the images of generators and deriving normal forms.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function TopologyByExample.GroupCert

namespace TopologyByExample.PresentationPairs

namespace Cyclic

open PresentationHomology.Examples

/-- The balanced two-generator example with relators bbABabA and abAABa. -/
def sample : Pres := ⟨2, [[2, 2, 1, 3, 0, 2, 1], [0, 2, 1, 1, 3, 0]]⟩

local instance : NeZero sample.gens := ⟨by decide⟩
local instance : NeZero sample.rels.length := ⟨by decide⟩

section Relations

variable {H : Type*} [Group H]

private def r₁ (a b : H) := b * b * a⁻¹ * b⁻¹ * a * b * a⁻¹
private def r₂ (a b : H) := a * b * a⁻¹ * a⁻¹ * b⁻¹ * a

private theorem first (x b : H) :
    r₁ (x * b ^ 2) b = 1 ↔ b⁻¹ * x * b = x ^ 2 := by
  have he : r₁ (x * b ^ 2) b = x⁻¹ * (b⁻¹ * x * b) * x⁻¹ := by
    unfold r₁
    group
  rw [he, mul_inv_eq_one, inv_mul_eq_iff_eq_mul, pow_two]

private theorem conjugate_pow (b x : H) (n : ℕ) :
    (b⁻¹ * x * b) ^ n = b⁻¹ * x ^ n * b := by
  simpa only [_root_.inv_inv] using conj_pow (a := b⁻¹) (b := x) (i := n)

private theorem second (x b : H) (h : b⁻¹ * x * b = x ^ 2) :
    b⁻¹ * r₂ (x * b ^ 2) b * b = x ^ 5 := by
  have he : b⁻¹ ^ 2 * x * b ^ 2 = x ^ 4 := by
    calc
      _ = b⁻¹ * (b⁻¹ * x * b) * b := by simp only [pow_two, mul_assoc]
      _ = (b⁻¹ * x * b) ^ 2 := by rw [conjugate_pow, h]
      _ = x ^ 4 := by rw [h, ← pow_mul]
  calc
    _ = (b⁻¹ * x * b) * x⁻¹ * b⁻¹ ^ 2 * x⁻¹ * (b⁻¹ * x * b) * b ^ 2 := by
      unfold r₂
      group
    _ = x * (b⁻¹ ^ 2 * x * b ^ 2) := by rw [h]; group
    _ = x ^ 5 := by rw [he]; group

private theorem criterion (a b : H) :
    r₁ a b = 1 ∧ r₂ a b = 1 ↔
    b⁻¹ * (a * (b ^ 2)⁻¹) * b = (a * (b ^ 2)⁻¹) ^ 2 ∧ (a * (b ^ 2)⁻¹) ^ 5 = 1 := by
  generalize he : a * (b ^ 2)⁻¹ = x
  rw [mul_inv_eq_iff_eq_mul.mp he, first]
  refine and_congr_right fun h ↦ ?_
  rw [← second x b h, mul_assoc b⁻¹, inv_mul_eq_iff_eq_mul, mul_one, mul_eq_right]

private theorem word_one (f : Fin sample.gens → H) :
    FreeGroup.lift f (evalWord sample.gens [2, 2, 1, 3, 0, 2, 1]) = r₁ (f 0) (f 1) := by
  have hw : evalWord sample.gens [2, 2, 1, 3, 0, 2, 1] =
      r₁ (FreeGroup.of (0 : Fin sample.gens)) (FreeGroup.of 1) := rfl
  simp only [hw, r₁, map_mul, map_inv, FreeGroup.lift_apply_of]

private theorem word_two (f : Fin sample.gens → H) :
    FreeGroup.lift f (evalWord sample.gens [0, 2, 1, 1, 3, 0]) = r₂ (f 0) (f 1) := by
  have hw : evalWord sample.gens [0, 2, 1, 1, 3, 0] =
      r₂ (FreeGroup.of (0 : Fin sample.gens)) (FreeGroup.of 1) := rfl
  simp only [hw, r₂, map_mul, map_inv, FreeGroup.lift_apply_of]

private theorem satisfies (f : Fin sample.gens → H) :
    (∀ r ∈ sample.relSet, FreeGroup.lift f r = 1) ↔
      r₁ (f 0) (f 1) = 1 ∧ r₂ (f 0) (f 1) = 1 := by
  rw [← word_one f, ← word_two f]
  constructor
  · intro h
    exact ⟨h _ ⟨_, by decide, rfl⟩, h _ ⟨_, by decide, rfl⟩⟩
  · rintro ⟨h₁, h₂⟩ _ ⟨r, hr, rfl⟩
    change r ∈ [[2, 2, 1, 3, 0, 2, 1], [0, 2, 1, 1, 3, 0]] at hr
    rcases List.mem_cons.mp hr with rfl | hr
    · exact h₁
    · rw [List.mem_singleton.mp hr]
      exact h₂

end Relations

/-- First generator. -/
abbrev a := gen sample 0
/-- Second generator. -/
abbrev b := gen sample 1
/-- Generator of the normal cyclic subgroup. -/
def x := a * (b ^ 2)⁻¹

theorem relations : b⁻¹ * x * b = x ^ 2 ∧ x ^ 5 = 1 := by
  have h₁ : r₁ a b = 1 := (word_one (gen sample)).symm.trans ((presents sample).rel 0)
  have h₂ : r₂ a b = 1 := (word_two (gen sample)).symm.trans ((presents sample).rel 1)
  exact (criterion a b).mp ⟨h₁, h₂⟩

theorem conj_x : b * x * b⁻¹ = x ^ 3 := by
  have he : b⁻¹ * x ^ 3 * b = x := by
    calc
      _ = (b⁻¹ * x * b) ^ 3 := (conjugate_pow _ _ _).symm
      _ = x ^ 5 * x := by rw [relations.1]; group
      _ = x := by rw [relations.2, one_mul]
  calc
    _ = b * (b⁻¹ * x ^ 3 * b) * b⁻¹ := by rw [he]
    _ = _ := by group

/-- The cyclic group of order five in multiplicative notation. -/
abbrev Five := Multiplicative (ZMod 5)

theorem fifth (u : Five) : u ^ 5 = 1 := by
  apply Multiplicative.toAdd.injective
  rw [toAdd_pow, toAdd_one, nsmul_eq_mul, ZMod.natCast_self, zero_mul]

/-- Cubing is a permutation of the cyclic group of order five, inverse to squaring. -/
def triple : MulAut Five where
  toFun u := u ^ 3
  invFun u := u ^ 2
  left_inv u := by
    dsimp only
    rw [← pow_mul, show 3 * 2 = 5 + 1 from rfl, pow_succ, fifth, one_mul]
  right_inv u := by
    dsimp only
    rw [← pow_mul, show 2 * 3 = 5 + 1 from rfl, pow_succ, fifth, one_mul]
  map_mul' _ _ := mul_pow ..

/-- The infinite cyclic action generated by cubing. -/
def action : Multiplicative ℤ →* MulAut Five := zpowersHom _ triple

/-- Target semidirect product. -/
abbrev Model := Five ⋊[action] Multiplicative ℤ

open SemidirectProduct

/-- Generator of the cyclic normal factor. -/
def s : Model := inl (Multiplicative.ofAdd 1)

/-- Generator of the infinite cyclic factor. -/
def t : Model := inr (Multiplicative.ofAdd 1)

theorem action_one : action (Multiplicative.ofAdd 1) = triple := zpow_one triple

theorem conj_s : t⁻¹ * s * t = s ^ 2 := by
  rw [s, t, ← map_inv, ← inl_aut_inv, action_one, ← map_pow]
  rfl

theorem fifth_s : s ^ 5 = 1 := by
  rw [s, ← map_pow, fifth, map_one]

/-- Images of the two generators in normal form. -/
def images : Fin sample.gens → Model := ![s * t ^ 2, t]

theorem image_rel (r : FreeGroup (Fin sample.gens)) (hr : r ∈ sample.relSet) :
    FreeGroup.lift images r = 1 := by
  apply (satisfies images).mpr _ _ hr
  rw [criterion]
  change t⁻¹ * (s * t ^ 2 * (t ^ 2)⁻¹) * t = (s * t ^ 2 * (t ^ 2)⁻¹) ^ 2 ∧
    (s * t ^ 2 * (t ^ 2)⁻¹) ^ 5 = 1
  rw [mul_inv_cancel_right]
  exact ⟨conj_s, fifth_s⟩

/-- Evaluation in the semidirect product. -/
def toModel : sample.Group →* Model := PresentedGroup.toGroup (f := images) image_rel

theorem toModel_a : toModel a = s * t ^ 2 :=
  PresentedGroup.toGroup.of (x := (0 : Fin sample.gens)) image_rel
theorem toModel_b : toModel b = t :=
  PresentedGroup.toGroup.of (x := (1 : Fin sample.gens)) image_rel

theorem toModel_x : toModel x = s := by
  rw [x, map_mul, map_inv, map_pow, toModel_b, toModel_a, mul_inv_cancel_right]

theorem x_ne : x ≠ 1 := by
  intro he
  have h := toModel_x
  rw [he, map_one] at h
  have hn : (1 : ZMod 5) ≠ 0 := by decide
  exact hn (congrArg (fun z : Model ↦ z.left.toAdd) h.symm)

/-- The element represented by aB² has exact order five. -/
theorem order_x : orderOf x = 5 := by
  have : Fact (Nat.Prime 5) := ⟨by decide⟩
  exact orderOf_eq_prime relations.2 x_ne

private theorem pow_mod (n : ℕ) : x ^ (n % 5) = x ^ n := by
  have he := Nat.mod_add_div n 5
  calc
    _ = x ^ (n % 5 + 5 * (n / 5)) := by rw [pow_add, pow_mul, relations.2, one_pow, mul_one]
    _ = _ := congrArg (fun m : ℕ ↦ x ^ m) he

/-- Normal form in the presented group. -/
def fromModel (z : Model) : sample.Group := x ^ z.left.toAdd.val * b ^ z.right.toAdd

theorem fromModel_one : fromModel 1 = 1 := by
  rw [fromModel, one_left, one_right, toAdd_one, toAdd_one, ZMod.val_zero, pow_zero, zpow_zero,
    one_mul]

theorem fromModel_s (z : Model) : fromModel (s * z) = x * fromModel z := by
  rw [fromModel, fromModel, s, mul_left, left_inl, right_inl, map_one action,
    mul_right, right_inl, one_mul]
  change x ^ ((1 : ZMod 5) + z.left.toAdd).val * b ^ z.right.toAdd = _
  rw [ZMod.val_add, show (1 : ZMod 5).val = 1 by decide, pow_mod, pow_add, pow_one, mul_assoc]

theorem fromModel_t (z : Model) : fromModel (t * z) = b * fromModel z := by
  rw [fromModel, fromModel, t, mul_left, left_inr, right_inr, one_mul, action_one, mul_right,
    right_inr, toAdd_mul, toAdd_ofAdd, zpow_add, zpow_one]
  change x ^ ((z.left ^ 3).toAdd).val * _ = _
  rw [toAdd_pow, nsmul_eq_mul, ZMod.val_mul,
    show ((3 : ℕ) : ZMod 5).val = 3 by decide, pow_mod, pow_mul, ← conj_x, conj_pow]
  group

theorem right_inv (z : Model) : toModel (fromModel z) = z := by
  have h₁ : (Multiplicative.ofAdd (1 : ZMod 5)) ^ z.left.toAdd.val = z.left := by
    apply Multiplicative.toAdd.injective
    rw [toAdd_pow, toAdd_ofAdd, nsmul_eq_mul, mul_one, ZMod.natCast_zmod_val]
  have h₂ : (Multiplicative.ofAdd (1 : ℤ)) ^ z.right.toAdd = z.right := by
    apply Multiplicative.toAdd.injective
    rw [toAdd_zpow, toAdd_ofAdd, zsmul_eq_mul, mul_one, Int.cast_id]
  rw [fromModel, map_mul, map_pow, map_zpow, toModel_x, toModel_b, s, t, ← map_pow,
    ← map_zpow, h₁, h₂, inl_left_mul_inr_right]

private def Acts (u : sample.Group) : Prop :=
  ∀ z : Model, fromModel (toModel u * z) = u * fromModel z

private theorem Acts.mul {u v : sample.Group} (hu : Acts u) (hv : Acts v) : Acts (u * v) := by
  intro z
  rw [map_mul, mul_assoc, hu, hv, mul_assoc]

private theorem Acts.inv {u : sample.Group} (hu : Acts u) : Acts u⁻¹ := by
  intro z
  rw [map_inv, eq_inv_mul_iff_mul_eq, ← hu, mul_inv_cancel_left]

private theorem acts_all (u : sample.Group) : Acts u := by
  have hb : Acts b := fun z ↦ by rw [toModel_b, fromModel_t]
  have ha : Acts a := by
    have hx : Acts x := fun z ↦ by rw [toModel_x, fromModel_s]
    have he := hx.mul (hb.mul hb)
    rwa [x, ← pow_two, inv_mul_cancel_right] at he
  obtain ⟨w, rfl⟩ := (presents sample).onto u
  induction w with
  | one =>
    rw [map_one]
    exact fun z ↦ by rw [map_one, one_mul, one_mul]
  | of i =>
    rw [FreeGroup.lift_apply_of]
    have hi : i = 0 ∨ i = 1 := by
      have hi : i.val < 2 := i.isLt
      have h₀ : (0 : Fin sample.gens).val = 0 := rfl
      have h₁ : (1 : Fin sample.gens).val = 1 := rfl
      omega
    rcases hi with rfl | rfl
    · exact ha
    · exact hb
  | inv_of i hi =>
    rw [map_inv]
    exact hi.inv
  | mul u v hu hv =>
    rw [map_mul]
    exact hu.mul hv

theorem left_inv (u : sample.Group) : fromModel (toModel u) = u := by
  have h := acts_all u 1
  rwa [mul_one, fromModel_one, mul_one] at h

/-- The presented group is a cyclic group of order five extended by an
infinite cyclic group acting by cubing. -/
def equivalence : sample.Group ≃* Model :=
  { toModel with
    invFun := fromModel
    left_inv := left_inv
    right_inv := right_inv }

/-- The second generator has infinite order. -/
theorem infinite_order_b : ¬ IsOfFinOrder b := by
  intro h
  obtain ⟨n, hn, he⟩ := isOfFinOrder_iff_pow_eq_one.mp h
  have hm := congrArg toModel he
  rw [map_pow, toModel_b, map_one, t, ← map_pow] at hm
  have hg := congrArg (fun z : Model ↦ z.right.toAdd) hm
  change ((Multiplicative.ofAdd (1 : ℤ)) ^ n).toAdd = 0 at hg
  rw [toAdd_pow, toAdd_ofAdd, nsmul_eq_mul, mul_one] at hg
  omega

theorem infinite : Infinite sample.Group :=
  ⟨fun _ ↦ infinite_order_b (isOfFinOrder_of_finite _)⟩

theorem nonabelian : ¬ ∀ g h : sample.Group, g * h = h * g := by
  intro h
  have he := relations.1
  rw [mul_assoc, h x b, inv_mul_cancel_left, pow_two] at he
  exact x_ne (mul_eq_left.mp he.symm)

theorem not_torsionFree : ¬ TorsionFree sample.Group :=
  fun h ↦ x_ne (h x 5 (by decide) relations.2)

open FinitePoset Pi1Cert

variable {X : Type*} [TopologicalSpace X] [PathConnectedSpace X] {x₀ : X}
    (e : FundamentalGroup X x₀ ≃* sample.Group)

include e

theorem group_coordinates :
    ¬ TorsionFreeFundamentalGroupSpace X ∧ ¬ FiniteFundamentalGroupSpace X ∧
    ¬ AbelianFundamentalGroupSpace X ∧ ¬ SimplyConnectedSpace X := by
  rw [torsionFreeFundamentalGroupSpace_iff_of_mulEquiv e,
    finiteFundamentalGroupSpace_iff_of_mulEquiv e, abelianFundamentalGroupSpace_iff_of_mulEquiv e,
    simplyConnectedSpace_iff_of_mulEquiv e]
  exact ⟨not_torsionFree, infinite.not_finite, nonabelian,
    fun _ ↦ infinite.not_finite inferInstance⟩

theorem not_aspherical [Finite X] [T0Space X] : ¬ AsphericalSpace X :=
  fun _ ↦ (group_coordinates e).1 torsionFreeFundamentalGroupSpace_of_aspherical

end Cyclic

end TopologyByExample.PresentationPairs
