/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.SigmaTrap

/-!
# A clopen obstruction to extension over a compact factor

A continuous indicator that changes under arbitrarily small right
translations along the countably supported subgroup cannot extend over
the full cube. The full cube would force uniform control there.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Amplifier

/-- A clopen set separated from a copy of the countably supported group
pointwise but not by a uniform right neighborhood. -/
@[expose] public def Bad (G I : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∃ A : Set ((G × S I) × (G × S I)), IsClopen A ∧
    (∀ s : S I, ((1, s), (1, 1)) ∉ A) ∧
    ∀ V ∈ 𝓝 (1 : (G × S I) × (G × S I)), ∃ g ∈ V, ∃ s : S I, ((1, s), (1, 1)) * g ∈ A

end TopologyByExample.OpenProblems.Resolved.Amplifier
