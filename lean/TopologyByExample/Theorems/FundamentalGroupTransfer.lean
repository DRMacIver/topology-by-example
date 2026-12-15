/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.Product
public import Mathlib.Basic.Denumerable

/-!
# Fundamental groups and homeomorphisms, products and regrouping

* `MulEquiv.piCongrLeft`, `MulEquiv.piCongrLeft'`: transport of a product of groups along an
  equivalence of the index types;
* `fundamentalGroupoidEquivOfHomeomorph`, `fundamentalGroupMulEquivOfHomeomorph`: a
  homeomorphism induces an equivalence of fundamental groupoids and isomorphisms of fundamental
  groups;
* `fundamentalGroupProdMulEquiv`: the fundamental group of a binary product is the product of
  the fundamental groups; `nonempty_fundamentalGroup_prod_mulEquiv`: a simply connected factor
  does not change the fundamental group;
* `nonempty_mulEquiv_pi_prod`, `nonempty_mulEquiv_pi_prod_of_fibre`: a countable product of
  groups in which every group of a given family occurs infinitely often is isomorphic to the
  product over `J × ℕ` of the family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Set Topology Function

/-! ### Transport of products of groups along an equivalence of indices -/

namespace MulEquiv

/-- Transport dependent functions through an equivalence of the index types: `Equiv.piCongrLeft'`
as a `MulEquiv`. -/
@[simps!]
def piCongrLeft' {ι ι' : Type*} (M : ι → Type*) [∀ i, Mul (M i)] (e : ι ≃ ι') :
    ((i : ι) → M i) ≃* ((i : ι') → M (e.symm i)) where
  toEquiv := Equiv.piCongrLeft' M e
  map_mul' _ _ := rfl

/-- Transport dependent functions through an equivalence of the index types: `Equiv.piCongrLeft`
as a `MulEquiv`. -/
def piCongrLeft {ι ι' : Type*} (M : ι' → Type*) [∀ i, Mul (M i)] (e : ι ≃ ι') :
    ((i : ι) → M (e i)) ≃* ((i : ι') → M i) :=
  (piCongrLeft' M e.symm).symm

end MulEquiv

namespace TopologyByExample

/-! ### Homeomorphisms and products -/

section Transfer

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A homeomorphism induces an equivalence of fundamental groupoids. -/
def fundamentalGroupoidEquivOfHomeomorph (e : X ≃ₜ Y) :
    FundamentalGroupoid X ≌ FundamentalGroupoid Y :=
  .mk (FundamentalGroupoid.map e.toContinuousMap) (FundamentalGroupoid.map e.symm.toContinuousMap)
    (eqToIso <| by
      rw [← FundamentalGroupoid.map_comp, ← FundamentalGroupoid.map_id]
      congr 1
      ext
      simp)
    (eqToIso <| by
      rw [← FundamentalGroupoid.map_comp, ← FundamentalGroupoid.map_id]
      congr 1
      ext
      simp)

/-- A homeomorphism induces an isomorphism of fundamental groups. -/
def fundamentalGroupMulEquivOfHomeomorph (e : X ≃ₜ Y) (x : X) :
    FundamentalGroup X x ≃* FundamentalGroup Y (e x) :=
  (fundamentalGroupoidEquivOfHomeomorph e).fullyFaithfulFunctor.mulEquivEnd
    (FundamentalGroupoid.mk x)

/-- The fundamental group of a binary product is the product of the fundamental groups: the
isomorphism sends a loop to its two coordinate loops. -/
def fundamentalGroupProdMulEquiv (x : X) (y : Y) :
    FundamentalGroup (X × Y) (x, y) ≃* FundamentalGroup X x × FundamentalGroup Y y where
  toFun g := (FundamentalGroup.map (ContinuousMap.fst) (x, y) g,
    FundamentalGroup.map (ContinuousMap.snd) (x, y) g)
  invFun g := .of (Path.Homotopic.prod g.1.toPath g.2.toPath)
  left_inv g := by
    ext1
    exact Path.Homotopic.prod_projLeft_projRight g.toPath
  right_inv g := by
    ext1
    · ext1
      exact Path.Homotopic.projLeft_prod _ _
    · ext1
      exact Path.Homotopic.projRight_prod _ _
  map_mul' g h := Prod.ext (map_mul _ g h) (map_mul _ g h)

/-- A simply connected factor does not change the fundamental group. -/
def fundamentalGroupProdMulEquivOfSimplyConnected [SimplyConnectedSpace Y] (x : X) (y : Y) :
    FundamentalGroup (X × Y) (x, y) ≃* FundamentalGroup X x :=
  letI : Unique (FundamentalGroup Y y) := uniqueOfSubsingleton 1
  (fundamentalGroupProdMulEquiv x y).trans MulEquiv.prodUnique

/-- If `X` is path connected and `Y` simply connected, the fundamental group of `X × Y` at any
point is isomorphic to that of `X` at any point. -/
theorem nonempty_fundamentalGroup_prod_mulEquiv [PathConnectedSpace X] [SimplyConnectedSpace Y]
    (p : X × Y) (x : X) : Nonempty (FundamentalGroup (X × Y) p ≃* FundamentalGroup X x) :=
  ⟨(FundamentalGroup.fundamentalGroupMulEquivOfPathConnected p (x, p.2)).trans
    (fundamentalGroupProdMulEquivOfSimplyConnected x p.2)⟩

end Transfer

/-! ### Regrouping products of groups -/

section Regroup

variable {J : Type} (G : J → Type*) [∀ j, Mul (G j)]

/-- A countable product in which each factor is isomorphic to `G (c k)` and every fibre of `c`
is infinite is isomorphic to `∏_{(j, n) : J × ℕ} G j`. -/
theorem nonempty_mulEquiv_pi_prod_of_fibre {K : Type} [Countable K] (H : K → Type*)
    [∀ k, Mul (H k)] (c : K → J) (hc : ∀ k, Nonempty (H k ≃* G (c k)))
    (hinf : ∀ j, {k | c k = j}.Infinite) :
    Nonempty ((∀ k, H k) ≃* ∀ p : J × ℕ, G p.1) := by
  have e1 : ∀ j, {k // c k = j} ≃ ℕ := fun j ↦
    have : Infinite {k // c k = j} := (hinf j).to_subtype
    (nonempty_denumerable {k // c k = j}).some.eqv
  let e : K ≃ J × ℕ :=
    (Equiv.sigmaFiberEquiv c).symm.trans ((Equiv.sigmaCongrRight e1).trans
      (Equiv.sigmaEquivProd J ℕ))
  exact ⟨(MulEquiv.piCongrRight fun k ↦ (hc k).some).trans
    (MulEquiv.piCongrLeft (fun p : J × ℕ ↦ G p.1) e)⟩

/-- A countable product in which every factor is isomorphic to some `G j`, for pairwise
non-isomorphic `G j`, each occurring infinitely often, is isomorphic to
`∏_{(j, n) : J × ℕ} G j`. -/
theorem nonempty_mulEquiv_pi_prod (huniq : ∀ j j', Nonempty (G j ≃* G j') → j = j') {K : Type}
    [Countable K] (H : K → Type*) [∀ k, Mul (H k)] (hex : ∀ k, ∃ j, Nonempty (H k ≃* G j))
    (h : ∀ j, {k | Nonempty (H k ≃* G j)}.Infinite) :
    Nonempty ((∀ k, H k) ≃* ∀ p : J × ℕ, G p.1) := by
  choose c hc using hex
  exact nonempty_mulEquiv_pi_prod_of_fibre G H c hc fun j ↦
    (h j).mono fun k hk ↦ huniq _ _ ⟨(hc k).some.symm.trans (Nonempty.some hk)⟩

end Regroup

end TopologyByExample
