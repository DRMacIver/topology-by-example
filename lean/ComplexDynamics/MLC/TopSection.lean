/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.MovingC
public import MLC.Transport

public section

/-! # The top theorem with the marked motion and the dynamics at the root proved

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex

namespace MLC

/-- the two statements of Slodkowski's theorem in the library are the same -/
lemma transport_slodkowski (h : Moving.Slodkowski) : Transport.Slodkowski := fun S m h0 h1 h2 => by
  obtain ⟨M, hM⟩ := h S m h0 h1 h2
  exact ⟨⟨M.H, M.start, M.hol, M.cont, M.cont_symm⟩, hM⟩

end MLC
