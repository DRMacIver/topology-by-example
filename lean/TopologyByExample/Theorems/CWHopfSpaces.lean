/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfMap
public import TopologyByExample.Theorems.CWHopfModels

/-!
# Simplex models for the total singular chain functor

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

open CategoryTheory Convexity

universe v
variable {D : Type v} [Category.{u} D] {F T U : Diagram D}

/-- Package a diagram map as a chain map. -/
def Diagram.act (F : Diagram D) {X Y : D} (f : X ⟶ Y) : Morphism (F.obj X) (F.obj Y) where
  app := F.map f
  d := F.dm f
  g := F.gm f
  a := F.am f

/-- Component of a natural transformation as a chain map. -/
def Transform.atObj (f : Transform F T) (X : D) : Morphism (F.obj X) (T.obj X) where
  app := f.app X
  d := f.d X
  g := f.g X
  a := f.a X

/-- A family of chain maps forms a natural transformation if it commutes with maps. -/
def mkTransform (f : ∀ X, Morphism (F.obj X) (T.obj X))
    (h : ∀ {X Y} (g : X ⟶ Y) x, (f Y).app (F.map g x) = T.map g ((f X).app x)) :
    Transform F T where
  app X := (f X).app
  nat := h
  g X := (f X).g
  d X := (f X).d
  a X := (f X).a

/-- Composition of natural transformations. -/
def Transform.comp (g : Transform T U) (f : Transform F T) : Transform F U :=
  mkTransform (fun X ↦ (g.atObj X).comp (f.atObj X)) (by
    intro X Y a x
    exact (congrArg (g.app Y) (f.nat a x)).trans (g.nat a _))

/-- The identity natural transformation. -/
def Transform.id (F : Diagram D) : Transform F F :=
  mkTransform (fun X ↦ Morphism.id (F.obj X)) (by intros; rfl)

/-- The total singular chain functor. -/
abbrev singular : Diagram TopCat.{u} where
  obj X := sing X
  map f := (singMap f.hom).app
  comp f g := singMap_comp g.hom f.hom
  dm f := (singMap f.hom).d
  gm f := (singMap f.hom).g
  am f := (singMap f.hom).a

/-- The universal simplex in the ambient universe of spaces. -/
abbrev Δ (n : ℕ) := ULift.{u} (StdSimplex ℝ (Fin (n + 1)))

/-- The identity simplex of the model. -/
def η (n : ℕ) : Lefschetz.Simplex (Δ.{u} n) n := Homeomorph.ulift.symm.toContinuousMap

/-- Represent a singular simplex by a continuous map from a model. -/
def represent (X : TopCat.{u}) (n : ℕ) (s : Lefschetz.Simplex X n) :
    TopCat.of (Δ.{u} n) ⟶ X :=
  TopCat.ofHom (s.comp Homeomorph.ulift.toContinuousMap)

/-- Representability of each degree of the singular chain functor. -/
def freeSing : Free singular.{u} where
  I := ULift.{u} ℕ
  M i := TopCat.of (Δ i.down)
  gen i := ⟨i.down, η i.down⟩
  idx X :=
    { toFun := fun ⟨i, f⟩ ↦ ⟨i.down, f.hom.comp (η _)⟩
      invFun := fun ⟨n, s⟩ ↦ ⟨⟨n⟩, represent X n s⟩
      left_inv := by rintro ⟨⟨n⟩, f⟩; rfl
      right_inv := by rintro ⟨n, s⟩; rfl }
  deg _ _ _ := rfl
  rep _ i f := singMap_e f.hom i.down _

omit [Coefficients] in
/-- A universal simplex is contractible. -/
theorem model_contractible (n : ℕ) : ContractibleSpace (Δ.{u} n) :=
  Homeomorph.ulift.contractibleSpace_iff.mpr inferInstance

/-- Nonempty spaces have a basis element of degree zero. -/
theorem sing_vertex (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ∃ b, (sing X).g b = 0 :=
  ⟨⟨0, ContinuousMap.const _ (Classical.arbitrary X)⟩, rfl⟩

theorem sing_exact : freeSing.{u}.Exact singular := by
  intro i
  have := model_contractible.{u} i.down
  exact ⟨sing_acyclic (Δ i.down), sing_vertex (Δ i.down)⟩

/-- Pairs of spaces. -/
abbrev Pairs := TopCat.{u} × TopCat.{u}

/-- The singular chain functor on products. -/
abbrev prodSing : Diagram Pairs.{u} where
  obj X := sing (X.1 × X.2)
  map f := (singMap (f.1.hom.prodMap f.2.hom)).app
  comp f g := singMap_comp (g.1.hom.prodMap g.2.hom) (f.1.hom.prodMap f.2.hom)
  dm f := (singMap (f.1.hom.prodMap f.2.hom)).d
  gm f := (singMap (f.1.hom.prodMap f.2.hom)).g
  am f := (singMap (f.1.hom.prodMap f.2.hom)).a

end TopologyByExample.CWComplexes.Hopf
