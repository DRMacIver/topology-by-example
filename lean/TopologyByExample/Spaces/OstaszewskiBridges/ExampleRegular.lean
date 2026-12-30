/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Dispersion
public import TopologyByExample.Spaces.OstaszewskiBridges.ExampleHigh

/-!
# The regular part of the Ostaszewski example

The two circles account for quasi-regularity, the closed Gδ
property and a countable dispersion set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Example

open OrdinalCombinatorics Ostaszewski

variable (h : Diamond)

theorem quasi_regular : QuasiRegularSpace (Space h) :=
  Bands.quasi_regular (layout h) (patches h).layout_basis

theorem gdelta : GDeltaSpace (Space h) := by
  have : GDeltaSpace (OstaszewskiSpace h) := GDeltaSpace.of_perfectlyNormal
  exact Bands.gdelta_transfer (layout h) (patches h).layout_basis

theorem dispersion : HasCountableDispersionSet (Space h) :=
  Bands.dispersion (layout h) (patches h).layout_basis

end Example

end TopologyByExample.HalfLineBridges
