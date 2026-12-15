/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.CorkscrewDispersionTreeUnit
public import TopologyByExample.Operators.Product
public import TopologyByExample.Theorems.BetaNatInPower

/-!
# A strongly connected Urysohn space containing `βℕ` (TBE-OP-10211)

If a Hausdorff space `Y` has two distinct points, then `βℕ` embeds in `Y ^ 𝒫(ℕ)`
(`TopologyByExample.containsBetaNat_pi`). The power of the corkscrew dispersion tree over `𝒫(ℕ)`
is strongly connected and Urysohn, and so it settles the problem.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10211

/-- TBE-OP-10211 has a positive answer: a power of the corkscrew dispersion tree contains `βℕ`,
is strongly connected and is Urysohn. -/
theorem curated100Frontier10211 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10211 := by
  have := CorkscrewDispersionTreeUnit.t25Space
  have := CorkscrewDispersionTreeUnit.stronglyConnectedSpace
  obtain ⟨a, c, hac⟩ := CorkscrewDispersionTreeUnit.nontrivial.exists_pair_ne
  exact ⟨Set ℕ → CorkscrewDispersionTreeUnit, inferInstance, containsBetaNat_pi hac,
    inferInstance, inferInstance⟩


end TopologyByExample.OpenProblems.Solutions.TbeOp10211
