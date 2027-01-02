/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.PeriodicMotion.Space

/-!
# Four hyperconnected spaces of periodic motions

The countable hyperconnected spaces of affine and projective motions.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov. Reorganised as an adapter to the library by Claude (Anthropic's AI model)
working under the direction of David R. MacIver.
-/

public section

open TopologyByExample.PeriodicMotion TopologyByExample.PeriodicMotion.Space
open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.Motion

/-- TBE-OP-6267. The countable hyperconnected affine space with finite compact sets. -/
theorem op6267 : HomeomorphismProfile00001011101100001001000 :=
  ⟨Space ⟨false, false, false, false⟩, inferInstance, inferInstance, inferInstance,
    not_compactSpace _, not_t2Space rfl, inferInstance, not_countableHomeomorphismGroup _,
    not_compactOpenHomeoGroup rfl, not_homeomorphismFixedPointProperty rfl,
    not_stronglyLocallyHomogeneousSpace _, not_countableDenseHomogeneousSpace rfl⟩

/-- TBE-OP-6311. The countable hyperconnected affine space with a compact test set. -/
theorem op6311 : HomeomorphismProfile00001111101100001001000 :=
  ⟨Space ⟨false, false, false, true⟩, inferInstance, inferInstance, inferInstance,
    not_compactSpace _, not_t2Space rfl, inferInstance, not_countableHomeomorphismGroup _,
    compactOpenHomeoGroup rfl, not_homeomorphismFixedPointProperty rfl,
    not_stronglyLocallyHomogeneousSpace _, not_countableDenseHomogeneousSpace rfl⟩

namespace Line

/-- TBE-OP-6295. The countable hyperconnected projective space with finite compact sets. -/
theorem op6295 : HomeomorphismProfile00001011101110001001000 :=
  ⟨Space ⟨true, false, false, false⟩, inferInstance, inferInstance, inferInstance,
    not_compactSpace _, not_t2Space rfl, inferInstance, not_countableHomeomorphismGroup _,
    not_compactOpenHomeoGroup rfl, homeomorphismFixedPointProperty rfl,
    not_stronglyLocallyHomogeneousSpace _, not_countableDenseHomogeneousSpace rfl⟩

/-- TBE-OP-6339. The countable hyperconnected projective space with a compact test set. -/
theorem op6339 : HomeomorphismProfile00001111101110001001000 :=
  ⟨Space ⟨true, false, false, true⟩, inferInstance, inferInstance, inferInstance,
    not_compactSpace _, not_t2Space rfl, inferInstance, not_countableHomeomorphismGroup _,
    compactOpenHomeoGroup rfl, homeomorphismFixedPointProperty rfl,
    not_stronglyLocallyHomogeneousSpace _, not_countableDenseHomogeneousSpace rfl⟩

end Line

end TopologyByExample.OpenProblems.Resolved.Motion
