/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Duality
import Mathlib.Tactic.Abel

/-!
# Integral lifting of potentials with periods

Invariant differences on the product of the chamber graphs give
a period homomorphism on the acting group. If this character lifts
to the integers, lift the potential on orbit representatives and
extend it using the integral periods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

/-- Every character with values modulo a natural number lifts integrally. -/
def LiftsPeriods (G : Type) [Group G] : Prop :=
  ∀ (m : ℕ) (c : G →* Multiplicative (ZMod m)), ∃ l : G →* Multiplicative ℤ,
    ∀ g, ((l g).toAdd : ZMod m) = (c g).toAdd

variable {G S : Type} [Group G] {m : ℕ}

theorem lift_periods [MulAction G S] [IsCancelSMul G S] (lift : LiftsPeriods G)
    (p : S → ZMod m) (c : G →* Multiplicative (ZMod m))
    (h : ∀ g x, p (g • x) - p x = (c g).toAdd) :
    ∃ P : S → ℤ, (∀ x, (P x : ZMod m) = p x) ∧
      ∀ (g : G) x y, P (g • x) - P (g • y) = P x - P y := by
  obtain ⟨l, hl⟩ := lift m c
  choose v hv using fun z : Orbits G S ↦ ZMod.intCast_surjective (p z.out)
  choose r hr using fun x : S ↦ (orbitOf_eq G x (orbitOf G x).out).mp (Quotient.out_eq _).symm
  have eq (g : G) (x : S) : orbitOf G (g • x) = orbitOf G x :=
    (orbitOf_eq G _ _).mpr ⟨g, rfl⟩
  have mul (g : G) (x : S) : r (g • x) = g * r x := by
    apply orbit_injective G (orbitOf G x).out
    exact ((congrArg (r (g • x) • ·) (congrArg Quotient.out (eq g x).symm)).trans
      (hr (g • x))).trans (by simp only [mul_smul, hr])
  refine ⟨fun x ↦ v (orbitOf G x) + (l (r x)).toAdd, fun x ↦ ?_, fun g x y ↦ ?_⟩
  · rw [Int.cast_add, hv, hl, ← h (r x) (orbitOf G x).out, hr, add_sub_cancel]
  · simp only [eq, mul, map_mul, toAdd_mul]
    abel

namespace Diagram

variable {t u : Signature} (R : Diagram t u G)

theorem periods (p : t.W → u.W → ZMod m)
    (h : ∀ g x y i, p ((R.a g).val * x) ((R.b g).val * y) -
      p ((R.a g).val * (x * t.s i)) ((R.b g).val * y) = p x y - p (x * t.s i) y)
    (k : ∀ g x y j, p ((R.a g).val * x) ((R.b g).val * y) -
      p ((R.a g).val * x) ((R.b g).val * (y * u.s j)) = p x y - p x (y * u.s j)) :
    ∃ c : G →* Multiplicative (ZMod m), ∀ g x y,
      p ((R.a g).val * x) ((R.b g).val * y) - p x y = (c g).toAdd := by
  let d (g : G) (x : t.W) (y : u.W) := p ((R.a g).val * x) ((R.b g).val * y) - p x y
  have lemma' {a b c d : ZMod m} (h : a - b = c - d) : b - d = a - c := by
    rw [sub_eq_iff_eq_add.mp h]
    abel
  have shift (g : G) (x y) : d g x y = p (R.a g).val (R.b g).val - p 1 1 := by
    have l : d g x y = d g 1 y := by
      induction x using t.matrix.toCoxeterSystem.simple_induction_right with
      | one => rfl
      | mul_simple_right x i ih => exact (lemma' (h g x y i)).trans ih
    rw [l]
    clear l
    induction y using u.matrix.toCoxeterSystem.simple_induction_right with
    | one => simp only [d, mul_one]
    | mul_simple_right y j ih => exact (lemma' (k g 1 y j)).trans ih
  refine ⟨{ toFun := fun g ↦ Multiplicative.ofAdd (p (R.a g).val (R.b g).val - p 1 1)
            map_one' := by simp
            map_mul' := ?_ }, shift⟩
  intro g b
  apply Multiplicative.toAdd.injective
  simp only [toAdd_mul, toAdd_ofAdd, map_mul, Subgroup.coe_mul]
  rw [← shift g (R.a b).val (R.b b).val]
  exact (sub_add_sub_cancel _ _ _).symm

end Diagram

end TopologyByExample.TriangleGroups.Dual
