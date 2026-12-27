/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.GeneratorMap
public import TopologyByExample.Theorems.CellLike.LoopKernel

/-!
# Looping a free module

Discard the generators in degree zero and lower all other
degrees by one. The resulting free system is a quotient of the
shifted components, computed by looping the operations in each
coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace SqOp

variable {p q r : ℕ}

/-- Loop at an arbitrary positive input degree. -/
def down (hp : 0 < p) : SqOp p (q + 1) →ₗ[F] SqOp (p - 1) q := by
  cases p with
  | zero => omega
  | succ p => exact loop

theorem down_succ (p q : ℕ) :
    down (q := q) (Nat.succ_pos p) = @loop p q := rfl

theorem down_surjective (hp : 0 < p) (q : ℕ) : Surjective (down (q := q) hp) := by
  cases p with
  | zero => omega
  | succ p => exact loop_surjective p q

theorem down_comp (hp : 0 < p) (a : SqOp (q + 1) (r + 1)) (b : SqOp p (q + 1)) :
    down hp (a.comp b) = (loop a).comp (down hp b) := by
  cases p with
  | zero => omega
  | succ p => exact loop_comp a b

theorem down_even (hp : 0 < p) {a : SqOp p (q + 1 + q + 1)} (h : down hp a = 0) :
    ∃ b : SqOp p (q + 1), (top (q + 1)).comp b = a := by
  cases p with
  | zero => omega
  | succ p => exact (loop_even p q).mp h

theorem down_odd (hp : 0 < p) {a : SqOp p (q + q + 1)} (h : down hp a = 0) : a = 0 := by
  cases p with
  | zero => omega
  | succ p =>
    apply loop_odd p q
    rw [map_zero]
    exact h

end SqOp

namespace Generators

variable {P : Generators} {p q : ℕ}

/-- Generators remaining after looping. -/
abbrev loop (P : Generators) : Generators where
  I := {i : P.I // 0 < P.deg i}
  deg i := P.deg i.val - 1
  finite n := by
    let _ := P.finite (n + 1)
    exact Finite.of_injective
      (fun i ↦ (⟨i.val.val, by
        have hi : P.deg i.val.val - 1 ≤ n := i.property
        omega⟩ : {i // P.deg i ≤ n + 1}))
      fun _ _ h ↦ Subtype.ext (Subtype.ext (congrArg
        (fun i : {i // P.deg i ≤ n + 1} ↦ i.val) h))

theorem loop_deg (i : P.loop.I) : P.loop.deg i + 1 = P.deg i.val :=
  Nat.sub_add_cancel i.property

/-- The projection onto the looped system. -/
def down (P : Generators) (p : ℕ) : P.V (p + 1) →ₗ[F] P.loop.V p where
  toFun x i := SqOp.down i.property (x i.val)
  map_add' x y := funext fun i ↦ map_add (SqOp.down i.property) (x i.val) (y i.val)
  map_smul' c x := funext fun i ↦ map_smul (SqOp.down i.property) c (x i.val)

theorem down_at (x : P.V (p + 1)) (i : P.loop.I) :
    P.down p x i = SqOp.down i.property (x i.val) := rfl

theorem down_apply (a : SqOp (p + 1) (q + 1)) (x : P.V (p + 1)) :
    P.down q (P.apply a x) = P.loop.apply (SqOp.loop a) (P.down p x) := by
  funext i
  rw [down_at, apply_def, apply_def, down_at, SqOp.down_comp]

theorem down_surjective (P : Generators) (p : ℕ) : Surjective (P.down p) := by
  intro y
  have h (i : P.I) (hi : 0 < P.deg i) :
      ∃ x, SqOp.down hi x = y ⟨i, hi⟩ := SqOp.down_surjective hi p _
  choose x hx using h
  refine ⟨fun i ↦ if hi : 0 < P.deg i then x i hi else 0, ?_⟩
  funext i
  rw [down_at, dite_eq_left i.property]
  exact hx _ _

end Generators

end TopologyByExample.CellLike
