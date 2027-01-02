/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.PeriodicMotion.Space

/-!
# An affine space with discontinuous compact-open operations

The countable Hausdorff space of affine motions in which compact sets are finite.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov. Reorganised as an adapter to the library by Claude (Anthropic's AI model)
working under the direction of David R. MacIver.
-/

public section

open TopologyByExample.PeriodicMotion TopologyByExample.PeriodicMotion.Space
open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.Motion

/-- TBE-OP-6270. The countable Hausdorff affine space with finite compact sets. -/
theorem op6270 : HomeomorphismProfile00001011101100001101000 :=
  ⟨Space ⟨false, false, true, false⟩, inferInstance, inferInstance, inferInstance,
    not_compactSpace _, t2Space rfl, inferInstance, not_metrizableSpace _,
    not_countableHomeomorphismGroup _, not_compactOpenHomeoGroup rfl,
    not_homeomorphismFixedPointProperty rfl, not_stronglyLocallyHomogeneousSpace _,
    not_countableDenseHomogeneousSpace rfl, not_admitsTopologicalGroupStructure _⟩

end TopologyByExample.OpenProblems.Resolved.Motion
