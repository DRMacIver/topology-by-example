/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfRetraction

/-!
# Comparing product chains with tensor chains

A simplex of a product is represented by a pair of simplices of the
same degree. On the resulting models both complexes have trivial
reduced homology. Acyclic models supplies a natural map back from the
product and shows that both composites preserve homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory

namespace TopologyByExample.Kunneth

open CWComplexes.Hopf

universe u

set_option linter.concreteInstances false

variable [ChainCoefficients]

/-- Singular chains on products are free on the diagonal simplices. -/
def freeProduct : Free prodSing.{u} where
  I := ULift.{u} ℕ
  M i := (TopCat.of (Δ i.down), TopCat.of (Δ i.down))
  gen i := ⟨i.down, (η i.down).prodMk (η i.down)⟩
  idx X :=
    { toFun := fun ⟨i, f⟩ ↦ ⟨i.down,
        (f.1.hom.comp (η _)).prodMk (f.2.hom.comp (η _))⟩
      invFun := fun ⟨n, s⟩ ↦ ⟨⟨n⟩, represent X.1 n (ContinuousMap.fst.comp s),
        represent X.2 n (ContinuousMap.snd.comp s)⟩
      left_inv := by rintro ⟨⟨n⟩, f, g⟩; rfl
      right_inv := by rintro ⟨n, s⟩; rfl }
  deg _ _ _ := rfl
  rep _ i f := singMap_e (f.1.hom.prodMap f.2.hom) i.down _

private theorem exact_tensor (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [ContractibleSpace X] [ContractibleSpace Y] :
    (tensor (sing X) (sing Y)).Acyclic ∧ ∃ b, (tensor (sing X) (sing Y)).g b = 0 := by
  obtain ⟨x, hx⟩ := sing_vertex X
  obtain ⟨y, hy⟩ := sing_vertex Y
  exact ⟨tensor_sing_acyclic X Y, (x, y), congrArg₂ (· + ·) hx hy⟩

theorem product_tensor_exact : freeProduct.{u}.Exact (pair first second) := by
  intro i
  have := model_contractible.{u} i.down
  exact exact_tensor (Δ i.down) (Δ i.down)

theorem product_product_exact : freeProduct.{u}.Exact prodSing := by
  intro i
  let X := Δ.{u} i.down
  have : ContractibleSpace X := model_contractible _
  exact ⟨sing_acyclic (X × X), sing_vertex (X × X)⟩

theorem tensor_tensor_exact : freePair.{u}.Exact (pair first second) := by
  intro i
  have := model_contractible.{u} i.1.down
  have := model_contractible.{u} i.2.down
  exact exact_tensor (Δ i.1.down) (Δ i.2.down)

/-- The natural map from chains of the product into the tensor complex. -/
def back : Transform prodSing.{u} (pair first second) :=
  freeProduct.transform product_tensor_exact


variable (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]

/-- Cross product on chains. -/
def forward : Morphism (tensor (sing X) (sing Y)) (sing (X × Y)) :=
  cross.atObj (TopCat.of X, TopCat.of Y)

/-- A chain homotopy inverse to the cross product. -/
def reverse : Morphism (sing (X × Y)) (tensor (sing X) (sing Y)) :=
  back.atObj (TopCat.of X, TopCat.of Y)

theorem forward_reverse {x : V (SX (X × Y))} (hx : (sing (X × Y)).d x = 0) :
    ∃ y, (sing (X × Y)).d y = (forward X Y).app ((reverse X Y).app x) - x :=
  freeProduct.homologous product_product_exact (cross.comp back) (Transform.id _)
    (TopCat.of X, TopCat.of Y) hx

theorem reverse_forward {x : V (SX X × SX Y)} (hx : (tensor (sing X) (sing Y)).d x = 0) :
    ∃ y, (tensor (sing X) (sing Y)).d y = (reverse X Y).app ((forward X Y).app x) - x :=
  freePair.homologous tensor_tensor_exact (back.comp cross) (Transform.id _)
    (TopCat.of X, TopCat.of Y) hx

theorem forward_map {X' Y' : Type u} [TopologicalSpace X'] [TopologicalSpace Y']
    (f : C(X, X')) (g : C(Y, Y')) (x : V (SX X)) (y : V (SX Y)) :
    (forward X' Y').app (tens ((singMap f).app x) ((singMap g).app y)) =
      (singMap (f.prodMap g)).app ((forward X Y).app (tens x y)) := by
  let a : (TopCat.of X, TopCat.of Y) ⟶ (TopCat.of X', TopCat.of Y') :=
    (TopCat.ofHom f, TopCat.ofHom g)
  have h := cross.nat a (tens x y)
  rw [pair_map] at h
  exact h

end TopologyByExample.Kunneth
