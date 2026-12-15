/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.HewittCondensedBernsteinNiemytzki
public import TopologyByExample.Operators.Product
public import TopologyByExample.Theorems.PowerWeight

/-!
# A strongly connected Hausdorff space of weight above the continuum (TBE-OP-10115)

Powers of strongly connected spaces are strongly connected
(`TopologyByExample.stronglyConnectedSpace_pi`), and a power of a Hausdorff space with two points
has weight at least the size of the index set
(`TopologyByExample.PowerWeight.mk_le_of_isTopologicalBasis`). Hence the power of the strongly
connected Hausdorff space `HewittCondensedBernsteinNiemytzki.Space` indexed by `Set ℝ` is
strongly connected, Hausdorff and of weight above the continuum.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/
@[expose] public section

open Set Filter Topology Function TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10115

/-- TBE-OP-10115 holds: a power of a strongly connected Hausdorff space with many factors. -/
theorem curated100Frontier10115 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10115 := by
  have := HewittCondensedBernsteinNiemytzki.stronglyConnectedSpace
  obtain ⟨a, b, hab⟩ := exists_pair_ne HewittCondensedBernsteinNiemytzki.Space
  refine ⟨Set ℝ → HewittCondensedBernsteinNiemytzki.Space, inferInstance,
    inferInstance, inferInstance, fun ⟨B, hB, hc⟩ => ?_⟩
  have h1 := PowerWeight.mk_le_of_isTopologicalBasis hab hB
  have h2 : 𝔠 < #(Set ℝ) := by
    rw [Cardinal.mk_set, Cardinal.mk_real]; exact Cardinal.cantor _
  exact absurd (h2.trans_le (h1.trans hc)) (lt_irrefl _)


end TopologyByExample.OpenProblems.Solutions.TbeOp10115
