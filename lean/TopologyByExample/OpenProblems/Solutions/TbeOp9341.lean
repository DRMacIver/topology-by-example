/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Spaces.UpperVietorisFinite

/-!
# TBE-OP-9341

TBE-OP-9341: there is an ultraconnected space with an infinite compact subset and no injective
convergent sequence. The proof uses `TopologyByExample.Spaces.UpperVietorisFinite`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9341

open TopologyByExample.UpperVietorisFinite

/-- TBE-OP-9341: there is an ultraconnected space with an infinite compact subset and no injective
convergent sequence. -/
theorem curated100Frontier9341 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9341 := by
  classical
  have : Infinite (Ultrafilter ℕ) := Infinite.of_injective pure Ultrafilter.pure_injective
  exact ⟨UV (Ultrafilter ℕ), inferInstance, ultraconnectedSpace, not_anticompactSpace,
    not_hasNontrivialConvergentSequence not_hasNontrivialConvergentSequence_betaNat⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9341
