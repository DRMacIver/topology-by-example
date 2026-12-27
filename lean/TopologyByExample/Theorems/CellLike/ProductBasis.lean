/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Leray

/-!
# The cohomology basis of a product

The two simplicial maps need only be jointly bijective on each set of
simplices. Using this formulation avoids transport of the topology of
fibre charts when splitting off a coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {B E X Y : SSet.{0}} {f : E ⟶ B} {p : E ⟶ X} {I J : Type*}
  {n : SimplexCategoryᵒᵖ}

/-- Two projections giving a simplicial product decomposition. -/
def Joint (f : E ⟶ B) (p : E ⟶ X) : Prop :=
  ∀ n, Bijective fun e : E.obj n ↦ (f.app n e, p.app n e)

namespace Joint

variable (h : Joint f p)

include h in
theorem inj {e e' : E.obj n} (hf : f.app _ e = f.app _ e') (hp : p.app _ e = p.app _ e') :
    e = e' := (h n).1 (Prod.ext hf hp)

/-- Combine two simplex coordinates. -/
def point (x : B.obj n) (y : X.obj n) : E.obj n := ((h n).2 (x, y)).choose

theorem fst_point (x : B.obj n) (y : X.obj n) : f.app _ (h.point x y) = x :=
  congrArg Prod.fst ((h n).2 (x, y)).choose_spec

theorem snd_point (x : B.obj n) (y : X.obj n) : p.app _ (h.point x y) = y :=
  congrArg Prod.snd ((h n).2 (x, y)).choose_spec

theorem map_point {m : SimplexCategoryᵒᵖ} (θ : n ⟶ m) (x : B.obj n) (y : X.obj n) :
    E.map θ (h.point x y) = h.point (B.map θ x) (X.map θ y) := by
  apply h.inj
  · rw [h.fst_point]
    exact (congr_hom (f.naturality θ) (h.point x y)).trans (congrArg (B.map θ) (h.fst_point x y))
  · rw [h.snd_point]
    exact (congr_hom (p.naturality θ) (h.point x y)).trans (congrArg (X.map θ) (h.snd_point x y))

/-- The map on a product with the prescribed first coordinate. -/
def map (u : Y ⟶ B) : Y ⊗ X ⟶ E where
  app n := ↾fun z ↦ h.point (u.app _ z.1) z.2
  naturality {n m} θ := by
    apply ConcreteCategory.hom_ext
    intro z
    have he := congrArg (fun g : Y.obj n ⟶ B.obj m ↦ g z.1) (u.naturality θ)
    change h.point (u.app _ (Y.map θ z.1)) (X.map θ z.2) =
      E.map θ (h.point (u.app _ z.1) z.2)
    rw [h.map_point]
    exact congrArg (fun b ↦ h.point b (X.map θ z.2)) he

theorem over (u : Y ⟶ B) : h.map u ≫ f = fst _ _ ≫ u := by
  apply NatTrans.ext
  funext n
  apply ConcreteCategory.hom_ext
  intro z
  exact h.fst_point (u.app _ z.1) z.2

theorem second (u : Y ⟶ B) : h.map u ≫ p = snd _ _ := by
  apply NatTrans.ext
  funext n
  apply ConcreteCategory.hom_ext
  intro z
  exact h.snd_point (u.app _ z.1) z.2

/-- Product charts. -/
def charts : Charts f X where
  chart x := h.map (SSet.yonedaEquiv.symm x.val)
  over x := h.over _
  fiber x u y he := by
    let a := (SSet.yonedaEquiv.symm x.val).app _ u
    refine ⟨p.app _ y, h.inj ((h.fst_point a _).trans he.symm) (h.snd_point _ _), ?_⟩
    intro z hz
    exact (h.snd_point a z).symm.trans (congrArg (p.app _) hz)

theorem trace (c : Co X) : Trace h.charts (pull p c) c := by
  intro r x j
  change pull (along j X ≫ h.map (SSet.yonedaEquiv.symm x.val)) (pull p c) = _
  rw [← pull_comp, Category.assoc, h.second, along_snd, pull_id]

/-- Extend a family by pulling its representatives back along the second projection. -/
def lifts (V : Family X I) : Lifts h.charts V where
  b i := pull p (V.val i).val
  v i := (V.val i).val
  normal i := (Normal.from_class (V.pure i)).pull p
  degree := V.pure
  cycle i := H.d_val _
  trace i := h.trace _
  weight i := by rw [d_pull, H.d_val, map_zero]; exact W.zero _ _
  represents i := H.cl_val_eq _

include h in
theorem basis {U : Family B J} {V : Family X I}
    (hU : U.Basis) (hV : V.Basis) (hF : V.LocallyFinite) :
    ((U.pull f).times (V.pull p)).Basis := by
  have hc : (h.lifts V).Closed := by
    intro i
    change d (pull p (V.val i).val) = 0
    rw [d_pull, H.d_val, map_zero]
  exact (h.lifts V).leray_hirsch U hc hF hV hU

end Joint

theorem joint_product (B X : SSet.{0}) : Joint (fst B X) (snd B X) :=
  fun _ ↦ bijective_id

end TopologyByExample.CellLike
