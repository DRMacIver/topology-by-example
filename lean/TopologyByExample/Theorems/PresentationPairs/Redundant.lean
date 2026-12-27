/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PresentationAsphericity.Examples
public import TopologyByExample.Theorems.PresentationConsequences.Single
import Mathlib.Tactic.Group

/-!
# A free group hidden in a pair of relations

The relators AbCbCbCA and AAbCabCAbC reduce to a power equality and a
commutator. This identifies the group as free of rank two and excludes
asphericity for the matched Euler characteristic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function TopologyByExample.GroupCert

namespace TopologyByExample.PresentationPairs

namespace Redundant

open PresentationHomology Examples

/-- The two-relator pair tested by shortening and Nielsen moves. -/
def sample : Pres :=
  ⟨3, [[1, 2, 5, 2, 5, 2, 5, 1], [1, 1, 2, 5, 0, 2, 5, 1, 2, 5]]⟩

local instance : NeZero sample.gens := ⟨by decide⟩
local instance : NeZero sample.rels.length := ⟨by decide⟩

section Relations

variable {H : Type*} [Group H]

private theorem first (f : Fin sample.gens → H) :
    let x := f 1 * (f 2)⁻¹
    FreeGroup.lift f (rel sample 0) = (f 0)⁻¹ * x ^ 3 * (f 0)⁻¹ := by
  let a := FreeGroup.of (0 : Fin sample.gens)
  let x := FreeGroup.of (1 : Fin sample.gens) * (FreeGroup.of 2)⁻¹
  have hw : rel sample 0 = a⁻¹ * (x * x * x) * a⁻¹ := rfl
  simp only [hw, a, x, map_mul, map_inv, FreeGroup.lift_apply_of, pow_succ, pow_zero, one_mul]

private theorem second (f : Fin sample.gens → H) :
    let x := f 1 * (f 2)⁻¹
    FreeGroup.lift f (rel sample 1) =
      ((f 0) ^ 2)⁻¹ * x * (f 0 * x * (f 0)⁻¹) * x := by
  let a := FreeGroup.of (0 : Fin sample.gens)
  let x := FreeGroup.of (1 : Fin sample.gens) * (FreeGroup.of 2)⁻¹
  have hw : rel sample 1 = a⁻¹ * a⁻¹ * x * (a * x * a⁻¹) * x := rfl
  simp only [hw, a, x, map_mul, map_inv, FreeGroup.lift_apply_of, pow_two, mul_inv_rev]

private theorem criterion (f : Fin sample.gens → H) :
    let a := f 0
    let x := f 1 * (f 2)⁻¹
    (FreeGroup.lift f (rel sample 0) = 1 ∧ FreeGroup.lift f (rel sample 1) = 1) ↔
      x ^ 3 = a ^ 2 ∧ Commute a x := by
  let a := f 0
  let x := f 1 * (f 2)⁻¹
  dsimp only
  rw [first, second, mul_inv_eq_one, inv_mul_eq_iff_eq_mul, ← pow_two]
  refine and_congr_right fun h ↦ ?_
  rw [← h]
  change (x ^ 3)⁻¹ * x * (a * x * a⁻¹) * x = 1 ↔ Commute a x
  have he : (x ^ 3)⁻¹ * x * (a * x * a⁻¹) * x = x⁻¹ * (x⁻¹ * (a * x * a⁻¹)) * x := by
    group
  rw [he, mul_assoc x⁻¹, inv_mul_eq_iff_eq_mul, mul_one, mul_eq_right,
    inv_mul_eq_one, eq_comm, mul_inv_eq_iff_eq_mul]
  exact Iff.rfl

end Relations

/-- The generator a. -/
abbrev a := gen sample 0
/-- The generator b. -/
abbrev b := gen sample 1
/-- The generator c. -/
abbrev c := gen sample 2
/-- The element bc⁻¹. -/
def x := b * c⁻¹
/-- A first free generator. -/
def t := a * x⁻¹

theorem relations : x ^ 3 = a ^ 2 ∧ Commute a x :=
  (criterion (gen sample)).mp ⟨(presents sample).rel 0, (presents sample).rel 1⟩

theorem t_sq : t ^ 2 = x := by
  rw [t, relations.2.inv_right.mul_pow, ← relations.1]
  group

theorem t_cube : t ^ 3 = a := by
  rw [show 3 = 1 + 2 from rfl, pow_add, pow_one, t_sq, t, inv_mul_cancel_right]

/-- Free basis element corresponding to t. -/
def u := FreeGroup.of false
/-- Free basis element corresponding to c. -/
def v := FreeGroup.of true

/-- Images of the generators. -/
def images : Fin sample.gens → FreeGroup Bool := ![u ^ 3, u ^ 2 * v, v]

