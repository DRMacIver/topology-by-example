/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactPsiSlice
public import TopologyByExample.Theorems.AlphaInfinity
public import TopologyByExample.Theorems.AlphaOnePointSubmeta
public import TopologyByExample.Theorems.AlphaOnePointUniform
import TopologyByExample.Theorems.LeafBundle026
import TopologyByExample.Theorems.Refinements

/-!
# Consequences of the labelled Ψ-space obstruction at infinity

Three ways to guarantee the third α-property at infinity exclude
submetrizability, Dieudonné completeness and countable paracompactness
of the ground space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.Alpha.Slice

private theorem ground_weak : WeaklyLocallyCompactSpace Ground := by
  have : PrespectralSpace Ground := family.compactOpenBasis
  infer_instance

private theorem ground_three : Space .three Ground :=
  two_three (one_two firstCountable)

/-- The labelled family does not have a submetrizable Ψ-space. -/
theorem not_submetrizable : ¬SubmetrizableSpace Ground := by
  have := ground_weak
  exact fun _ ↦ compact_not_three three_onePoint_submetrizable

/-- No compatible uniformity on the Ψ-space is complete. -/
theorem not_dieudonne : ¬DieudonneCompleteSpace Ground := by
  have := ground_weak
  have := ground_three
  exact fun _ ↦ compact_not_three three_onePoint_dieudonne

/-- Countable paracompactness would suffice for selection at infinity. -/
theorem not_countablyParacompact : ¬CountablyParacompactSpace Ground := by
  have := ground_weak
  have := ground_three
  have := family.developable
  have : SubparacompactSpace Ground := Develop.subparacompact
  have : SubmetacompactSpace Ground := submeta_of_subpara
  exact fun _ ↦ compact_not_three three_onePoint_submeta

end TopologyByExample.Alpha.Slice
