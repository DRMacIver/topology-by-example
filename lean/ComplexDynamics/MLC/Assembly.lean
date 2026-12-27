/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import MLC.Mandelbrot

@[expose] public section

/-! # Theorem 1.1 and the zero-area statement, CONDITIONAL on the cited theorems

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology

namespace MLC

/-- `M` is locally connected at `c`, as defined in Section 3. -/
def LCAt (c : M) : Prop := ∀ U ∈ 𝓝 c, ∃ V ∈ 𝓝 c, V ⊆ U ∧ IsConnected V

theorem locallyConnected_of_forall (h : ∀ c, LCAt c) : LocallyConnectedSpace M := by
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro c U hU
  obtain ⟨V, hV, hVU, hc⟩ := h c U hU
  exact ⟨V, hV, hc.isPreconnected, hVU⟩

end MLC