theorem image_rel (r : FreeGroup (Fin sample.gens)) (hr : r ∈ sample.relSet) :
    FreeGroup.lift images r = 1 := by
  have h : FreeGroup.lift images (rel sample 0) = 1 ∧
      FreeGroup.lift images (rel sample 1) = 1 := by
    apply (criterion images).mpr
    change (u ^ 2 * v * v⁻¹) ^ 3 = (u ^ 3) ^ 2 ∧ Commute (u ^ 3) (u ^ 2 * v * v⁻¹)
    rw [mul_inv_cancel_right, ← pow_mul, ← pow_mul]
    exact ⟨rfl, (Commute.refl u).pow_pow _ _⟩
  obtain ⟨L, hL, rfl⟩ := hr
  change L ∈ [[1, 2, 5, 2, 5, 2, 5, 1], [1, 1, 2, 5, 0, 2, 5, 1, 2, 5]] at hL
  rcases List.mem_cons.mp hL with rfl | hL
  · exact h.1
  · rw [List.mem_singleton.mp hL]
    exact h.2

/-- Evaluate in the free group on two symbols. -/
def toFree : sample.Group →* FreeGroup Bool := PresentedGroup.toGroup (f := images) image_rel

/-- Send the two free symbols to t and c. -/
def fromFree : FreeGroup Bool →* sample.Group :=
  FreeGroup.lift (fun i : Bool ↦ if i then c else t)

theorem toFree_a : toFree a = u ^ 3 :=
  PresentedGroup.toGroup.of (x := (0 : Fin sample.gens)) image_rel

theorem toFree_b : toFree b = u ^ 2 * v :=
  PresentedGroup.toGroup.of (x := (1 : Fin sample.gens)) image_rel

theorem toFree_c : toFree c = v :=
  PresentedGroup.toGroup.of (x := (2 : Fin sample.gens)) image_rel

theorem toFree_t : toFree t = u := by
  rw [t, x, map_mul, map_inv, map_mul, map_inv, toFree_a, toFree_b, toFree_c]
  group

theorem fromFree_u : fromFree u = t := FreeGroup.lift_apply_of
theorem fromFree_v : fromFree v = c := FreeGroup.lift_apply_of

theorem left_inv : LeftInverse fromFree toFree := by
  suffices h : fromFree.comp toFree = MonoidHom.id sample.Group from fun y ↦
    DFunLike.congr_fun h y
  apply PresentedGroup.ext
  intro i
  have hi : i = 0 ∨ i = 1 ∨ i = 2 := by
    have hi : i.val < 3 := i.isLt
    have h₀ : (0 : Fin sample.gens).val = 0 := rfl
    have h₁ : (1 : Fin sample.gens).val = 1 := rfl
    have h₂ : (2 : Fin sample.gens).val = 2 := rfl
    omega
  rcases hi with rfl | rfl | rfl
  · change fromFree (toFree a) = a
    rw [toFree_a, map_pow, fromFree_u, t_cube]
  · change fromFree (toFree b) = b
    rw [toFree_b, map_mul, map_pow, fromFree_u, fromFree_v, t_sq, x, inv_mul_cancel_right]
  · change fromFree (toFree c) = c
    rw [toFree_c, fromFree_v]

theorem right_inv : RightInverse fromFree toFree := by
  suffices h : toFree.comp fromFree = MonoidHom.id (FreeGroup Bool) from fun y ↦
    DFunLike.congr_fun h y
  apply FreeGroup.ext_hom
  intro i
  cases i
  · change toFree (fromFree u) = u
    rw [fromFree_u, toFree_t]
  · change toFree (fromFree v) = v
    rw [fromFree_v, toFree_c]

/-- The original three-generator presentation gives the free group of rank two. -/
def equivalence : sample.Group ≃* FreeGroup Bool :=
  { toFree with
    invFun := fromFree
    left_inv := left_inv
    right_inv := right_inv }

theorem torsionFree : TorsionFree sample.Group :=
  TorsionFree.of_mulEquiv equivalence (torsionFree_freeGroup _)

open FiniteT0 FinitePoset Pi1Cert

variable {X : Type} [TopologicalSpace X] [PathConnectedSpace X] {x₀ : X}
    (e : FundamentalGroup X x₀ ≃* sample.Group)

include e

theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace X :=
  (torsionFreeFundamentalGroupSpace_iff_of_mulEquiv e).mpr torsionFree

/-- Euler number zero, the number supplied by this presentation, excludes
asphericity even without a dimension assumption. -/
theorem not_aspherical [Finite X] [T0Space X] (h : eulerNumber X = 0) :
    ¬ AsphericalSpace X := by
  intro _
  have he := euler_free (e.trans equivalence)
  rw [h, show Nat.card Bool = 2 by simp] at he
  omega

end Redundant

end TopologyByExample.PresentationPairs
