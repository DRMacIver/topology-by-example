/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Countable
import TopologyByExample.Forcing.Internal.Selector

/-!
# Countability by a definable relation

A set of a transitive model is countable in the model if a definable relation assigns to its members
elements of a countable set, no element being assigned to two members.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A definable injective total relation into a countable set shows countability. -/
theorem SouslinPair.countable_of_relation {P Q : ZFSet.{u}} (hP : P ∈ M) (hQ : Q ∈ M)
    (hc : IsCountableIn M Q) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R)
    (ht : ∀ p ∈ P, ∃ q ∈ Q, R p q) (hi : ∀ p ∈ P, ∀ p' ∈ P, ∀ q ∈ Q, R p q → R p' q → p = p') :
    IsCountableIn M P := by
  obtain ⟨F, hF, hf, hs⟩ := exists_selector_of_definable hP hQ hR ht
  refine isCountableIn_of_hasInjectionIn hP hQ ⟨F, hF, hf, ?_⟩ hc
  intro p hp p' hp' q hq h h'
  have e := apply_eq_of_mem (isFunction_of_isFunc hf) h
  have e' := apply_eq_of_mem (isFunction_of_isFunc hf) h'
  exact hi p hp p' hp' q hq (e ▸ hs p hp) (e' ▸ hs p' hp')

end TopologyByExample.Forcing
