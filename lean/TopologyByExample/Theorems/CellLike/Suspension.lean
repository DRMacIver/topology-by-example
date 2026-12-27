/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.BasedValues
public import TopologyByExample.Theorems.CellLike.DownGenerator

/-!
# Shifting reduced cohomology by one degree

Express the suspension isomorphism by its graph, with zero
paired to zero at the bottom. This makes it possible to use
a connecting morphism without fixing representatives. The
graph pairs reduced realizations of a free system with reduced
realizations of the looped system.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Generators

/-- The graph of a degree shift compatible with the square operations. -/
structure Suspension (X Y : SSet.{0}) where
  /-- Pairs classes in degrees n and n+1. -/
  rel : ℕ → H X → H Y → Prop
  zero : ∀ n, rel n 0 0
  add : ∀ {n x y x' y'}, rel n x y → rel n x' y' → rel n (x + x') (y + y')
  left : ∀ {n x x' y}, rel n x y → rel n x' y → x = x'
  right : ∀ {n x y y'}, rel n x y → rel n x y' → y = y'
  target : ∀ n x, Pure n x.val → (n = 0 → x = 0) →
    ∃ y, Pure (n + 1) y.val ∧ rel n x y
  source : ∀ n y, Pure (n + 1) y.val →
    ∃ x, Pure n x.val ∧ (n = 0 → x = 0) ∧ rel n x y
  natural : ∀ {p q} (a : SqOp (p + 1) (q + 1)) {x y},
    rel p x y → rel q ((SqOp.loop a).run x) (a.run y)

namespace Suspension

variable {X Y : SSet.{0}} {P Q : Generators} {p q : ℕ}
  (T : Suspension X Y) {A : P.loop.Values X} {B : P.Values Y}

set_option maxRecDepth 4096 in
private theorem run_down (a : SqOp (p + 1) (q + 1)) (x : H X) :
    (SqOp.down (Nat.succ_pos p) a).run x = (SqOp.loop a).run x := rfl

theorem descend (hp : 0 < p) (a : SqOp p (q + 1)) {x y}
    (h : T.rel (p - 1) x y) : T.rel q ((SqOp.down hp a).run x) (a.run y) := by
  cases p with
  | zero => omega
  | succ p =>
    rw [Nat.succ_sub_one] at h
    rw [run_down]
    exact T.natural a h

/-- Compatibility in all positive degrees. -/
def Pair (A : P.loop.Values X) (B : P.Values Y) : Prop :=
  ∀ n x, T.rel n (A.val n (P.down n x)) (B.val (n + 1) x)

theorem gen_image (hb : B.Based)
    (h : ∀ j : P.loop.I, T.rel (P.loop.deg j) (A.gen.val j) (B.gen.val j.val))
    (i : P.I) (a : SqOp (P.deg i) (q + 1)) :
    T.rel q (A.val q (P.down q (P.apply a (P.gen i)))) (B.val _ (P.apply a (P.gen i))) := by
  have he : B.val (P.deg i) (P.gen i) = B.gen.val i := rfl
  rw [B.natural, he]
  by_cases hi : 0 < P.deg i
  · have hu : A.val (P.deg i - 1) (P.loop.gen (retain i hi)) = A.gen.val (retain i hi) := rfl
    rw [down_gen i hi, A.natural, hu]
    exact T.descend hi a (h (retain i hi))
  · have hz : P.deg i = 0 := Nat.eq_zero_of_not_pos hi
    have ha : a = 0 := by
      generalize P.deg i = n at a hz
      subst n
      exact a.zero_left (Nat.succ_pos _)
    rw [hb.generator i hz, map_zero, ha, apply_zero, map_zero, map_zero]
    exact T.zero _

theorem of_generators (hb : B.Based)
    (h : ∀ j : P.loop.I, T.rel (P.loop.deg j) (A.gen.val j) (B.gen.val j.val)) :
    T.Pair A B := by
  classical
  intro n x
  rw [← expansion x]
  induction P.active (n + 1) using Finset.induction_on with
  | empty => rw [Finset.sum_empty, map_zero, map_zero, map_zero]; exact T.zero _
  | insert i s hi ih =>
    rw [Finset.sum_insert hi, map_add, map_add, map_add]
    exact T.add (T.gen_image hb h i (x i)) ih

end Suspension

end TopologyByExample.CellLike
