/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KatowiceStudyClopens

/-!
# Cardinalities of representatives modulo finite sets

An order isomorphism modulo finite sets preserves the cardinality of
every infinite representative. Restrict the isomorphism to the principal
lower interval and use the Katowice theorem of Rodrigues.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal PaperOmegaStar

namespace TopologyByExample.DiscreteRemainder

universe u v

variable {X : Type u} {Y : Type v}

/-- A map preserving and reflecting almost inclusion and surjective
modulo finite sets descends to an isomorphism of quotient orders. -/
public noncomputable def orderIsoOfRepresentatives (e : RepIso X Y) :
    ModFin X ≃o ModFin Y := by
  let f : ModFin X → ModFin Y := Quotient.lift (fun A ↦ modFinMk (e A)) (by
    intro A B h
    exact (modFinMk_eq_iff _ _).mpr ⟨(e.order A B).mpr h.1, (e.order B A).mpr h.2⟩)
  have hinj : Function.Injective f := by
    intro a b
    obtain ⟨A, rfl⟩ := modFinMk_surjective a
    obtain ⟨B, rfl⟩ := modFinMk_surjective b
    change modFinMk (e A) = modFinMk (e B) → _
    rw [modFinMk_eq_iff, modFinMk_eq_iff, e.order, e.order]
    exact id
  have hsurj : Function.Surjective f := by
    intro b
    obtain ⟨B, rfl⟩ := modFinMk_surjective b
    obtain ⟨A, h⟩ := e.onto B
    exact ⟨modFinMk A, (modFinMk_eq_iff (e A) B).mpr h⟩
  refine ⟨Equiv.ofBijective f ⟨hinj, hsurj⟩, ?_⟩
  intro a b
  obtain ⟨A, rfl⟩ := modFinMk_surjective a
  obtain ⟨B, rfl⟩ := modFinMk_surjective b
  exact e.order A B

/-- Restrict an order isomorphism to the powersets of corresponding
representatives, including the case of finite representatives. -/
public noncomputable def restrictModFinIso (e : ModFin X ≃o ModFin Y) {A : Set X} {B : Set Y}
    (he : e (modFinMk A) = modFinMk B) : ModFin A ≃o ModFin B := by
  let f := RepIso.ofOrderIso e
  have eq : modFinMk (f A) = modFinMk B :=
    (Classical.choose_spec (modFinMk_surjective (e (modFinMk A)))).trans he
  obtain ⟨h, k⟩ := (modFinMk_eq_iff _ _).mp eq
  exact orderIsoOfRepresentatives (f.restrict A B h k)

/-- The reduction to the two smallest infinite cardinals at the level
of powerset quotients, before applying the grid obstruction. -/
public theorem modFin_reduction [Infinite X] [Infinite Y]
    (h : Cardinal.lift.{v} #X ≠ Cardinal.lift.{u} #Y) (e : ModFin X ≃o ModFin Y) :
    Nonempty (ModFin ℕ ≃o ModFin PaperOmegaStar.OmegaOne) := by
  by_contra hcore
  apply h
  refine lift_cardinal_eq_of_repIso_of_core ?_ (RepIso.ofOrderIso e)
  rintro ⟨g⟩
  exact hcore ⟨(orderIsoOfRepresentatives g).symm⟩

/-- Isomorphic powersets modulo finite sets characterise equality of
infinite cardinalities. -/
public theorem modFin_iso_iff [Infinite X] [Infinite Y] :
    Nonempty (ModFin X ≃o ModFin Y) ↔ Cardinal.lift.{v} #X = Cardinal.lift.{u} #Y := by
  constructor
  · rintro ⟨e⟩
    exact lift_cardinal_eq_of_repIso_of_core no_repIso_omegaOne (RepIso.ofOrderIso e)
  · intro h
    obtain ⟨e⟩ := (homeomorphic_iff (X := X) (Y := Y)).mpr h
    exact ⟨(modFinClopens X).trans ((clopensPullback e.symm).trans (modFinClopens Y).symm)⟩

/-- The image class of an infinite representative has representatives of
the same size, independently of the choice of representatives. -/
public theorem mk_eq_of_modFin_iso (e : ModFin X ≃o ModFin Y) {A : Set X} {B : Set Y}
    (ha : A.Infinite) (he : e (modFinMk A) = modFinMk B) :
    Cardinal.lift.{v} #A = Cardinal.lift.{u} #B := by
  let f := RepIso.ofOrderIso e
  have eq : modFinMk (f A) = modFinMk B :=
    (Classical.choose_spec (modFinMk_surjective (e (modFinMk A)))).trans he
  obtain ⟨h, k⟩ := (modFinMk_eq_iff _ _).mp eq
  have hb : B.Infinite := fun hf ↦ ha ((f.finite_iff A).mp (finite_of_almost h hf))
  have : Infinite A := infinite_coe_iff.mpr ha
  have : Infinite B := infinite_coe_iff.mpr hb
  exact lift_cardinal_eq_of_repIso_of_core no_repIso_omegaOne (f.restrict A B h k)

end TopologyByExample.DiscreteRemainder
