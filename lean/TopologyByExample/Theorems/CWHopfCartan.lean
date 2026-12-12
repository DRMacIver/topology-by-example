/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfProducts
public import TopologyByExample.Theorems.CWHopfRetraction
public import TopologyByExample.Theorems.CWHopfTensorBraid

/-!
# Naturality of the diagonal and its compatibility with the cross product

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

variable {A B C D : Chains.{u}}

/-- Exactness of tensor products on contractible models. -/
theorem tensor_exact (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [ContractibleSpace X] [ContractibleSpace Y] :
    (tensor (sing X) (sing Y)).Acyclic ∧ ∃ b, (tensor (sing X) (sing Y)).g b = 0 := by
  obtain ⟨x, hx⟩ := sing_vertex X
  obtain ⟨y, hy⟩ := sing_vertex Y
  exact ⟨tensor_sing_acyclic X Y, (x, y), congrArg₂ (· + ·) hx hy⟩

theorem diag_exact : freeSing.{u}.Exact (pair singular singular) := by
  intro i
  have := model_contractible.{u} i.down
  exact tensor_exact (Δ i.down) (Δ i.down)

/-- A natural chain diagonal, unique up to homotopy. -/
def diag : Transform singular.{u} (pair singular singular) := freeSing.transform diag_exact

theorem cross_exact : freePair.{u}.Exact (pair prodSing prodSing) := by
  intro i
  let X := Δ.{u} i.1.down
  let Y := Δ.{u} i.2.down
  have hx : ContractibleSpace X := model_contractible _
  have hy : ContractibleSpace Y := model_contractible _
  exact tensor_exact (X × Y) (X × Y)

theorem braid_natural (f : Morphism A C) (g : Morphism B D) (x) :
    (braid C D).app ((tmap (tmap f f) (tmap g g)).app x) =
      (tmap (tmap f g) (tmap f g)).app ((braid A B).app x) := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis z =>
    obtain ⟨⟨i, j⟩, k, l⟩ := z
    rw [← tens_e, ← tens_e i j, ← tens_e k l, tmap_tens, tmap_tens, tmap_tens,
      braid_tens _ _ (f.g (e_mem _ j)) (g.g (e_mem _ k)),
      braid_tens _ _ (e_mem _ j) (e_mem _ k), map_smul, tmap_tens, tmap_tens, tmap_tens]

private def diagProd : Transform prodSing.{u} (pair prodSing prodSing) :=
  mkTransform (fun X ↦ diag.atObj (TopCat.of (X.1 × X.2))) (by
    intro X Y a x
    exact diag.nat (TopCat.ofHom (a.1.hom.prodMap a.2.hom)) x)

private def diagFirst : Transform first.{u} (pair first first) :=
  mkTransform (fun X ↦ diag.atObj X.1) (by intro X Y a x; exact diag.nat a.1 x)

private def diagSecond : Transform second.{u} (pair second second) :=
  mkTransform (fun X ↦ diag.atObj X.2) (by intro X Y a x; exact diag.nat a.2 x)

private def switch : Transform (pair (pair first.{u} first) (pair second second))
    (pair (pair first second) (pair first second)) :=
  mkTransform (fun X ↦ braid (sing X.1) (sing X.2)) (by
    intro X Y a x
    exact braid_natural (singMap a.1.hom) (singMap a.2.hom) x)

/-- Homology of total chains. -/
def Related (A : Chains.{u}) (x y : V A.B) := ∃ z, A.d z = x - y

theorem Related.map {x y : V A.B} (h : Related A x y) (f : Morphism A B) :
    Related B (f.app x) (f.app y) := by
  obtain ⟨z, hz⟩ := h
  exact ⟨f.app z, by rw [f.d, hz, map_sub]⟩

theorem Related.trans {x y z : V A.B} (h : Related A x y) (g : Related A y z) :
    Related A x z := by
  obtain ⟨a, ha⟩ := h
  obtain ⟨b, hb⟩ := g
  exact ⟨a + b, by rw [map_add, ha, hb]; abel⟩

theorem Related.eq {x y : V A.B} (h : Related A x y) (p : Retraction A) :
    p.R.app x = p.R.app y := by
  obtain ⟨z, hz⟩ := h
  rw [← sub_eq_zero, ← map_sub, ← hz, ← p.R.d, p.closed]

theorem Retraction.related (p : Retraction A) {x : V A.B} (hx : A.d x = 0) :
    Related A x (p.R.app x) :=
  ⟨p.h x, by simpa [hx] using p.dh x⟩

variable (X : Type u) [TopologicalSpace X]

/-- Diagonal on one space. -/
abbrev δ : Morphism (sing X) (tensor (sing X) (sing X)) :=
  diag.atObj (TopCat.of X)

/-- Cross product on two copies of one space. -/
abbrev χ : Morphism (tensor (sing X) (sing X)) (sing (X × X)) :=
  cross.atObj (TopCat.of X, TopCat.of X)

/-- The diagonal of a product is homologous to the product of diagonals
after interchanging the middle two factors with the Koszul sign. -/
theorem cartan {z : V (SX X × SX X)} (hz : (tensor (sing X) (sing X)).d z = 0) :
    Related (tensor (sing (X × X)) (sing (X × X)))
      ((δ (X × X)).app ((χ X).app z))
      ((tmap (χ X) (χ X)).app ((braid (sing X) (sing X)).app
        ((tmap (δ X) (δ X)).app z))) :=
  freePair.homologous cross_exact (diagProd.comp cross)
    ((cross.prod cross).comp (switch.comp (diagFirst.prod diagSecond)))
    (TopCat.of X, TopCat.of X) hz

end TopologyByExample.CWComplexes.Hopf
