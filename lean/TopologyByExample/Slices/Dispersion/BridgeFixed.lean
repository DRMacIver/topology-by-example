/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Bridge
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesAtlasBase

/-!
# Fixed points and dispersion sets of bridges

The fixed-point proof only needs the wedge transfer at specified points. This lets us
use the interval fixed-point theorem twice, without a separation condition on either end.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PilotBridge

open WedgeAt

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {a : X} {b : Y}

open PolishSpaces

/-- A self-map of the bridge must have a fixed point iff the factors have this property. -/
theorem fixedPointProperty_iff (a : X) (b : Y) :
    FixedPointProperty (Space a b) ↔ FixedPointProperty X ∧ FixedPointProperty Y :=
  distribute unitInterval_fixedPointProperty
    (wedgeAt_fixedPointProperty_iff (x₀ := a) (y₀ := (0 : I)))
    (wedgeAt_fixedPointProperty_iff (x₀ := b) (y₀ := (0 : I)))
    (wedgeAt_fixedPointProperty_iff (x₀ := tip a) (y₀ := tip b))

/-- A bridge admits a countable dispersion set exactly when both factors do. -/
theorem hasCountableDispersionSet_iff (ha : IsClosed ({a} : Set X))
    (hb : IsClosed ({b} : Set Y)) :
    HasCountableDispersionSet (Space a b) ↔
      HasCountableDispersionSet X ∧ HasCountableDispersionSet Y := by
  have := unitInterval_embeddableInRealLine
  exact distribute (embeddableInRealLine_hasCountableDispersionSet (X := I))
    (wedgeAt_hasCountableDispersionSet_iff ha isClosed_singleton)
    (wedgeAt_hasCountableDispersionSet_iff hb isClosed_singleton)
    (wedgeAt_hasCountableDispersionSet_iff (closed_tip ha) (closed_tip hb))

end TopologyByExample.PilotBridge
