/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.Solutions.TbeOp10270

/-!
# A non-anticompact topological group without nontrivial convergent sequences (TBE-OP-10052)

The Boolean group of finitely supported functions `βℕ → ℤ/2`, with the coarsest topology making the
parity characters continuous
(`TopologyByExample.OpenProblems.Solutions.TbeOp10270.UltrafilterParity`), is a
sequentially discrete topological group that is not anticompact. A sequentially discrete
space has no nontrivial convergent sequence.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Filter Topology Set
attribute [local instance] Classical.propDecidable
open TopologyByExample.OpenProblems.Solutions.TbeOp10270.UltrafilterParity
attribute [local instance] tau

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10052

/-- TBE-OP-10052: a topological group that is not anticompact and has no nontrivial convergent
sequence. -/
theorem curated100Frontier10052 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10052 := by
  refine ⟨Ultrafilter ℕ →₀ ZMod 2, tau, admitsTopologicalGroupStructure, not_anticompactSpace,
    fun ⟨f, x, hinj, hf⟩ ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.1
    (sequentiallyDiscreteSpace.eventually_eq_of_tendsto f x hf)
  exact absurd (hinj ((hN N le_rfl).trans (hN (N + 1) (Nat.le_succ N)).symm)) (by omega)

end TopologyByExample.OpenProblems.Solutions.TbeOp10052
