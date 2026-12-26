/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reading.ProdCCC
public import TopologyByExample.Forcing.Capture.Steps.Wide.Closed
public import TopologyByExample.Forcing.Capture.Frame.Events.Global
public import TopologyByExample.Forcing.Capture.Frame.Events.Indexed

/-!
# Countably many possible labels

Suppose some labels appear along a generic filter, and altogether they
form a countable set in each extension. If the forcing is ccc then one
countable set in the ground model covers every possibility.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CapturePatterns

variable {M : CTM.{u}} {G H H' : Set ZFSet.{u}}
variable {X B p q x y z : ZFSet.{u}}

variable {P : ForcingPoset M.carrier} {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A countable set of values of a definable relation below all conditions
in a generic filter can be covered uniformly. -/
theorem possible (hc : HasCCC M.carrier P) (hx : X ∈ M.carrier) (hr : Definable2 M.carrier R)
    (hd : ∀ p q, P.Le q p → ∀ x, R p x → R q x)
    (hthin : ∀ G (hG : IsGeneric P G), ∃ A ∈ (M.extend P hG).carrier, A ⊆ X ∧
      IsCountableIn (M.extend P hG).carrier A ∧ ∀ p ∈ G, ∀ x ∈ X, R p x → x ∈ A) :
    ∃ B ∈ M.carrier, B ⊆ X ∧ IsCountableIn M.carrier B ∧ ∀ p ∈ P.P, ∀ x ∈ X, R p x → x ∈ B :=
  Boolean.Reading.possible_of_ccc hc hx hr hd hthin

end TopologyByExample.Forcing.CaptureWide
