/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Extension.Column
public import TopologyByExample.Theorems.TriangleGroups.Dual.Translation

/-!
# A free diagonal action on the enlarged basis

Use a homomorphism to the base group and an action on the last
plane. Freeness amounts to the absence of corner stabilizers
in the kernel of the first homomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Extension

open OrbitLefschetz Product

variable {G : Type} [Group G] (R : Resolution G)

/-- The action in a degree preceding the original resolution. -/
@[instance_reducible] def voidAction : MulAction G Empty where
  smul _ x := x
  one_smul _ := rfl
  mul_smul _ _ _ := rfl

instance shiftAction : ∀ n, MulAction G (H R n)
  | 0 => voidAction
  | 1 => voidAction
  | n + 2 => R.act n

instance shiftFree (n) : IsCancelSMul G (H R n) := by
  match n with
  | 0 =>
    let _ := shiftAction R 0
    exact isCancelSMul_iff_eq_one_of_smul_eq.mpr (fun _ x ↦ Empty.elim x)
  | 1 =>
    let _ := shiftAction R 1
    exact isCancelSMul_iff_eq_one_of_smul_eq.mpr (fun _ x ↦ Empty.elim x)
  | n + 2 => exact R.free n

theorem horizontal_equiv (n) (g : G) (z) :
    horizontal R n (push (g • ·) z) = push (g • ·) (horizontal R n z) := by
  match n with
  | 0 => exact (map_zero _).symm
  | 1 => exact (map_zero _).symm
  | k + 2 =>
    have h := R.equiv k g z
    rw [translate_eq_push, translate_eq_push] at h
    exact h

variable {T : Type} [Group T] {t : Signature} (p : T →* G) (q : T →* t.D)

/-- Simultaneous translation on the product basis. -/
def moveBy (n) (g : T) : B R t n → B R t n :=
  Sum.map (Prod.map (p g • ·) (tr₀ (q g)))
    (Sum.map (Prod.map (p g • ·) (tr₁ (q g))) (Prod.map (p g • ·) (tr₂ (q g))))

/-- The action of the two projections on the product basis. -/
@[instance_reducible] def diagonal (n) : MulAction T (B R t n) where
  smul := moveBy R p q n
  one_smul x := by
    change moveBy R p q n 1 x = _
    rcases x with x | x | x <;> simp [moveBy, Prod.map]
  mul_smul g h x := by
    change moveBy R p q n (g * h) x = moveBy R p q n g (moveBy R p q n h x)
    rcases x with x | x | x <;> simp [moveBy, Prod.map, mul_smul]

theorem free (h : ∀ g, p g = 1 → AtCorner (q g) → g = 1) (n) :
    letI := diagonal R p q n
    IsCancelSMul T (B R t n) := by
  let _ := diagonal R p q n
  apply isCancelSMul_iff_eq_one_of_smul_eq.mpr
  intro g x hx
  change moveBy R p q n g x = x at hx
  have first {j} {a : H R j} (ha : p g • a = a) : p g = 1 :=
    isCancelSMul_iff_eq_one_of_smul_eq.mp inferInstance _ _ ha
  rcases x with x | x | x
  · exact h g (first (congrArg Prod.fst (Sum.inl.inj hx)))
      (tr₀_fixed (congrArg Prod.snd (Sum.inl.inj hx)))
  · exact h g (first (congrArg Prod.fst (Sum.inl.inj (Sum.inr.inj hx))))
      (tr₁_fixed (congrArg Prod.snd (Sum.inl.inj (Sum.inr.inj hx))))
  exact h g (first (congrArg Prod.fst (Sum.inr.inj (Sum.inr.inj hx))))
    (tr₂_fixed (congrArg Prod.snd (Sum.inr.inj (Sum.inr.inj hx))))

end TopologyByExample.TriangleGroups.Dual.Extension
