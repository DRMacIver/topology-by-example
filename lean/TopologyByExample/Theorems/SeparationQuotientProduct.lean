/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Inseparable
public import Mathlib.Topology.Maps.OpenQuotient
public import Mathlib.Topology.Separation.Basic
public import Mathlib.SetTheory.Cardinal.Defs

/-!
# Separation quotients of products, and splitting off an indiscrete factor

* `SeparationQuotient.nonempty_homeomorph_prod_of_equiv`,
  `SeparationQuotient.nonempty_homeomorph_prod_of_lift_mk_eq`: a space all of whose
  inseparability classes have the cardinality of an indiscrete space `K` is homeomorphic to
  `SeparationQuotient X × K`;
* `SeparationQuotient.piHomeomorph`, `SeparationQuotient.prodHomeomorph`: the separation quotient
  of a product is the product of the separation quotients;
* `SeparationQuotient.connectedSpace_iff`, `SeparationQuotient.preconnectedSpace_iff`: the
  separation quotient is (pre)connected if and only if the space is; the separation quotient of a
  finite space is finite (`SeparationQuotient.instFinite`), and it is always T₀;
* `SeparationQuotient.homeomorphOfT0Space`: a T₀ space is homeomorphic to its separation
  quotient.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace SeparationQuotient

universe u v w

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

section Indiscrete

variable {K : Type w} [TopologicalSpace K] [IndiscreteTopology K]

