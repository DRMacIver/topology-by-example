/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Calculation
public import TopologyByExample.Spaces.OstaszewskiBridges.ExampleCover

/-!
# The free fundamental group on the Ostaszewski centres

The extra charts of the two circles contribute countably many
generators. The remaining charts contribute one per centre, giving
a free group of rank aleph one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Example

open OrdinalCombinatorics Ostaszewski

variable (h : Diamond)

open Bands Cardinal

theorem infinite : Infinite (OstaszewskiSpace h) := by
  by_contra! hf
  exact Ostaszewski.not_lindelof h inferInstance

/-- The fundamental group is free on aleph one generators. -/
theorem calculation : Calculation (layout h) ℵ₁ := by
  have := infinite h
  rw [← cardinal_ostaszewskiSpace h]
  exact calculate (layout h) (patches h).layout_basis

theorem not_abelian : ¬AbelianFundamentalGroupSpace (Space h) := by
  have := infinite h
  have := leaves_infinite (layout h) (patches h).layout_basis
  exact (ordered (layout h)).not_abelian

theorem not_fg : ¬FinitelyGeneratedFundamentalGroupSpace (Space h) := by
  have := infinite h
  have := leaves_infinite (layout h) (patches h).layout_basis
  exact (ordered (layout h)).not_fg_pi

theorem not_fg_homology : ¬FinitelyGeneratedHomologySpace (Space h) := by
  have := infinite h
  have := leaves_infinite (layout h) (patches h).layout_basis
  exact (ordered (layout h)).not_fg_homology

theorem not_trivial : ¬TrivialFirstHomologySpace (Space h) := by
  have := infinite h
  have := leaves_infinite (layout h) (patches h).layout_basis
  exact (ordered (layout h)).not_trivial

end Example

end TopologyByExample.HalfLineBridges
