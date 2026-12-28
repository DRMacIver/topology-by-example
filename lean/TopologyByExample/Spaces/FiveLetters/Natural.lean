/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Cycles

/-!
# The class of a deck transformation in first homology

The opposite fundamental group acts by prepending loops. Its map to
first integral homology is surjective and natural for based maps, and
every abelian quotient factors through it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function
open scoped ContinuousMap

namespace TopologyByExample.FiveLetters

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- The group acting on the path cover. -/
abbrev Loops (x : X) := (FundamentalGroup X x)ᵐᵒᵖ

/-- Image of a loop, allowing a specified equality at the basepoint. -/
def over (f : C(X, Y)) {x : X} {y : Y} (h : f x = y) : Loops x →* Loops y :=
  (FundamentalGroup.mapOfEq f h).op

theorem over_rfl (f : C(X, Y)) (x : X) :
    over f (rfl : f x = f x) = (FundamentalGroup.map f x).op := by
  apply congrArg MonoidHom.op
  apply MonoidHom.ext
  intro g
  rw [FundamentalGroup.mapOfEq_apply, Path.Homotopic.Quotient.cast_rfl_rfl]
  rfl

variable [PathConnectedSpace X] [PathConnectedSpace Y]

/-- Hurewicz isomorphism written using the class map for cycles. -/
def abelian (x : X) :
    Group.Abelianization (FundamentalGroup X x) ≃* Multiplicative (SingularHomology ℤ X 1) :=
  (hurewiczH1 x).trans ((singularHomologyOneEquivConcreteH1 X).trans
    (classEquiv X)).toAddEquiv.toMultiplicative

/-- Class in first homology of the loop prepended by a deck transformation. -/
def period {x : X} (g : Loops x) : SingularHomology ℤ X 1 :=
  (abelian x (Group.Abelianization.of g.unop)).toAdd

theorem period_one (x : X) : period (1 : Loops x) = 0 := by
  simp [period]

theorem period_mul {x : X} (g h : Loops x) : period (g * h) = period g + period h := by
  simp only [period, MulOpposite.unop_mul, map_mul]
  rw [add_comm]
  rfl

theorem period_loop {x : X} (p : Path x x) :
    period (MulOpposite.op (FundamentalGroup.fromPath ⟦p⟧)) = loopClass p := by
  change classEquiv X ((singularHomologyOneEquivConcreteH1 X)
    ((singularHomologyOneEquivConcreteH1 X).symm _)) = _
  rw [LinearEquiv.apply_symm_apply]
  rfl

theorem period_onto (x : X) : Surjective (period (x := x)) := by
  intro z
  obtain ⟨a, ha⟩ := (abelian x).surjective (Multiplicative.ofAdd z)
  obtain ⟨g, rfl⟩ := Group.Abelianization.surjective_of _ a
  exact ⟨MulOpposite.op g, congrArg Multiplicative.toAdd ha⟩

theorem period_map (f : C(X, Y)) {x : X} {y : Y} (h : f x = y) (g : Loops x) :
    period (over f h g) = singularHomologyMap ℤ f 1 (period g) := by
  subst y
  rw [over_rfl]
  obtain ⟨g⟩ := g
  obtain ⟨p⟩ := g
  refine Quotient.inductionOn p fun u ↦ ?_
  change period (MulOpposite.op (FundamentalGroup.fromPath ⟦u.map f.continuous⟧)) =
    singularHomologyMap ℤ f 1 (period (MulOpposite.op (FundamentalGroup.fromPath ⟦u⟧)))
  rw [period_loop, period_loop, loopClass_map]

theorem period_factor {x : X} {B : Type*} [CommGroup B] (f : Loops x →* B) :
    ∃ l : SingularHomology ℤ X 1 →+ Additive B, ∀ g, l (period g) = Additive.ofMul (f g) := by
  let k : FundamentalGroup X x →* B :=
    { toFun := fun g ↦ f (MulOpposite.op g)
      map_one' := map_one f
      map_mul' := fun g h ↦ by rw [MulOpposite.op_mul, map_mul, mul_comm] }
  let m := (Group.Abelianization.lift k).comp (abelian x).symm.toMonoidHom
  refine ⟨{ toFun := fun z ↦ Additive.ofMul (m (Multiplicative.ofAdd z))
            map_zero' := congrArg Additive.ofMul (map_one m)
            map_add' := fun z w ↦ congrArg Additive.ofMul
              (map_mul m (Multiplicative.ofAdd z) (Multiplicative.ofAdd w)) }, fun g ↦ ?_⟩
  change Additive.ofMul (Group.Abelianization.lift k
    ((abelian x).symm (abelian x (Group.Abelianization.of g.unop)))) = _
  rw [MulEquiv.symm_apply_apply, Group.Abelianization.lift_apply_of]
  rfl

end TopologyByExample.FiveLetters
