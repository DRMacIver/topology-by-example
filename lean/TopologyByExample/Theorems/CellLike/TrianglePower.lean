/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.TriangleBundle
public import TopologyByExample.Theorems.CellLike.ProductBasis
import Mathlib.Data.Fintype.Option

/-!
# Finite powers of triangle cocycle spaces

Split off one coordinate by the product decomposition and
use pointed descent for the resulting trivial bundle.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace KTwo

variable {I J G H' V : Type} [AddCommGroup G] [AddCommGroup H'] {Z : SSet.{0}}

/-- A change of the indexing type. -/
def reindex (G : Type) [AddCommGroup G] (f : I → J) : (J → G) →+ (I → G) where
  toFun a := a ∘ f
  map_zero' := rfl
  map_add' _ _ := rfl

/-- The last coordinate, indexed by none. -/
def last (I G : Type) [AddCommGroup G] : (Option I → G) →+ G where
  toFun a := a none
  map_zero' := rfl
  map_add' _ _ := rfl

/-- Combine two cocycles into a product. -/
def combine (a : TriangleCycle (I → G) V) (b : TriangleCycle G V) :
    TriangleCycle (Option I → G) V where
  val i j k u := u.elim (b.val i j k) (a.val i j k)
  left i j := by
    funext u
    cases u
    · exact b.left _ _
    · exact congrFun (a.left i j) _
  right i j := by
    funext u
    cases u
    · exact b.right _ _
    · exact congrFun (a.right i j) _
  boundary i j k l := by
    funext u
    cases u
    · exact b.boundary i j k l
    · exact congrFun (a.boundary i j k l) _

theorem joint (I G : Type) [AddCommGroup G] :
    Joint (map (reindex G (@some I))) (map (last I G)) := by
  intro k
  constructor
  · intro a b h
    have hl := congrArg Prod.fst h
    have hr := congrArg Prod.snd h
    apply TriangleCycle.ext
    intro i j l
    funext u
    cases u with
    | none => exact congrArg (fun c : TriangleCycle G (Vtx k) ↦ c.val i j l) hr
    | some x =>
      exact congrArg (fun c : TriangleCycle (I → G) (Vtx k) ↦ c.val i j l x) hl
  · rintro ⟨a, b⟩
    exact ⟨combine a b, rfl⟩

theorem good_retract (i : H' →+ G) (r : G →+ H') (h : LeftInverse r i)
    (hg : Good Z (pt G)) : Good Z (pt H') := by
  have he : map i ≫ map r = 𝟙 _ := by
    apply NatTrans.ext
    funext k
    apply ConcreteCategory.hom_ext
    intro a
    exact TriangleCycle.ext fun j l m ↦ h (TriangleCycle.val a j l m)
  apply Good.retract _ (map r) he
  rwa [unique (pt H' ≫ map i)]

theorem good_trivial [Subsingleton G] (p : Simplex 0 ⟶ KTwo G) : Good Z p := by
  have h : IsIso p := by
    refine ⟨toPoint _, SSet.stdSimplex.ext₀, ?_⟩
    apply NatTrans.ext
    funext n
    apply ConcreteCategory.hom_ext
    intro a
    exact TriangleCycle.ext fun _ _ _ ↦ Subsingleton.elim _ _
  exact Good.iso _

theorem good_power (hz : Moves Z) (h : Good Z (pt G)) (I : Type) [Finite I] :
    Good Z (pt (I → G)) := by
  induction I using Finite.induction_empty_option with
  | of_equiv e ih =>
    exact good_retract (reindex G e) (reindex G e.symm)
      (fun x ↦ funext fun i ↦ congrArg x (e.apply_symm_apply i)) ih
  | h_empty => exact good_trivial _
  | @h_option I _ ih =>
    have hm : Mono (pt (Option I → G)) := ⟨fun _ _ _ ↦ SSet.stdSimplex.ext₀⟩
    apply (joint I G).charts.good h hz
    rwa [unique (pt _ ≫ map (reindex G (@some I)))]

end KTwo

end TopologyByExample.CellLike
