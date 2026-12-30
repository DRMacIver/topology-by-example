/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Upper
public import TopologyByExample.Spaces.OstaszewskiBridges.ExampleRegular
public import TopologyByExample.Spaces.OstaszewskiUltranormal
public import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.ZeroDimAndScatteredChar

/-!
# The Ostaszewski example has covering dimension two

The centres form an ultranormal space. The resulting zero-dimensional
shrinking on the centres combines with one family for each circle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Example

open OrdinalCombinatorics Ostaszewski

variable (h : Diamond)

theorem upper : CoveringDimLe (Space h) 2 := by
  have := Ostaszewski.ultranormal h
  exact Layers.upper (layout h) (patches h).layout_basis
    Characterisations.coveringDimLe_zero_of_ultranormal

theorem dimension : CoveringDimLe (Space h) 2 ∧ ¬CoveringDimLe (Space h) 1 :=
  ⟨upper h, fun hl ↦ not_dim_one h ⟨hl⟩⟩

theorem finite_dimensional : FiniteDimensionalSpace (Space h) := ⟨2, upper h⟩

end Example

end TopologyByExample.HalfLineBridges
