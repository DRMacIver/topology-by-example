/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.ZCompactOpen

/-!
# The `ℝ`-compact-open topology on `C(ℝ^ω, ℝ)` is the compact-open topology

We prove `TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouCompactOpenCoincidesRealPower`,
Question 4 of Georgiou, Megaritis and Papadopoulos (*Questions and Answers in General Topology*
32 (2014)): the compact-open topology and the `ℝ`-compact-open topology coincide on
`C(ℕ → ℝ, ℝ)`.

The question has a short affirmative answer. In a completely regular space the sets `f ⁻¹' U`,
with `f` real-valued continuous and `U` open, generate the topology, so by Alexander's subbasis
theorem the `ℝ`-compact sets are the compact sets, and the two topologies coincide on `C(Y, ℝ)`
for every completely regular `Y`
(`TopologyByExample.OpenProblems.Solutions.ZCompactOpen.zCompactOpenTopology_real_eq`). The
space `ℕ → ℝ` is metrizable, hence completely regular.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4388

/-- The compact-open and `ℝ`-compact-open topologies coincide on `C(ℕ → ℝ, ℝ)`. -/
theorem proved :
    TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouCompactOpenCoincidesRealPower :=
  ZCompactOpen.zCompactOpenTopology_real_eq

end TopologyByExample.OpenProblems.Solutions.TbeOp4388
