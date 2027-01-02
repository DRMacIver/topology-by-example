/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FormulaMeta.InModel
public import TopologyByExample.Forcing.Internal.Part

/-!
# Examples of set comprehension and model membership

These checks exercise composed predicates, bound variables, explicit
parameters and failures where there is no membership proof.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X Y s x : ZFSet.{u}}

example : powersetIn M ZFSet.omega ∈ M := by in_model

example (hx : X ∈ M) : powersetIn M X ∈ M := by in_model

example (hx : X ∈ M) (hs : s ∈ X) (hp : x ∈ s) : ({x} : ZFSet) ∈ M := by in_model

example (hX : X ∈ M) (hY : Y ∈ M) :
    ZFSet.sep (fun x ↦ Adherent X Y x) (powersetIn M X) ∈ M := by in_model

example (S : Space M) (hY : Y ∈ M) :
    ZFSet.sep (fun x ↦ Adherent S.opens Y x) S.carrier ∈ M := by
  in_model [S.carrier_mem, S.opens_mem]

example (hX : X ∈ M) :
    ZFSet.sep (fun U ↦ ∀ x ∈ U, ∃ F ∈ finSubsetsIn M X,
      ∀ y ∈ powersetIn M X, (∀ i ∈ F, i ∈ y ↔ i ∈ x) → y ∈ U)
      (powersetIn M (powersetIn M X)) ∈ M := by in_model

example (hX : X ∈ M) (hY : Y ∈ M) :
    ZFSet.sep (fun x ↦ ZFSet.sep (fun z ↦ z ∈ x) Y ∈ powersetIn M x) X ∈ M := by
  in_model

example (hX : X ∈ M) (hY : Y ∈ powersetIn M X) (hs : s ∈ finSubsetsIn M Y) :
    powersetIn M s ∈ M := by in_model

example (C : CTM.{u}) (hX : X ∈ C.carrier)
    (hs : s ∈ funsIn C.carrier ZFSet.omega X) :
    ZFSet.sep (fun y ↦ ∃ i ∈ ZFSet.omega, apply s i = y) X ∈ C.carrier := by in_model

example (hX : X ∈ M) (hY : Y ∈ M) (hα : x ∈ Y) :
    ZFSet.sep (fun A ↦ HasInjectionIn M A x) X ∈ M := by
  in_model

example (hX : X ∈ M) (g : ZFSet.{u} → ZFSet.{u}) (h : ZFSet.sUnion (g X) ∈ M) :
    ZFSet.sep (fun A ↦ A ∈ ZFSet.sUnion (g X)) X ∈ M := by
  in_model

example (N : Set ZFSet.{u}) [TransitiveModel N] (_hX : X ∈ N)
    (h : ¬ X ∉ M) : powersetIn M X ∈ M := by
  fail_if_success in_model
  have hx : X ∈ M := not_not.mp h
  in_model

example (S : Space M) (p : S.Point) (D : S.Part) :
    D.val \ {p.val} ∈ M := by in_model

example (S : Space M) (D : S.Part) :
    Definable2 M fun x U ↦ U ∈ S.opens ∧ x ∈ U ∧ Adherent S.opens D.val x := by
  in_model

example (S : Space M) (D : S.Part) :
    DefTerm M fun ρ ↦ ZFSet.sep (fun x ↦ x ∈ ρ 0 ∧ x ∈ D.val) S.carrier := by
  in_model

example (S : Space M) (h : s ∈ powersetIn M S.carrier) :
    Definable2 M fun U V ↦ U ∈ S.opens ∧ V = U ∩ s := by
  in_model

example (S : Space M) (D : S.Part) : S.carrier \ D.val ∈ M := by
  let A := S.carrier \ D.val
  change A ∈ M
  in_model

example (h : X ∈ M) (g : ZFSet.{u} → ZFSet.{u}) (hg : ∀ x ∈ M, g x ∈ M) :
    Definable1 M fun y ↦ g X ∈ y := by
  fail_if_success in_model
  in_model [hg X h]

example (h : X ∈ M) : Definable2 M fun x y ↦ x \ y ∈ X := by zfdef

end TopologyByExample.Forcing.Internal
