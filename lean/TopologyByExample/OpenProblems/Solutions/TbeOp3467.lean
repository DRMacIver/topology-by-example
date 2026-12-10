/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.Solutions.TbeOp3468

/-!
# TBE-OP-3467: no compactified `Ψ`-space of size `ℵ₁` has a square of degree four

We prove `disproved : ¬ OkunevOnePointCompactificationPsiSquareDegreeFour`. For every family
`A ⊆ 𝒫(ℕ)` of size `ℵ₁`, the square of the one-point compactification of `Ψ(A)` is an
`LΣ(≤ 3)`-space by `TbeOp3468.psi_square_degree_three`, so it is never outside `LΣ(≤ 3)`.

The lemma `TbeOp3468.psi_square_degree_three` was written by OpenAI's Codex (GPT-6.2 Astra) and
checked by Claude agents and by Lean; this reduction was written by Claude.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3467

open TopologyByExample.OpenProblems.Opit2Ch01To17

/-- No almost disjoint family of size `ℵ₁` makes the square of the one-point compactification
of its `Ψ`-space fail to be `LΣ(≤ 3)`. -/
public theorem disproved : ¬ OkunevOnePointCompactificationPsiSquareDegreeFour := by
  rintro ⟨A, -, hA, hn⟩
  exact hn (TbeOp3468.psi_square_degree_three A hA).1

end TopologyByExample.OpenProblems.Solutions.TbeOp3467
