/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.PeriodicMotion.Space

/-!
# Four nonseparable spaces with a discrete compact-open group

The spaces of motions over an uncountable basis with a compact test set.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov. Reorganised as an adapter to the library by Claude (Anthropic's AI model)
working under the direction of David R. MacIver.
-/

public section

open TopologyByExample.PeriodicMotion TopologyByExample.PeriodicMotion.Space
open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.Motion.Wide

/-- TBE-OP-6320. The nonseparable hyperconnected affine space with a compact test set. -/
theorem op6320 : HomeomorphismProfile00001111101100101001000 :=
  ⟨Space ⟨false, true, false, true⟩, inferInstance, inferInstance, inferInstance,
    not_compactSpace _, not_t2Space rfl, inferInstance, not_countableHomeomorphismGroup _,
    compactOpenHomeoGroup rfl, not_homeomorphismFixedPointProperty rfl,
    not_stronglyLocallyHomogeneousSpace _, countableDenseHomogeneousSpace rfl⟩

/-- TBE-OP-6323. The nonseparable Hausdorff affine space with a compact test set. -/
theorem op6323 : HomeomorphismProfile00001111101100101101000 :=
  ⟨Space ⟨false, true, true, true⟩, inferInstance, inferInstance, inferInstance,
    not_compactSpace _, t2Space rfl, inferInstance, not_metrizableSpace _,
    not_countableHomeomorphismGroup _, compactOpenHomeoGroup rfl,
    not_homeomorphismFixedPointProperty rfl, not_stronglyLocallyHomogeneousSpace _,
    countableDenseHomogeneousSpace rfl, not_admitsTopologicalGroupStructure _⟩

/-- TBE-OP-6344. The nonseparable hyperconnected projective space with a compact test set. -/
theorem op6344 : HomeomorphismProfile00001111101110101001000 :=
  ⟨Space ⟨true, true, false, true⟩, inferInstance, inferInstance, inferInstance,
    not_compactSpace _, not_t2Space rfl, inferInstance, not_countableHomeomorphismGroup _,
    compactOpenHomeoGroup rfl, homeomorphismFixedPointProperty rfl,
    not_stronglyLocallyHomogeneousSpace _, countableDenseHomogeneousSpace rfl⟩

/-- TBE-OP-6347. The nonseparable Hausdorff projective space with a compact test set. -/
theorem op6347 : HomeomorphismProfile00001111101110101101000 :=
  ⟨Space ⟨true, true, true, true⟩, inferInstance, inferInstance, inferInstance, not_compactSpace _,
    t2Space rfl, inferInstance, not_metrizableSpace _, not_countableHomeomorphismGroup _,
    compactOpenHomeoGroup rfl, homeomorphismFixedPointProperty rfl,
    not_stronglyLocallyHomogeneousSpace _, countableDenseHomogeneousSpace rfl⟩

end TopologyByExample.OpenProblems.Resolved.Motion.Wide
