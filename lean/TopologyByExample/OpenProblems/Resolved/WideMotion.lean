/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.PeriodicMotion.Space

/-!
# Four nonseparable spaces with discontinuous compact-open operations

The spaces of motions over an uncountable basis in which compact sets are finite.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov. Reorganised as an adapter to the library by Claude (Anthropic's AI model)
working under the direction of David R. MacIver.
-/

public section

open TopologyByExample.PeriodicMotion TopologyByExample.PeriodicMotion.Space
open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.Motion.Wide

/-- TBE-OP-6276. The nonseparable hyperconnected affine space with finite compact sets. -/
theorem op6276 : HomeomorphismProfile00001011101100101001000 :=
  ⟨Space ⟨false, true, false, false⟩, inferInstance, inferInstance, inferInstance,
    not_compactSpace _, not_t2Space rfl, inferInstance, not_countableHomeomorphismGroup _,
    not_compactOpenHomeoGroup rfl, not_homeomorphismFixedPointProperty rfl,
    not_stronglyLocallyHomogeneousSpace _, countableDenseHomogeneousSpace rfl⟩

/-- TBE-OP-6279. The nonseparable Hausdorff affine space with finite compact sets. -/
theorem op6279 : HomeomorphismProfile00001011101100101101000 :=
  ⟨Space ⟨false, true, true, false⟩, inferInstance, inferInstance, inferInstance,
    not_compactSpace _, t2Space rfl, inferInstance, not_metrizableSpace _,
    not_countableHomeomorphismGroup _, not_compactOpenHomeoGroup rfl,
    not_homeomorphismFixedPointProperty rfl, not_stronglyLocallyHomogeneousSpace _,
    countableDenseHomogeneousSpace rfl, not_admitsTopologicalGroupStructure _⟩

/-- TBE-OP-6300. The nonseparable hyperconnected projective space with finite compact sets. -/
theorem op6300 : HomeomorphismProfile00001011101110101001000 :=
  ⟨Space ⟨true, true, false, false⟩, inferInstance, inferInstance, inferInstance,
    not_compactSpace _, not_t2Space rfl, inferInstance, not_countableHomeomorphismGroup _,
    not_compactOpenHomeoGroup rfl, homeomorphismFixedPointProperty rfl,
    not_stronglyLocallyHomogeneousSpace _, countableDenseHomogeneousSpace rfl⟩

/-- TBE-OP-6303. The nonseparable Hausdorff projective space with finite compact sets. -/
theorem op6303 : HomeomorphismProfile00001011101110101101000 :=
  ⟨Space ⟨true, true, true, false⟩, inferInstance, inferInstance, inferInstance,
    not_compactSpace _, t2Space rfl, inferInstance, not_metrizableSpace _,
    not_countableHomeomorphismGroup _, not_compactOpenHomeoGroup rfl,
    homeomorphismFixedPointProperty rfl, not_stronglyLocallyHomogeneousSpace _,
    countableDenseHomogeneousSpace rfl⟩

end TopologyByExample.OpenProblems.Resolved.Motion.Wide
