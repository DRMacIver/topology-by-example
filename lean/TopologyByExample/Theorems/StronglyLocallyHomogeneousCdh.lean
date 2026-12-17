/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import Mathlib.Tactic.TypeStar

/-!
# Strongly locally homogeneous completely metrizable spaces are countable dense homogeneous

A completely metrizable strongly locally homogeneous space is countable dense homogeneous. This is
a classical fact; here it is obtained directly from the library's local-bump criterion
`PolishSpaces.cdh_of_local_bump_homeomorphs`,
whose hypothesis is a weak form of strong local homogeneity: given a point `x` and an open set
`W ∋ x`, strong local homogeneity provides an open `U` with `x ∈ U ⊆ W` such that any two points
of `U` are exchanged by a homeomorphism fixing the complement of `U`, hence the complement of `W`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.StronglyLocallyHomogeneousCdh

open TopologyByExample TopologicalSpace

/-- A completely metrizable strongly locally homogeneous space is countable dense homogeneous. -/
theorem countableDenseHomogeneous_of_stronglyLocallyHomogeneous {X : Type*}
    [TopologicalSpace X] [IsCompletelyMetrizableSpace X] [StronglyLocallyHomogeneousSpace X] :
    CountableDenseHomogeneousSpace X := by
  refine PolishSpaces.cdh_of_local_bump_homeomorphs fun x W hWo hxW ↦ ?_
  obtain ⟨U, hUo, hxU, hUW, hU⟩ := StronglyLocallyHomogeneousSpace.out x W hWo hxW
  refine ⟨U, hUo, hxU, hUW, fun y hy ↦ ?_⟩
  obtain ⟨h, hxy, hfix⟩ := hU x hxU y hy
  exact ⟨h, hxy, fun z hz ↦ hfix z fun hzU ↦ hz (hUW hzU)⟩

end TopologyByExample.OpenProblems.Solutions.StronglyLocallyHomogeneousCdh
