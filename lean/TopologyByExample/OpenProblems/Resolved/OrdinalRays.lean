/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.OrdinalRaysCompact

/-!
# Hereditary separability and failures of compact intersection properties

Two coarsenings of the countable ordinals keep unique sequential limits
while allowing noncompact intersections or compact final segments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.RayExamples

open FrontierMined OrdinalRays

/-- TBE-OP-9695. The family of compact final segments has empty intersection. -/
theorem filtered : Curated100Frontier9695 :=
  ⟨Space ∅, inferInstance, hereditary _, unique _, not_wellFiltered⟩

/-- TBE-OP-10456. Deleting either tip leaves a compact space, while deleting
both gives a cover by bounded initial segments with no finite subcover. -/
theorem intersection : Curated100Frontier10456 :=
  ⟨Space tipsᶜ, inferInstance, hereditary _, unique _, not_coherent⟩

end TopologyByExample.OpenProblems.Resolved.RayExamples
