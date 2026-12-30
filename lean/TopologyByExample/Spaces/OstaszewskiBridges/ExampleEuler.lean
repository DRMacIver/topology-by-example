/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Rational
public import TopologyByExample.Spaces.OstaszewskiBridges.ExampleOrbits

/-!
# First rational homology of the Ostaszewski example

The basis of integral first homology remains a basis over the
rationals. This rules out vanishing Euler characteristic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Example

open OrdinalCombinatorics Ostaszewski

variable (h : Diamond)

open Bands

theorem rational_first :
    Nonempty (Module.Basis (Index (layout h)) ℚ (SingularHomology ℚ (Space h) 1)) := by
  obtain ⟨e⟩ := (calculation h).2.2.2.1
  exact rational_basis 0 e

theorem no_euler : ¬EulerCharacteristicZeroSpace (Space h) := by
  have := infinite h
  have := leaves_infinite (layout h) (patches h).layout_basis
  obtain ⟨e⟩ := (calculation h).2.2.2.1
  exact not_euler 0 e

end Example

end TopologyByExample.HalfLineBridges
