/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.HewittCondensedBernsteinNiemytzki
public import TopologyByExample.Operators.Product
public import TopologyByExample.Theorems.PowerWeight

/-!
# A regular strongly connected space of weight greater than `𝔠` (TBE-OP-11127)

The witness is the power `H ^ (Set ℝ)` of Hewitt's condensed Bernstein–Niemytzki corkscrew `H`,
a regular Hausdorff space on which every continuous real function is constant. Products of
regular spaces are regular, powers of strongly connected spaces are strongly connected
(`TopologyByExample.stronglyConnectedSpace_pi`), and a power of a Hausdorff space with two
points has weight at least the size of the index set
(`TopologyByExample.PowerWeight.mk_le_of_isTopologicalBasis`), here `2 ^ 𝔠 > 𝔠`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Function TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11127

/-- TBE-OP-11127: a power of Hewitt's condensed Bernstein–Niemytzki corkscrew indexed by the sets
of reals is regular and strongly connected, but has weight greater than `𝔠`. -/
theorem curated100Frontier11127 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11127 := by
  have := HewittCondensedBernsteinNiemytzki.stronglyConnectedSpace
  obtain ⟨a, b, hab⟩ := exists_pair_ne HewittCondensedBernsteinNiemytzki.Space
  refine ⟨Set ℝ → HewittCondensedBernsteinNiemytzki.Space, inferInstance, inferInstance,
    inferInstance, fun ⟨B, hB, hc⟩ => ?_⟩
  have h1 := PowerWeight.mk_le_of_isTopologicalBasis hab hB
  have h2 : 𝔠 < #(Set ℝ) := by
    rw [Cardinal.mk_set, Cardinal.mk_real]; exact Cardinal.cantor _
  exact absurd (h2.trans_le (h1.trans hc)) (lt_irrefl _)

end TopologyByExample.OpenProblems.Solutions.TbeOp11127
