/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Theorems.IsolatedPointHomeoGroups

/-!
# The homeomorphism group of the Rubin–Schori–Walsh space

The Rubin–Schori–Walsh space is a separable metrizable space with a dense set of isolated points
that is not `σ`-compact. Permuting isolated points therefore makes inversion discontinuous for the
compact-open topology on its homeomorphism group
(`TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_dense_isolated_not_sigmaCompact`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

/-- The homeomorphism group of the Rubin–Schori–Walsh space is not a topological group in the
compact-open topology. -/
theorem rswSpace_not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup RSWSpace :=
  HomeoGroups.not_compactOpenHomeoGroup_of_dense_isolated_not_sigmaCompact
    rswSpace_dense_isolated rswSpace_not_sigmaCompact

end TopologyByExample
