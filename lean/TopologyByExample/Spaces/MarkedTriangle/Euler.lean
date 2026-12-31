/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Marking
public import TopologyByExample.Spaces.TrianglePair.Homology
public import TopologyByExample.Theorems.SparseTwin029

/-!
# Positive Euler characteristic of the marked cover

Forgetting the marking is a finite covering of degree 221.
The original manifold has positive Euler characteristic, and
multiplication by the sheet count preserves positivity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Marked

open CWComplexes Module

theorem euler : HasEuler Space
    (221 * (2 + (finrank ℚ (SingularHomology ℚ PairedPlanes.Space 2) : ℤ))) := by
  have := PairedPlanes.cw
  have := PairedPlanes.compact
  obtain ⟨z, h, k⟩ := covering_compact_cw_euler forget_covering degree
  rw [h.unique PairedPlanes.euler] at k
  exact k

theorem not_eulerZero : ¬EulerCharacteristicZeroSpace Space := by
  intro h
  have := (HasEulerOver.zero_iff euler).mp h
  omega

assert_standard_axioms euler

end TopologyByExample.TriangleGroups.Marked
