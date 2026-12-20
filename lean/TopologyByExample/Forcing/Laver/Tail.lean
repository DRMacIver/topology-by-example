/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LaverModel

/-!
# Tail localisation in the Laver iteration

A bound at a given stage determines the range of lists that the
earlier model needs to capture. The width of the lists comes from
the original ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- Localise an arbitrary real of the final extension at a stage of
the iteration wherever it is bounded by a real of that stage. -/
@[expose] def LaverAgreementTail (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (laverIterPoset M) G) : Prop :=
  ∀ δ (hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)),
    let Nδ := M.extend (csIterPoset M (laverIterSpec M) hδ) (laverStageGeneric_isGeneric M hδ hG)
    let MG := M.extend (laverIterPoset M) hG
    haveI : TransitiveModel Nδ.carrier := Nδ.model
    haveI : TransitiveModel MG.carrier := MG.model
    ∀ f ∈ omegaFunsIn Nδ.carrier, ∀ g ∈ omegaFunsIn MG.carrier,
      ∃ w ∈ omegaFunsIn M.carrier, ∃ A ∈ Nδ.carrier, IsFunction A ∧ dom A = ZFSet.omega ∧
        ∀ n ∈ ZFSet.omega, apply A n ⊆ insert (apply f n) (apply f n) ∧
          HasInjectionIn Nδ.carrier (apply A n) (apply w n) ∧
          (apply g n ⊆ apply f n → apply g n ∈ apply A n)

end TopologyByExample.Forcing
