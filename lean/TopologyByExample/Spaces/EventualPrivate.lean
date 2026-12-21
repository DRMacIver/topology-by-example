/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EventualSigns
public import TopologyByExample.Theorems.EventualTests
public import TopologyByExample.Theorems.PrivateFiniteTests

/-!
# The private extension of the space of eventual signs

The extension has only finitely many orbits. Fixing isolated leaves
controls the signs on any prescribed finite set of coordinates, so the
compact-open topology makes the homeomorphisms a topological group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

/-- The private extension works for any finite group of labels. -/
theorem EventualLabels.privateCompactOpen {G : Type} [Group G] [Finite G] :
    CompactOpenHomeoGroup (PrivateExtension (EventualLabels.Space G)) := by
  have := EventualLabels.t0 (G := G)
  exact PrivateExtension.compactOpen_of_finite_tests EventualLabels.finite_tests

namespace EventualSigns

theorem t0 : T0Space Space := EventualLabels.t0

theorem privateNonempty : Nonempty (PrivateExtension Space) := by
  obtain ⟨x⟩ := nonempty
  exact ⟨PrivateExtension.base x⟩

theorem privateCompactOpen : CompactOpenHomeoGroup (PrivateExtension Space) :=
  EventualLabels.privateCompactOpen

end EventualSigns

end TopologyByExample
