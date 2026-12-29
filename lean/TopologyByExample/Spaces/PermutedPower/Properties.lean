/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PermutedPower.Fixed
public import TopologyByExample.Spaces.PermutedPower.Torsion
public import TopologyByExample.Spaces.PermutedPower.Manifold
public import TopologyByExample.Spaces.PermutedPower.Group
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Fixed points and torsion in the permuted power bundle

All self-maps have positive Lefschetz number. Although first homology
vanishes, fifth homology has torsion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.PermutedPower

theorem not_torsionFree : ¬TorsionFreeHomologySpace Space := by
  intro h
  obtain ⟨z, hz, ht⟩ := fifth
  exact hz (h.out 5 z 2 (by decide) (by simpa only [two_zsmul, two_nsmul] using ht))

theorem fixedPoint : FixedPointProperty Space := by
  have := compact
  have := cw
  constructor
  intro f hf
  exact Lefschetz.lefschetz ⟨f, hf⟩ (positive _).ne'

assert_standard_axioms fixedPoint
assert_standard_axioms not_torsionFree

end TopologyByExample.TriangleGroups.PermutedPower
