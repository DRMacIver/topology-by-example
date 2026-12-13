/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

/-!
# TBE-OP-5410: the real line plus a convergent sequence

We prove `PolishSpacesRowMUA3x058NotLocallyConnectedAndNotLinearlyOrderableAndEmbedHA6A0DB` (in
`FrontierMined`). The witness is `ℝ ⊕ OnePoint ℕ`, the disjoint sum of the real line with the
one-point compactification of `ℕ`. It is Polish and embeds in `ℝ`, is not locally connected (at
the limit point `∞`), is not countable dense homogeneous (its set of isolated points is not
closed), and is not linearly orderable (a nonempty compact summand in an order topology on `ℝ ⊕ Y`
would have an extreme point in the closure of the `ℝ` summand). A short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5410

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5410 holds: the real line plus a convergent sequence realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x058NotLocallyConnectedAndNotLinearlyOrderableAndEmbedHA6A0DB :=
  ⟨ℝ ⊕ OnePoint ℕ,
    inferInstance,
    Sweep30F1Witnesses.realSumOnePointNat_completelyMetrizable,
    Sweep30F1Witnesses.realSumOnePointNat_embeddableInRealLine,
    Sweep30F1Witnesses.realSumOnePointNat_not_linearlyOrderable,
    Sweep30F1Witnesses.realSumOnePointNat_not_locallyConnected,
    Sweep30F1Witnesses.realSumOnePointNat_separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5410
