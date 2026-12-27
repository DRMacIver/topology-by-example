/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.SimplicialSet.Simplices
public import Mathlib.AlgebraicTopology.SimplicialSet.Degenerate
public import Mathlib.Algebra.CharP.Two
public import Mathlib.Data.ZMod.Basic
public import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# Mod two cochains on simplicial sets

Work on the product over all degrees. A homogeneous cochain is simply one supported
on simplices of the specified dimension. Using this convention also for mixed
products keeps all identities between operations free of degree transports.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

/-- The coefficient field. -/
abbrev F := ZMod 2

/-- An arbitrary mod two cochain. -/
abbrev Co (X : SSet.{0}) := X.S → F

variable {X Y Z : SSet.{0}} {n : ℕ}

/-- Support in one degree. -/
def Pure (n : ℕ) (c : Co X) : Prop := ∀ x : X.S, x.dim ≠ n → c x = 0

/-- Vanishing on every degenerate simplex. -/
def Nrm (c : Co X) : Prop :=
  ∀ x : X.S, x.simplex ∈ X.degenerate x.dim → c x = 0

/-- Pullback by a simplicial map. -/
def pull (f : X ⟶ Y) : Co Y →ₗ[F] Co X where
  toFun c x := c (x.map f)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

@[simp] theorem pull_mk (f : X ⟶ Y) (c : Co Y) (x : X _⦋n⦌) :
    pull f c (.mk x) = c (.mk (f.app _ x)) := rfl

@[simp] theorem pull_id (c : Co X) : pull (𝟙 X) c = c := rfl

theorem pull_comp (f : X ⟶ Y) (g : Y ⟶ Z) (c : Co Z) :
    pull (f ≫ g) c = pull f (pull g c) := rfl

theorem Pure.pull {c : Co Y} (h : Pure n c) (f : X ⟶ Y) : Pure n (pull f c) :=
  fun x hx ↦ h (x.map f) hx

theorem Nrm.pull {c : Co Y} (h : Nrm c) (f : X ⟶ Y) : Nrm (pull f c) := by
  rintro x ⟨k, hk, a, y, he⟩
  exact h (x.map f) ⟨k, hk, a, f.app _ y, (congr_hom (f.naturality a.op).symm y).trans
    (congrArg (f.app _) he)⟩

/-- Evaluation of the coboundary. -/
def diff (c : Co X) : Co X
  | @SSet.S.mk _ 0 _ => 0
  | @SSet.S.mk _ (_ + 1) x => ∑ i, c (.mk (X.δ i x))

/-- The mod two coboundary. -/
def d : Co X →ₗ[F] Co X where
  toFun := diff
  map_add' c b := by
    funext z
    obtain ⟨n, x, rfl⟩ := z.mk_surjective
    cases n <;> simp [diff, Finset.sum_add_distrib]
  map_smul' a c := by
    funext z
    obtain ⟨n, x, rfl⟩ := z.mk_surjective
    cases n <;> simp [diff, Finset.mul_sum]

@[simp] theorem d_vertex (c : Co X) (x : X _⦋0⦌) : d c (.mk x) = 0 := rfl

theorem d_mk (c : Co X) (x : X _⦋n + 1⦌) :
    d c (.mk x) = ∑ i, c (.mk (X.δ i x)) := rfl

@[simp] theorem d_pull (f : X ⟶ Y) (c : Co Y) : d (pull f c) = pull f (d c) := by
  funext z
  obtain ⟨n, x, rfl⟩ := z.mk_surjective
  cases n with
  | zero => rfl
  | succ n =>
    rw [d_mk, pull_mk, d_mk]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    rw [pull_mk]
    exact congrArg (fun y ↦ c (.mk y)) (congr_hom (f.naturality (SimplexCategory.δ i).op) x)

theorem Pure.d {c : Co X} (h : Pure n c) : Pure (n + 1) (d c) := by
  rintro @⟨m, x⟩ hm
  cases m with
  | zero => rfl
  | succ m =>
    rw [d_mk]
    exact Finset.sum_eq_zero fun _ _ ↦ h _ (fun e ↦ hm (congrArg Nat.succ e))

end TopologyByExample.CellLike
