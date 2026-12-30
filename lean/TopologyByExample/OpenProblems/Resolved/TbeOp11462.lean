/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceSolution

/-!
# A nonsequential strongly KC space satisfying the compact-subspace test

Use the certified model of A. Dow's *Compact C-closed spaces need not be
sequential*, Theorem 3.1, through the resolution of TBE-OP-0779.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.TbeOp11462

/-- In Dow's model a compact Hausdorff example realizes the triple. -/
public theorem proved (h : Dow.DowHypothesis) : FrontierMined.RankedTriple0838 := by
  by_contra hn
  apply Dow.op0779 h
  intro X t hc _ hclosed
  by_contra hs
  exact hn ⟨X, t, inferInstance, hs,
    ⟨fun A hA ↦ hclosed A (isCountablyCompact_iff_countablyCompactSpace.mp hA)⟩⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp11462
