/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Relative

/-!
# External products of relative cochains

The simplicial cross product is compatible with pairs, pullbacks, the
differential and degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {X X' Y Y' : SSet.{0}} {a : Co X} {b : Co Y} {p q : ℕ}

/-- External product of simplicial cochains. -/
def cross : Co X →ₗ[F] Co Y →ₗ[F] Co (X ⊗ Y) :=
  cup.compl₁₂ (pull (fst X Y)) (pull (snd X Y))

theorem cross_eq (a : Co X) (b : Co Y) :
    cross a b = cup (pull (fst X Y) a) (pull (snd X Y) b) := rfl

theorem pull_cross (f : X' ⟶ X) (g : Y' ⟶ Y) (a : Co X) (b : Co Y) :
    pull (f ⊗ₘ g) (cross a b) = cross (pull f a) (pull g b) := by
  rw [cross_eq, ← cup_pull]
  rfl

theorem pull_cross_left (f : X' ⟶ X) (a : Co X) (b : Co Y) :
    pull (f ▷ Y) (cross a b) = cross (pull f a) b :=
  pull_cross f (𝟙 _) _ _

theorem pull_cross_right (g : Y' ⟶ Y) (a : Co X) (b : Co Y) :
    pull (X ◁ g) (cross a b) = cross a (pull g b) :=
  pull_cross (𝟙 _) g _ _

theorem d_cross (a : Co X) (b : Co Y) :
    d (cross a b) = cross (d a) b + cross a (d b) := by
  rw [cross_eq, d_cup, d_pull, d_pull]
  rfl

theorem cycle_cross (ha : d a = 0) (hb : d b = 0) : d (cross a b) = 0 := by
  rw [d_cross, ha, hb, map_zero, map_zero, LinearMap.zero_apply, add_zero]

theorem Pure.on_cross (ha : Pure p a) (hb : Pure q b) : Pure (p + q) (cross a b) :=
  (ha.pull _).on_cup (hb.pull _)

theorem Rel.cross_pair {A : X.Subcomplex} {B : Y.Subcomplex}
    (ha : Rel A a) (hb : Rel B b) : Rel (A.unionProd B) (cross a b) := by
  rw [cross_eq]
  refine rel_iff.mpr fun t ht ↦ ?_
  rw [SSet.Subcomplex.mem_unionProd_iff] at ht
  exact ht.elim (rel_iff.mp ((hb.on_pull (snd X Y)).cup_left _) t)
    (rel_iff.mp ((ha.on_pull (fst X Y)).cup_right _) t)

theorem cross_unit_left (X : SSet.{0}) (b : Co Y) : cross (unitCo X) b = pull (snd _ _) b := by
  rw [cross_eq, pull_unitCo, unitCo_cup]

theorem cross_unit_right (a : Co X) (Y : SSet.{0}) : cross a (unitCo Y) = pull (fst _ _) a := by
  rw [cross_eq, pull_unitCo, cup_unitCo]

end TopologyByExample.CellLike
