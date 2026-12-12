/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfSpaces
public import TopologyByExample.Theorems.CWHopfTensorMap

/-!
# Natural products and the universal cross product

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

open CategoryTheory

universe v
variable {D : Type v} [Category.{u} D] {F T U W : Diagram D}

/-- Pointwise tensor product. -/
abbrev pair (F T : Diagram D) : Diagram D where
  obj X := tensor (F.obj X) (T.obj X)
  map f := (tmap (F.act f) (T.act f)).app
  dm f := (tmap (F.act f) (T.act f)).d
  gm f := (tmap (F.act f) (T.act f)).g
  am f := (tmap (F.act f) (T.act f)).a
  comp := by
    intro X Y Z f g x
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, tmap_tens, tmap_tens, tmap_tens]
      exact congrArg₂ (fun a b ↦ tens a b) (F.comp f g _) (T.comp f g _)

theorem pair_map (F T : Diagram D) {X Y : D} (f : X ⟶ Y) (x y) :
    (pair F T).map f (tens x y) = tens (F.map f x) (T.map f y) :=
  tmap_tens (F.act f) (T.act f) x y

/-- Tensor two natural transformations. -/
def Transform.prod (f : Transform F T) (g : Transform U W) :
    Transform (pair F U) (pair T W) :=
  mkTransform (fun X ↦ tmap (f.atObj X) (g.atObj X)) (by
    intro X Y a x
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, pair_map, tmap_tens, tmap_tens, pair_map]
      exact congrArg₂ (fun a b ↦ tens a b) (f.nat a _) (g.nat a _))

/-- Singular chains on the first space of a pair. -/
abbrev first : Diagram Pairs.{u} where
  obj X := sing X.1
  map f := singular.map f.1
  comp f g := singular.comp f.1 g.1
  dm f := singular.dm f.1
  gm f := singular.gm f.1
  am f := singular.am f.1

/-- Singular chains on the second space of a pair. -/
abbrev second : Diagram Pairs.{u} where
  obj X := sing X.2
  map f := singular.map f.2
  comp f g := singular.comp f.2 g.2
  dm f := singular.dm f.2
  gm f := singular.gm f.2
  am f := singular.am f.2

/-- The tensor product of singular chains is free on pairs of simplices. -/
def freePair : Free (pair first.{u} second) where
  I := freeSing.I × freeSing.I
  M i := (freeSing.M i.1, freeSing.M i.2)
  gen i := (freeSing.gen i.1, freeSing.gen i.2)
  idx X :=
    { toFun := fun ⟨i, f⟩ ↦ (freeSing.idx X.1 ⟨i.1, f.1⟩, freeSing.idx X.2 ⟨i.2, f.2⟩)
      invFun := fun ⟨⟨m, s⟩, ⟨n, t⟩⟩ ↦
        ⟨(⟨m⟩, ⟨n⟩), represent X.1 m s, represent X.2 n t⟩
      left_inv := by rintro ⟨⟨⟨m⟩, ⟨n⟩⟩, ⟨f, g⟩⟩; rfl
      right_inv := by rintro ⟨⟨m, s⟩, ⟨n, t⟩⟩; rfl }
  deg _ _ _ := rfl
  rep := by
    intro X i f
    rw [← tens_e, pair_map]
    exact (congrArg₂ (fun a b ↦ tens a b) (freeSing.rep X.1 i.1 f.1)
      (freeSing.rep X.2 i.2 f.2)).trans (tens_e _ _)

theorem prod_exact : freePair.{u}.Exact prodSing := by
  intro i
  let X := Δ.{u} i.1.down
  let Y := Δ.{u} i.2.down
  have hx : ContractibleSpace X := model_contractible _
  have hy : ContractibleSpace Y := model_contractible _
  exact ⟨sing_acyclic (X × Y), sing_vertex (X × Y)⟩

/-- The natural cross-product map obtained from acyclic models. -/
def cross : Transform (pair first.{u} second) prodSing :=
  freePair.transform prod_exact

end TopologyByExample.CWComplexes.Hopf
