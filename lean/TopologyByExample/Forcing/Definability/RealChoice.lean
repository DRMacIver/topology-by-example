/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.CountableChoice

/-!
# Countable choice for sets of reals

A real is a subset of ω. A sequence of nonempty sets of reals can be presented
by its incidence relation. We quantify over relations in the model. Padding the
unused indices and decoding via an injection allows any countable domain and
any target which embeds in the reals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- ACω(ℝ), stated so that it can be used as an additional model hypothesis. -/
def RealChoiceIn (M : Set ZFSet.{u}) : Prop :=
  ∀ X ∈ M, (∀ x ∈ X, x ⊆ ZFSet.omega) → ChoiceOn M ZFSet.omega X

variable {M : Set ZFSet.{u}}

theorem CountableChoiceIn.reals [TransitiveZF M] (h : CountableChoiceIn M) : RealChoiceIn M :=
  fun X hX _ ↦ h _ omega_mem isCountableIn_omega X hX

instance ModelOf.withRealChoice [h : ModelOf CountableChoiceIn M] :
    ModelOf RealChoiceIn M where
  holds := h.holds.reals

variable [TransitiveZF M]

/-- A definable specification of the nth set of candidate reals suffices. -/
theorem RealChoiceIn.reals (h : RealChoiceIn M) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hp : Definable2 M P) (ht : ∀ n ∈ ZFSet.omega, ∃ x ∈ powersetIn M ZFSet.omega, P n x) :
    ∃ f ∈ M, ZFSet.IsFunc ZFSet.omega (powersetIn M ZFSet.omega) f ∧
      ∀ n ∈ ZFSet.omega, P n (apply f n) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  exact (h _ (powersetIn_mem hw) fun _ hx ↦ ((mem_powersetIn hw).mp hx).2).select
    hw (powersetIn_mem hw) hp ht

/-- Pull the principle back along an injection of the target into the reals. -/
theorem RealChoiceIn.choiceOn (h : RealChoiceIn M) {I X : ZFSet.{u}} (hi : I ∈ M)
    (hc : IsCountableIn M I) (hx : X ∈ M) (hs : HasInjectionIn M X (powersetIn M ZFSet.omega)) :
    ChoiceOn M I X := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  exact (h _ (powersetIn_mem hw) fun _ hy ↦ ((mem_powersetIn hw).mp hy).2).pullback
    hi hw hx (powersetIn_mem hw) hc hs

/-- Countable choice for reals applies to sets admitting an internal real code. -/
theorem RealChoiceIn.select (h : RealChoiceIn M) {I X : ZFSet.{u}}
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hi : I ∈ M) (hc : IsCountableIn M I) (hx : X ∈ M)
    (hs : HasInjectionIn M X (powersetIn M ZFSet.omega))
    (hp : Definable2 M P) (ht : ∀ i ∈ I, ∃ x ∈ X, P i x) :
    ∃ f ∈ M, ZFSet.IsFunc I X f ∧ ∀ i ∈ I, P i (apply f i) :=
  (h.choiceOn hi hc hx hs).select hi hx hp ht

end TopologyByExample.Forcing