/-- If every inseparability class of `X` is equivalent, as a type, to an indiscrete space `K`,
then `X` is homeomorphic to `SeparationQuotient X × K`, by a homeomorphism whose first
component is `SeparationQuotient.mk`. -/
theorem exists_homeomorph_prod_of_equiv (h : ∀ x : X, Nonempty ({y // Inseparable x y} ≃ K)) :
    ∃ e : X ≃ₜ SeparationQuotient X × K, ∀ x, (e x).1 = mk x := by
  have hc : ∀ c : SeparationQuotient X, Nonempty ({y : X // mk y = c} ≃ K) := by
    intro c
    obtain ⟨x, rfl⟩ := surjective_mk c
    obtain ⟨e⟩ := h x
    exact ⟨(Equiv.subtypeEquivRight fun y => by rw [mk_eq_mk]; exact
      ⟨Inseparable.symm, Inseparable.symm⟩).trans e⟩
  let f : X ≃ SeparationQuotient X × K :=
    (Equiv.sigmaFiberEquiv mk).symm.trans
      ((Equiv.sigmaCongrRight fun c => (hc c).some).trans (Equiv.sigmaEquivProd _ _))
  have hf1 : ∀ x, (f x).1 = mk x := fun x => rfl
  have hfc : Continuous f :=
    continuous_prodMk.2 ⟨continuous_mk.congr fun x => (hf1 x).symm,
      continuous_of_indiscreteTopology⟩
  have hfi : IsInducing f :=
    IsInducing.of_comp hfc continuous_fst (by
      have : Prod.fst ∘ f = mk := funext hf1
      rw [this]
      exact isInducing_mk)
  exact ⟨f.toHomeomorphOfIsInducing hfi, hf1⟩

/-- If every inseparability class of `X` is equivalent, as a type, to an indiscrete space `K`,
then `X` is homeomorphic to `SeparationQuotient X × K`. -/
theorem nonempty_homeomorph_prod_of_equiv (h : ∀ x : X, Nonempty ({y // Inseparable x y} ≃ K)) :
    Nonempty (X ≃ₜ SeparationQuotient X × K) :=
  let ⟨e, _⟩ := exists_homeomorph_prod_of_equiv h
  ⟨e⟩

/-- If every inseparability class of `X` has the cardinality of an indiscrete space `K`, then
`X` is homeomorphic to `SeparationQuotient X × K`. -/
theorem nonempty_homeomorph_prod_of_lift_mk_eq
    (h : ∀ x : X, Cardinal.lift.{w} (Cardinal.mk {y // Inseparable x y}) =
      Cardinal.lift.{u} (Cardinal.mk K)) :
    Nonempty (X ≃ₜ SeparationQuotient X × K) :=
  nonempty_homeomorph_prod_of_equiv fun x => Cardinal.lift_mk_eq'.1 (h x)

end Indiscrete

section Pi

variable {ι : Type*} {A : ι → Type*} [∀ i, TopologicalSpace (A i)]

/-- The canonical map from the separation quotient of a product to the product of the
separation quotients. -/
def piMap : SeparationQuotient (∀ i, A i) → ∀ i, SeparationQuotient (A i) :=
  lift (fun x i => mk (x i)) fun _ _ h => funext fun i => mk_eq_mk.2 (inseparable_pi.1 h i)

/-- `piMap` sends the class of `x` to the family of classes of its coordinates. -/
@[simp]
theorem piMap_mk (x : ∀ i, A i) : piMap (mk x) = fun i => mk (x i) := rfl

/-- `piMap` is continuous. -/
theorem continuous_piMap : Continuous (piMap : SeparationQuotient (∀ i, A i) → _) :=
  continuous_lift (continuous_pi fun i => continuous_mk.comp (continuous_apply i))

/-- `piMap` is a bijection: points of a product are inseparable iff their coordinates are. -/
theorem piMap_bijective : Bijective (piMap : SeparationQuotient (∀ i, A i) → _) := by
  refine ⟨fun a b hab => ?_, fun y => ?_⟩
  · obtain ⟨x, rfl⟩ := surjective_mk a
    obtain ⟨z, rfl⟩ := surjective_mk b
    exact mk_eq_mk.2 <| inseparable_pi.2 fun i => mk_eq_mk.1 (congrFun hab i)
  · choose x hx using fun i => surjective_mk (y i)
    exact ⟨mk x, funext hx⟩

/-- `piMap` is an open map. -/
theorem isOpenMap_piMap : IsOpenMap (piMap : SeparationQuotient (∀ i, A i) → _) :=
  IsOpenMap.of_comp continuous_mk surjective_mk
    (IsOpenMap.piMap (fun _ => isOpenMap_mk) (.of_forall fun _ => surjective_mk))

/-- The separation quotient of a product is homeomorphic to the product of the separation
quotients. -/
def piHomeomorph : SeparationQuotient (∀ i, A i) ≃ₜ ∀ i, SeparationQuotient (A i) :=
  (Equiv.ofBijective _ piMap_bijective).toHomeomorphOfContinuousOpen continuous_piMap
    isOpenMap_piMap

/-- `piHomeomorph` sends the class of `x` to the family of classes of its coordinates. -/
@[simp]
theorem piHomeomorph_mk (x : ∀ i, A i) : piHomeomorph (mk x) = fun i => mk (x i) := rfl

end Pi

section Prod

/-- The canonical map from the separation quotient of a binary product to the product of the
separation quotients. -/
def prodMap : SeparationQuotient (X × Y) → SeparationQuotient X × SeparationQuotient Y :=
  lift (fun x => (mk x.1, mk x.2)) fun _ _ h =>
    Prod.ext (mk_eq_mk.2 (h.map continuous_fst)) (mk_eq_mk.2 (h.map continuous_snd))

/-- `prodMap` sends the class of `x` to the pair of classes of its coordinates. -/
@[simp]
theorem prodMap_mk (x : X × Y) : prodMap (mk x) = (mk x.1, mk x.2) := rfl

/-- `prodMap` is continuous. -/
theorem continuous_prodMap : Continuous (prodMap : SeparationQuotient (X × Y) → _) :=
  continuous_lift <|
    (continuous_mk.comp continuous_fst).prodMk (continuous_mk.comp continuous_snd)

/-- `prodMap` is a bijection. -/
theorem prodMap_bijective : Bijective (prodMap : SeparationQuotient (X × Y) → _) := by
  refine ⟨fun a b hab => ?_, fun y => ?_⟩
  · obtain ⟨x, rfl⟩ := surjective_mk a
    obtain ⟨z, rfl⟩ := surjective_mk b
    simp only [prodMap_mk, Prod.mk.injEq, mk_eq_mk] at hab
    exact mk_eq_mk.2 (hab.1.prod hab.2)
  · obtain ⟨x, hx⟩ := surjective_mk y.1
    obtain ⟨z, hz⟩ := surjective_mk y.2
    exact ⟨mk (x, z), Prod.ext hx hz⟩

/-- `prodMap` is an open map. -/
theorem isOpenMap_prodMap : IsOpenMap (prodMap : SeparationQuotient (X × Y) → _) :=
  IsOpenMap.of_comp continuous_mk surjective_mk (isOpenMap_mk.prodMap isOpenMap_mk)

/-- The separation quotient of a binary product is homeomorphic to the product of the separation
quotients. -/
def prodHomeomorph :
    SeparationQuotient (X × Y) ≃ₜ SeparationQuotient X × SeparationQuotient Y :=
  (Equiv.ofBijective _ prodMap_bijective).toHomeomorphOfContinuousOpen continuous_prodMap
    isOpenMap_prodMap

/-- `prodHomeomorph` sends the class of `x` to the pair of classes of its coordinates. -/
@[simp]
theorem prodHomeomorph_mk (x : X × Y) : prodHomeomorph (mk x) = (mk x.1, mk x.2) := rfl

end Prod

section Connected

/-- The separation quotient of a space is preconnected if and only if the space is. -/
theorem preconnectedSpace_iff :
    PreconnectedSpace (SeparationQuotient X) ↔ PreconnectedSpace X := by
  rw [preconnectedSpace_iff_univ, preconnectedSpace_iff_univ, ← range_mk, ← image_univ,
    isInducing_mk.isPreconnected_image]

/-- The separation quotient of a space is connected if and only if the space is. -/
theorem connectedSpace_iff : ConnectedSpace (SeparationQuotient X) ↔ ConnectedSpace X := by
  refine ⟨fun h => ?_, fun _ => surjective_mk.connectedSpace continuous_mk⟩
  obtain ⟨c⟩ := h.toNonempty
  obtain ⟨x, -⟩ := surjective_mk c
  exact { toPreconnectedSpace := preconnectedSpace_iff.1 h.toPreconnectedSpace
          toNonempty := ⟨x⟩ }

/-- The separation quotient of a connected space is connected. -/
instance instConnectedSpace [ConnectedSpace X] : ConnectedSpace (SeparationQuotient X) :=
  connectedSpace_iff.2 ‹_›

/-- The separation quotient of a finite space is finite. -/
instance instFinite [Finite X] : Finite (SeparationQuotient X) :=
  Finite.of_surjective _ surjective_mk

end Connected

/-- A T₀ space is homeomorphic to its separation quotient, by `SeparationQuotient.mk`. -/
def homeomorphOfT0Space [T0Space X] : X ≃ₜ SeparationQuotient X :=
  (Equiv.ofBijective mk ⟨fun _ _ h => (mk_eq_mk.1 h).eq, surjective_mk⟩)
    |>.toHomeomorphOfContinuousOpen continuous_mk isOpenMap_mk

/-- `homeomorphOfT0Space` is `SeparationQuotient.mk`. -/
@[simp]
theorem homeomorphOfT0Space_apply [T0Space X] (x : X) : homeomorphOfT0Space x = mk x := rfl

end SeparationQuotient
