/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.Solutions.CoSober.VanDouwen

/-!
# TBE-OP-4893: a compact KC space that is not sober

We prove `proved : NonHausdorffFrontierCompactKCNotSober`. The witness is van Douwen's countably
infinite compact `T₁` space `TopologyByExample.VanDouwen.Space`, in which any two nonempty open
sets meet; it is KC by `CoSober.VanDouwen.kcSpace`. The whole space is then a nonempty irreducible
closed set, and since singletons are closed and the space is infinite, it is not the closure of any
point, so the space is not sober.

The proof, applied to the library's van Douwen space, was written by OpenAI's Codex (GPT-6.2
Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4893

open Set

/-- Van Douwen's compact KC space realizes the non-sober profile of TBE-OP-4893. -/
theorem proved : FrontierMined.NonHausdorffFrontierCompactKCNotSober := by
  let d := MADSlicing.labelledFamily
  let X := TopologyByExample.VanDouwen.Space d
  refine ⟨X, inferInstance, inferInstance, CoSober.VanDouwen.kcSpace d, ?_, inferInstance⟩
  intro hs
  let : SoberSpace X := hs
  let : IrreducibleSpace X := { toNonempty := inferInstance }
  exact singleton_ne_univ (genericPoint X) (by simpa using genericPoint_closure X)

end TopologyByExample.OpenProblems.Solutions.TbeOp4893
