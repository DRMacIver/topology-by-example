/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Final

public section

/-! # Theorem A.1 for the top theorem

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex

namespace MLC

/-- **[Jas26b, Theorem A.1]** in the form used by the top theorems. All hypotheses are ACCEPTED. -/
theorem exists_rootExt (B : Ident.RiemannMapping) (B' : SatTextbook) : ∃ r₁ : ℝ, 0 < r₁ ∧ SatFam.RootExt r₁ :=
  Ident.theorem_A_1 B'.unif B'.schottky B B'.unif' B'.gaussBonnet B'.leauFatou

open MLC.Primitive MLC.SatFam

end MLC
