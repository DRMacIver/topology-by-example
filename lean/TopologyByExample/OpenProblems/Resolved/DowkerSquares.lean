/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.SourceVariants

/-!
# Normal squares and Dowker squares

For a countably paracompact normal T₁ space, the square is automatically T₁.
The two questions therefore ask opposite sides of the same assertion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.DowkerSquares

/-- TBE-OP-4347 is the negation of TBE-OP-11747. -/
public theorem op4347 :
    PearlTopologyProceedings1.PearlP38MaNotChNormalSquareCountablyParacompact ↔
      ¬ SourceVariants.NormalCountablyParacompactDowkerSquareZfc := by
  constructor
  · rintro h ⟨X, t, hn, ht, hc, hs, _, hnc⟩
    exact hnc (h X hn ht hc hs)
  · intro h X t hn ht hc hs
    by_contra hnc
    exact h ⟨X, t, hn, ht, hc, hs, inferInstance, hnc⟩

end TopologyByExample.OpenProblems.Resolved.DowkerSquares
