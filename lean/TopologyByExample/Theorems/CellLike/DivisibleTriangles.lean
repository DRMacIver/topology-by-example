/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.IntegralTriangles
public import TopologyByExample.Theorems.CellLike.Doubling

/-!
# Triangle classifiers of uniquely two-divisible groups

Addition of triangle arrays is unital and division by two
splits doubling whenever multiplication by two is invertible
on the coefficient group.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace KTwo

variable {G : Type} [AddCommGroup G]

/-- Pointwise addition of triangle cocycles. -/
def plus (G : Type) [AddCommGroup G] : KTwo G ⊗ KTwo G ⟶ KTwo G where
  app k := ↾fun x ↦ @Add.add (TriangleCycle G (Vtx k)) inferInstance x.1 x.2
  naturality _ _ _ := rfl

theorem plus_left (G : Type) [AddCommGroup G] :
    fibreAt (pt G) (KTwo G) ≫ plus G = 𝟙 _ := by
  apply NatTrans.ext
  funext k
  apply ConcreteCategory.hom_ext
  intro a
  apply TriangleCycle.ext
  intro i j l
  exact zero_add (TriangleCycle.val a i j l)

theorem plus_right (G : Type) [AddCommGroup G] :
    sectionAt (pt G) (KTwo G) ≫ plus G = 𝟙 _ := by
  apply NatTrans.ext
  funext k
  apply ConcreteCategory.hom_ext
  intro a
  apply TriangleCycle.ext
  intro i j l
  exact add_zero (TriangleCycle.val a i j l)

theorem acyclic (h : Bijective (fun x : G ↦ x + x)) : Acyclic (KTwo G) := by
  let d : G →+ G := AddMonoidHom.id G + AddMonoidHom.id G
  let r := AddEquiv.ofBijective d h
  refine Halving.acyclic ⟨pt G, unique, plus G, plus_left G, plus_right G,
    map r.symm.toAddMonoidHom, ?_⟩
  apply NatTrans.ext
  funext k
  apply ConcreteCategory.hom_ext
  intro a
  apply TriangleCycle.ext
  intro i j l
  exact r.apply_symm_apply (TriangleCycle.val a i j l)

end KTwo

end TopologyByExample.CellLike
