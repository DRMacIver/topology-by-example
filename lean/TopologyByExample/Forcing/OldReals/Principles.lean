/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OldReals.Basic

/-!
# The four hypotheses used for the product example

The family D need not contain every real. It suffices that it has
the closure, domination and localisation properties of the old reals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample

open CardinalCharacteristics
open scoped Cardinal

/-- A joint hypothesis realised by adding ℵ₁ random reals over a model
of Martin's axiom at ℵ₁ with continuum ℵ₂. -/
def Alpha.RandomPrinciples : Prop :=
  (∃ D, Forcing.OldReals.Basis D) ∧ (𝔠 : Cardinal.{0}) = ℵ_ 2 ∧
    ℵ₁ < boundingNumber ∧ nullUniformityNumber = ℵ₁

end TopologyByExample
