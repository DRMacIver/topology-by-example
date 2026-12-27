/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Frechet.Tower
public import Mathlib.Topology.MetricSpace.Pseudo.Pi
public import Mathlib.Data.Fin.Tuple.Basic

/-!
# Finite products in a tower

Use a finite prefix of the product down to level zero. Appending a
factor is a homeomorphism whose first projection forgets the new term.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach.Frechet


universe u v w z

/-- Coordinates from zero through n, including both endpoints. -/
abbrev Block (Y : ℕ → Type*) (n : ℕ) := ∀ i : Fin (n + 1), Y i

namespace Block

variable {Y : ℕ → Type*} [∀ i, MetricSpace (Y i)]

/-- Restrict an element of the product to its first n+1 coordinates. -/
def take (n : ℕ) (y : ∀ i, Y i) : Block Y n := fun i ↦ y i

theorem continuous_take (n : ℕ) : Continuous (take (Y := Y) n) :=
  continuous_pi fun _ ↦ continuous_apply _

/-- Forget the final coordinate. -/
def drop (n : ℕ) (y : Block Y (n + 1)) : Block Y n := fun i ↦ y i.castSucc

/-- Append a coordinate. -/
def append (n : ℕ) : Block Y n × Y (n + 1) ≃ₜ Block Y (n + 1) where
  toEquiv := (Equiv.prodComm _ _).trans (Fin.snocEquiv fun i : Fin (n + 2) ↦ Y i)
  continuous_toFun := by
    apply continuous_pi
    refine Fin.lastCases ?_ (fun i ↦ ?_)
    · simpa [Equiv.trans_apply, Fin.snoc_last] using
        (continuous_snd : Continuous (@Prod.snd (Block Y n) (Y (n + 1))))
    · simpa [Function.comp_def, Equiv.trans_apply, Fin.snoc_castSucc] using
        (continuous_apply i).comp (continuous_fst :
          Continuous (@Prod.fst (Block Y n) (Y (n + 1))))
  continuous_invFun := (continuous_pi fun i ↦ continuous_apply i.castSucc).prodMk
    (continuous_apply (Fin.last _))

theorem drop_append (n : ℕ) (y : Block Y n × Y (n + 1)) :
    drop n (append n y) = y.1 :=
  congrArg Prod.fst ((append n).symm_apply_apply y)

theorem append_take (n : ℕ) (y : ∀ i, Y i) :
    append n (take n y, y (n + 1)) = take (n + 1) y :=
  (append (Y := Y) n).apply_symm_apply (take (n + 1) y)

/-- Finish a finite tuple by zeroes in all later coordinates. -/
def fill [∀ i, Zero (Y i)] (n : ℕ) (y : Block Y n) : ∀ i, Y i :=
  fun i ↦ if h : i ≤ n then y ⟨i, Nat.lt_succ_of_le h⟩ else 0

variable [∀ i, Zero (Y i)]

theorem continuous_fill (n : ℕ) : Continuous (fill (Y := Y) n) := by
  refine continuous_pi fun i ↦ ?_
  by_cases h : i ≤ n
  · simpa [fill, h] using (continuous_apply (A := fun j : Fin (n + 1) ↦ Y j)
      (⟨i, Nat.lt_succ_of_le h⟩ : Fin (n + 1)))
  simp [fill, h, continuous_const]

omit [∀ i, MetricSpace (Y i)] in
theorem fill_apply {i n : ℕ} (hi : i ≤ n) (y : Block Y n) :
    fill n y i = y ⟨i, Nat.lt_succ_of_le hi⟩ := by simp [fill, hi]

omit [∀ i, MetricSpace (Y i)] in
theorem take_fill (n : ℕ) (y : Block Y n) : take n (fill n y) = y :=
  funext fun i ↦ fill_apply (Nat.le_of_lt_succ i.isLt) y

end Block

end TopologyByExample.Banach.Frechet
