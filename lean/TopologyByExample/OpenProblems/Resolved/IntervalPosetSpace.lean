/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.IntervalPoset.Space

/-!
# The lower set topology on the intervals of the open long ray

The space is `TopologyByExample.IntervalLongRay`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.IntervalPosetSpace

open IntervalLongRay

/-- **TBE-OP-11562**: some homogeneous space satisfies T₀ and not T₁, each of its homeomorphisms
has a fixed point, the homeomorphisms form a topological group in the compact-open topology, and
the space is not strongly locally homogeneous. -/
theorem op11562 : FrontierMined.HomeomorphismObstructionRowMUA11562 :=
  ⟨IntervalLongRay, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    not_stronglyLocallyHomogeneousSpace, not_t1Space⟩

end TopologyByExample.OpenProblems.Resolved.IntervalPosetSpace
