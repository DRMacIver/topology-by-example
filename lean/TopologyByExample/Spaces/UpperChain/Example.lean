/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitCompactum.Alpha
public import TopologyByExample.Spaces.UpperChain.Order
public import TopologyByExample.Spaces.UpperChain.Alpha
public import TopologyByExample.Spaces.UpperChain.Local

/-!
# The splitting compactum below a Scott chain

The closed lower space prevents pseudoradiality. The chain removes
isolated points while preserving the α₃ property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.SplitChain

/-- The splitting compactum with an upper Scott chain. -/
abbrev Point := UpperChain.Point SplitCompactum.Point

theorem alphaThree : Alpha.Space .three Point :=
  UpperChain.alphaThree SplitCompactum.alphaThree

theorem noBeta : ¬ContainsBetaNat Point :=
  UpperChain.noBeta SplitCompactum.noBeta

theorem not_pseudo : ¬RadialMore.Pseudo Point :=
  UpperChain.not_pseudo SplitCompactum.not_pseudo

theorem cardinal : #Point ≤ 2 ^ continuum :=
  UpperChain.cardinal SplitCompactum.cardinal

theorem countableDimensional : CountableDimensionalSpace Point := by
  have := SplitCompactum.zeroDimensional
  exact UpperChain.countableDimensional

end TopologyByExample.SplitChain
