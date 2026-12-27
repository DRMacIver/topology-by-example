/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import Mathlib.Tactic.Positivity
public import Mathlib.Topology.Instances.Real.Lemmas

@[expose] public section

/-! # The conditional theorem in its current form

`mlc` derives `LocallyConnectedSpace M` from accepted results and the NEW statements listed at the theorem.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric

namespace MLC

/-- the exponent `θ` of the first step -/
noncomputable def theta (Cs : ℝ) : ℝ := 1 / (30 * Cs ^ 2)

lemma theta_pos {Cs : ℝ} (hCs : 1 ≤ Cs) : 0 < theta Cs := by unfold theta; positivity

lemma theta_lt {Cs : ℝ} (hCs : 1 ≤ Cs) : theta Cs < 1 := by
  unfold theta; rw [div_lt_one (by positivity)]; nlinarith

end MLC
