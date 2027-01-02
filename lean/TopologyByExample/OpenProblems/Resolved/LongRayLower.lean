/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.LowerLongRay

/-!
# The lower set topology on the open long ray

The space is `TopologyByExample.LowerLongRay`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.LongRayLower

open LowerLongRay

/-- **TBE-OP-11657.** There is a homogeneous T₀ space, not T₁, all of whose homeomorphisms have
fixed points, that is not countable dense homogeneous. -/
public theorem op11657 : FrontierMined.HomeomorphismObstructionRowMUA11657 :=
  ⟨LowerLongRay, inferInstance, inferInstance, inferInstance, inferInstance,
    not_countableDenseHomogeneousSpace, not_t1Space⟩

/-- **TBE-OP-11533.** There is a homogeneous T₀ space all of whose homeomorphisms have fixed
points, that is neither bihomogeneous nor countable dense homogeneous, and whose homeomorphism
group is not a topological group in the compact-open topology. -/
public theorem op11533 : FrontierMined.HomeomorphismObstructionRowMUA11533 :=
  ⟨LowerLongRay, inferInstance, inferInstance, not_compactOpenHomeoGroup, inferInstance,
    not_bihomogeneousSpace, inferInstance, not_countableDenseHomogeneousSpace⟩

end TopologyByExample.OpenProblems.Resolved.LongRayLower
